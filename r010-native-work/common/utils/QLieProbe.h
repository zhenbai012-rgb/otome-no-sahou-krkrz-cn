//---------------------------------------------------------------------------
// R010 diagnostic-only QLIE raster/emit probe.
//
// This header is compiled only when KRKRZ_QLIE_PROBE is defined (default OFF).
// It has no dependency on TVP/TJS so the same code can be exercised by the
// host unit test with a plain C++ compiler.
//
// Semantics (must match R010-report-2026-11-26.md):
//   * only a top-level interval opened by begin_interval() on one thread is
//     measured;
//   * the six native operations are mutually exclusive: nested operations are
//     pruned and counted as nested_skips (never added twice);
//   * an op that is attempted but throws contributes calls+ns and pixels=0;
//   * interval begin/end imbalance is reported, never silently clamped;
//   * emit/emitQuad are inclusive TJS regions; op time is attributed to the
//     region it happened in, so emit >= quad and outside+emit+quad == total.
//---------------------------------------------------------------------------
#ifndef QLieProbeH
#define QLieProbeH

#include <atomic>
#include <chrono>
#include <cstdint>
#include <thread>

namespace tsuki {

enum QLieRasterOp {
	qroQuad = 0,
	qroAffine = 1,
	qroFill = 2,
	qroResize = 3,
	qroCopy = 4,
	qroGamma = 5,
	qroCount = 6
};

struct QLieRasterOpSnapshot {
	uint64_t ns;
	uint64_t calls;
	uint64_t pixels;
};

struct QLieRasterSnapshot {
	QLieRasterOpSnapshot op[qroCount];
	uint64_t clock_pair_total_ns;
	uint64_t clock_pair_ns;
	uint64_t clock_pair_loops;
	uint64_t interval_begin_count;
	uint64_t interval_end_count;
	uint64_t interval_errors;
	uint64_t nested_skips;
	uint64_t outside_calls;
	uint64_t thread_mismatch;
	uint64_t emit_op_ns;
	uint64_t quad_op_ns;
	uint64_t outside_op_ns;
	uint64_t emit_enter_count;
	uint64_t emit_leave_count;
	uint64_t emit_depth_errors;
	int enabled;
	int depth;
	int owner_current_thread;
	int version;
};

class QLieProbe {
public:
	static QLieProbe &instance() {
		static QLieProbe probe;
		return probe;
	}

	// One-time empty-scope calibration. Reports the raw total and the integer
	// per-pair average; callers must not treat the average as a free cost.
	void calibrate() {
		int expected = 0;
		if (!calibrated_.compare_exchange_strong(expected, 1)) return;
		const int loops = 10000;
		const auto t0 = clock::now();
		uint64_t sink = 0;
		for (int i = 0; i < loops; ++i) {
			const auto a = clock::now();
			const auto b = clock::now();
			sink += (uint64_t)std::chrono::duration_cast<std::chrono::nanoseconds>(b - a).count();
		}
		const auto t1 = clock::now();
		const uint64_t total = (uint64_t)std::chrono::duration_cast<std::chrono::nanoseconds>(t1 - t0).count();
		clock_pair_total_ns_.store(total, std::memory_order_relaxed);
		clock_pair_ns_.store(total / (uint64_t)loops, std::memory_order_relaxed);
		clock_pair_loops_.store((uint64_t)loops, std::memory_order_relaxed);
		clock_pair_sink_.store(sink, std::memory_order_relaxed);
	}

	int64_t begin_interval() {
		calibrate();
		begin_count_.fetch_add(1, std::memory_order_relaxed);
		int expected = 0;
		if (!enabled_.compare_exchange_strong(expected, 1)) {
			// Nested/overlapping interval: keep counting the depth so the caller
			// can pair its end(), but report the protocol error.
			depth_.fetch_add(1, std::memory_order_relaxed);
			interval_errors_.fetch_add(1, std::memory_order_relaxed);
			return now_ns();
		}
		owner_.store(std::this_thread::get_id(), std::memory_order_relaxed);
		depth_.store(1, std::memory_order_relaxed);
		return now_ns();
	}

	int64_t end_interval() {
		const int d = depth_.load(std::memory_order_relaxed);
		if (d <= 0) {
			interval_errors_.fetch_add(1, std::memory_order_relaxed);
			return now_ns();
		}
		const int nd = d - 1;
		depth_.store(nd, std::memory_order_relaxed);
		if (nd == 0) enabled_.store(0, std::memory_order_relaxed);
		end_count_.fetch_add(1, std::memory_order_relaxed);
		return now_ns();
	}

	bool enabled() const { return enabled_.load(std::memory_order_relaxed) != 0; }
	int depth() const { return depth_.load(std::memory_order_relaxed); }
	bool owned_by_current_thread() const {
		return enabled() && owner_.load(std::memory_order_relaxed) == std::this_thread::get_id();
	}

	void note_outside() { outside_calls_.fetch_add(1, std::memory_order_relaxed); }
	void note_thread_mismatch() { thread_mismatch_.fetch_add(1, std::memory_order_relaxed); }
	void note_nested() { nested_skips_.fetch_add(1, std::memory_order_relaxed); }

	void add_op(int op, uint64_t ns, uint64_t pixels) {
		if (op < 0 || op >= qroCount) return;
		ns_[op].fetch_add(ns, std::memory_order_relaxed);
		calls_[op].fetch_add(1, std::memory_order_relaxed);
		pixels_[op].fetch_add(pixels, std::memory_order_relaxed);
		if (tl_quad_depth > 0) quad_op_ns_.fetch_add(ns, std::memory_order_relaxed);
		else if (tl_emit_depth > 0) emit_op_ns_.fetch_add(ns, std::memory_order_relaxed);
		else outside_op_ns_.fetch_add(ns, std::memory_order_relaxed);
	}

	void emit_enter() {
		emit_enter_count_.fetch_add(1, std::memory_order_relaxed);
		++tl_emit_depth;
	}
	void emit_leave() {
		emit_leave_count_.fetch_add(1, std::memory_order_relaxed);
		if (tl_emit_depth <= 0) {
			emit_depth_errors_.fetch_add(1, std::memory_order_relaxed);
			tl_emit_depth = 0;
			return;
		}
		--tl_emit_depth;
	}
	void quad_enter() { ++tl_quad_depth; }
	void quad_leave() {
		if (tl_quad_depth <= 0) {
			emit_depth_errors_.fetch_add(1, std::memory_order_relaxed);
			tl_quad_depth = 0;
			return;
		}
		--tl_quad_depth;
	}

	int emit_depth() const { return tl_emit_depth; }
	int quad_depth() const { return tl_quad_depth; }

	QLieRasterSnapshot snapshot() const {
		QLieRasterSnapshot s;
		for (int i = 0; i < qroCount; ++i) {
			s.op[i].ns = ns_[i].load(std::memory_order_relaxed);
			s.op[i].calls = calls_[i].load(std::memory_order_relaxed);
			s.op[i].pixels = pixels_[i].load(std::memory_order_relaxed);
		}
		s.clock_pair_total_ns = clock_pair_total_ns_.load(std::memory_order_relaxed);
		s.clock_pair_ns = clock_pair_ns_.load(std::memory_order_relaxed);
		s.clock_pair_loops = clock_pair_loops_.load(std::memory_order_relaxed);
		s.interval_begin_count = begin_count_.load(std::memory_order_relaxed);
		s.interval_end_count = end_count_.load(std::memory_order_relaxed);
		s.interval_errors = interval_errors_.load(std::memory_order_relaxed);
		s.nested_skips = nested_skips_.load(std::memory_order_relaxed);
		s.outside_calls = outside_calls_.load(std::memory_order_relaxed);
		s.thread_mismatch = thread_mismatch_.load(std::memory_order_relaxed);
		s.emit_op_ns = emit_op_ns_.load(std::memory_order_relaxed);
		s.quad_op_ns = quad_op_ns_.load(std::memory_order_relaxed);
		s.outside_op_ns = outside_op_ns_.load(std::memory_order_relaxed);
		s.emit_enter_count = emit_enter_count_.load(std::memory_order_relaxed);
		s.emit_leave_count = emit_leave_count_.load(std::memory_order_relaxed);
		s.emit_depth_errors = emit_depth_errors_.load(std::memory_order_relaxed);
		s.enabled = enabled() ? 1 : 0;
		s.depth = depth();
		s.owner_current_thread = (enabled() && owner_.load(std::memory_order_relaxed) == std::this_thread::get_id()) ? 1 : 0;
		s.version = 1;
		return s;
	}

private:
	using clock = std::chrono::steady_clock;

	static int64_t now_ns() {
		static const clock::time_point origin = clock::now();
		return (int64_t)std::chrono::duration_cast<std::chrono::nanoseconds>(clock::now() - origin).count();
	}

	std::atomic<int> enabled_{0};
	std::atomic<int> depth_{0};
	std::atomic<std::thread::id> owner_{};
	std::atomic<int> calibrated_{0};
	std::atomic<uint64_t> begin_count_{0};
	std::atomic<uint64_t> end_count_{0};
	std::atomic<uint64_t> interval_errors_{0};
	std::atomic<uint64_t> nested_skips_{0};
	std::atomic<uint64_t> outside_calls_{0};
	std::atomic<uint64_t> thread_mismatch_{0};
	std::atomic<uint64_t> ns_[qroCount]{};
	std::atomic<uint64_t> calls_[qroCount]{};
	std::atomic<uint64_t> pixels_[qroCount]{};
	std::atomic<uint64_t> clock_pair_total_ns_{0};
	std::atomic<uint64_t> clock_pair_ns_{0};
	std::atomic<uint64_t> clock_pair_loops_{0};
	std::atomic<uint64_t> clock_pair_sink_{0};
	std::atomic<uint64_t> emit_op_ns_{0};
	std::atomic<uint64_t> quad_op_ns_{0};
	std::atomic<uint64_t> outside_op_ns_{0};
	std::atomic<uint64_t> emit_enter_count_{0};
	std::atomic<uint64_t> emit_leave_count_{0};
	std::atomic<uint64_t> emit_depth_errors_{0};

	inline static thread_local int tl_emit_depth = 0;
	inline static thread_local int tl_quad_depth = 0;
	inline static thread_local int tl_op_depth = 0;
};

// RAII op timer. Only the first top-level op inside the current interval is
// timed; nested ops are pruned and reported. The caller passes a success flag
// that must be set only after the native call returns normally, so a throwing
// call records calls+ns with pixels=0.
class QLieRasterScope {
public:
	QLieRasterScope(int op, uint64_t pixels, const bool *ok)
		: op_(op), pixels_(pixels), ok_(ok) {
		QLieProbe &p = QLieProbe::instance();
		if (!p.enabled()) { p.note_outside(); return; }
		if (!p.owned_by_current_thread()) { p.note_thread_mismatch(); return; }
		if (p.depth() != 1 || tl_op_depth_() > 0) { p.note_nested(); return; }
		++tl_op_depth_();
		active_ = true;
		t0_ = clock::now();
	}
	~QLieRasterScope() {
		if (!active_) return;
		const auto t1 = clock::now();
		const uint64_t ns = (uint64_t)std::chrono::duration_cast<std::chrono::nanoseconds>(t1 - t0_).count();
		QLieProbe::instance().add_op(op_, ns, (ok_ && *ok_) ? pixels_ : 0);
		--tl_op_depth_();
	}
	QLieRasterScope(const QLieRasterScope &) = delete;
	QLieRasterScope &operator=(const QLieRasterScope &) = delete;

private:
	using clock = std::chrono::steady_clock;
	static int &tl_op_depth_() {
		static thread_local int depth = 0;
		return depth;
	}
	int op_;
	uint64_t pixels_;
	const bool *ok_;
	bool active_ = false;
	clock::time_point t0_{};
};

} // namespace tsuki

#endif // QLieProbeH