// R010 host unit test for the diagnostic probe arithmetic.
// Compiled with the host MinGW g++ against the same QLieProbe.h used by the
// Android diagnostic library. It exercises OFF, ON, nested pruning, throwing
// call accounting, emit/quad attribution and interval imbalance.
#include "QLieProbe.h"

#include <cstdio>
#include <cstdint>

using namespace tsuki;

static int failures = 0;
static void check(bool cond, const char *what) {
	if (!cond) { std::printf("FAIL %s\n", what); ++failures; }
}

int main() {
	QLieProbe &p = QLieProbe::instance();

	// OFF: scopes must only count as outside calls.
	{
		bool ok = true;
		QLieRasterScope s(qroFill, 100, &ok);
		ok = true;
	}
	QLieRasterSnapshot off = p.snapshot();
	check(off.op[qroFill].calls == 0, "off_no_calls");
	check(off.op[qroFill].ns == 0, "off_no_ns");
	check(off.outside_calls == 1, "off_outside_calls");

	// ON: one interval, one timed op.
	int64_t t0 = p.begin_interval();
	check(t0 >= 0, "begin_ns");
	check(p.enabled() && p.depth() == 1, "enabled_depth1");
	{
		bool ok = false;
		QLieRasterScope s(qroQuad, 640 * 360, &ok);
		ok = true;
	}
	// A throwing call keeps calls+ns but records pixels=0.
	{
		bool ok = false;
		QLieRasterScope s(qroAffine, 10 * 10, &ok);
		(void)ok;
	}
	// Nested op is pruned.
	{
		bool ok = true;
		QLieRasterScope outer(qroFill, 10 * 10, &ok);
		QLieRasterScope inner(qroFill, 10 * 10, &ok);
		ok = true;
	}
	// Emit regions attribute op time without double counting. The host
	// steady_clock may be too coarse for a microsecond op, so attribution is
	// checked with deterministic synthetic ns via add_op().
	QLieRasterSnapshot attr0 = p.snapshot();
	p.emit_enter();
	{
		bool ok = true;
		QLieRasterScope s(qroResize, 100 * 100, &ok);
		ok = true;
	}
	p.add_op(qroResize, 1000, 100);
	p.quad_enter();
	{
		bool ok = true;
		QLieRasterScope s(qroQuad, 50 * 50, &ok);
		ok = true;
	}
	p.add_op(qroQuad, 2000, 50);
	p.quad_leave();
	p.emit_leave();
	int64_t t1 = p.end_interval();
	check(t1 >= t0, "end_ns");
	check(!p.enabled() && p.depth() == 0, "closed");

	QLieRasterSnapshot on = p.snapshot();
	check(on.op[qroQuad].calls == 3, "quad_calls_three");
	check(on.op[qroQuad].pixels == 640 * 360 + 50 * 50 + 50, "quad_pixels");
	check(on.op[qroAffine].calls == 1, "affine_calls");
	check(on.op[qroAffine].pixels == 0, "throwing_pixels_zero");
	check(on.op[qroFill].calls == 1, "nested_pruned_calls_one");
	check(on.op[qroFill].pixels == 100, "nested_pruned_pixels_one");
	check(on.nested_skips == 1, "nested_skips");
	check(on.emit_op_ns - attr0.emit_op_ns >= 1000, "emit_attr");
	check(on.quad_op_ns - attr0.quad_op_ns >= 2000, "quad_attr");
	check(on.emit_op_ns + on.quad_op_ns > 0, "emit_attr_positive");
	check(on.emit_enter_count == 1 && on.emit_leave_count == 1, "emit_balance");
	check(on.emit_depth_errors == 0, "emit_no_errors");
	check(on.interval_errors == 0, "interval_no_errors");
	check(on.clock_pair_total_ns > 0 && on.clock_pair_loops == 10000, "calibration");
	check(on.version == 1, "version");

	// Interval imbalance is reported, not clamped.
	p.begin_interval();
	p.end_interval();
	p.end_interval(); // extra end
	QLieRasterSnapshot err = p.snapshot();
	check(err.interval_errors == 1, "interval_error_reported");

	std::printf(failures ? "R010_PROBE_TEST FAIL failures=%d\n" : "R010_PROBE_TEST PASS\n", failures);
	return failures ? 1 : 0;
}