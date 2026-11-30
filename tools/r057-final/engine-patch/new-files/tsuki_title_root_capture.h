// R022-S12: production-neutral root DrawCompleted primitive ledger.
// The ledger records the primitives the original CPU path actually selected;
// it never stands in for a complete root bitmap/region model.
#pragma once

#include <cmath>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace TsukiTitleGpu
{
enum RootPrimitiveKind
{
    RootCopy = 1,
    RootBlt = 2,
    RootClear = 3
};

struct RootPrimitive
{
    uint64_t generation = 0;
    RootPrimitiveKind kind = RootCopy;
    const void *source_identity = nullptr;
    std::shared_ptr<void> source_snapshot;
    const void *target_buffer = nullptr;
    int dest_x = 0, dest_y = 0, dest_w = 0, dest_h = 0; // target buffer coords
    int logical_x = 0, logical_y = 0, logical_w = 0, logical_h = 0;
    int src_x = 0, src_y = 0, src_w = 0, src_h = 0;
    int type = 0, opacity = 255, target_type = 0;
    uint32_t fill_color = 0; // actual 32-bit Fill color for RootClear
    // S17: verified projected-root-copy payload.  source_snapshot above still
    // owns the CPU node; projected_source_snapshot owns the original texture.
    // S28D: explicitly registered affine CPU leaf is allowed as an ordinary
    // snapshot input; it is never counted as GPU raster.
    bool cpu_affine_fallback = false;
    uint64_t cpu_affine_generation = 0;
    bool projected_copy = false;
    bool projected_blt = false;
    std::shared_ptr<void> projected_source_snapshot;
    double projected_quad[8] = {0, 0, 0, 0, 0, 0, 0, 0}; // node-local
    double projected_src_x = 0, projected_src_y = 0;
    double projected_src_w = 0, projected_src_h = 0;
    int projected_raw_w = 0, projected_raw_h = 0;
    uint64_t projected_generation = 0;
    // S21: one actual primary opaque Draw strip.  This is a copied descriptor,
    // never an owned Layer/Manager pointer.
    bool has_target_segment = false;
    uint64_t target_generation = 0;
    uint64_t target_segment = 0;
    int target_w = 0, target_h = 0;
    int target_clip_x = 0, target_clip_y = 0, target_clip_w = 0, target_clip_h = 0;
    int target_logical_x = 0, target_logical_y = 0, target_logical_w = 0, target_logical_h = 0;
};

struct RootTargetSegment
{
    const void *target = nullptr;
    uint64_t generation = 0;
    uint64_t sequence = 0;
    int target_w = 0, target_h = 0;
    int clip_x = 0, clip_y = 0, clip_w = 0, clip_h = 0;
    int logical_x = 0, logical_y = 0, logical_w = 0, logical_h = 0;
    int target_type = 0;
};

// Bounded production/test-shared strip target contract.  A reused DrawBuffer
// pointer is not a frame identity: every push gets a new sequence and keeps
// the local clip plus the logical region that produced it.
class RootTargetSegmentTracker
{
public:
    static const int kMaxDepth = 8;
    void Begin(uint64_t generation)
    {
        Generation = generation;
        Depth = 0;
        Sequence = 0;
    }
    void Clear() { Depth = 0; Sequence = 0; Generation = 0; }
    bool Push(const void *target, int target_w, int target_h,
              int clip_x, int clip_y, int clip_w, int clip_h,
              int logical_x, int logical_y, int logical_w, int logical_h,
              int target_type)
    {
        if (Generation == 0 || !target || target_type != 1 || target_w <= 0 || target_h <= 0 ||
            clip_w <= 0 || clip_h <= 0 || logical_w != clip_w || logical_h != clip_h ||
            clip_x < 0 || clip_y < 0 || logical_x < 0 || logical_y < 0 ||
            static_cast<int64_t>(clip_x) + clip_w > target_w ||
            static_cast<int64_t>(clip_y) + clip_h > target_h)
            return false;
        if (Depth >= kMaxDepth) return false;
        RootTargetSegment s;
        s.target = target; s.generation = Generation;
        s.sequence = ++Sequence;
        s.target_w = target_w; s.target_h = target_h;
        s.clip_x = clip_x; s.clip_y = clip_y; s.clip_w = clip_w; s.clip_h = clip_h;
        s.logical_x = logical_x; s.logical_y = logical_y;
        s.logical_w = logical_w; s.logical_h = logical_h;
        s.target_type = target_type;
        Stack[Depth++] = s;
        return true;
    }
    void Pop()
    {
        if (Depth > 0) --Depth;
    }
    const RootTargetSegment *Current() const
    {
        return Depth > 0 ? &Stack[Depth - 1] : nullptr;
    }
    uint64_t GenerationNumber() const { return Generation; }
    uint64_t SequenceNumber() const { return Sequence; }

private:
    uint64_t Generation = 0, Sequence = 0;
    int Depth = 0;
    RootTargetSegment Stack[kMaxDepth];
};

inline bool AttachTargetSegment(RootPrimitive &primitive,
                                const RootTargetSegment *segment,
                                const void *target_buffer, uint64_t current_generation)
{
    primitive.has_target_segment = false;
    primitive.target_generation = primitive.target_segment = 0;
    if (!segment || !target_buffer || segment->target != target_buffer ||
        primitive.target_buffer != target_buffer || segment->generation != current_generation ||
        primitive.target_type != segment->target_type || primitive.dest_w <= 0 || primitive.dest_h <= 0 ||
        segment->generation == 0 || segment->sequence == 0 ||
        segment->target_type != 1 ||
        static_cast<int64_t>(primitive.logical_x) - segment->logical_x != static_cast<int64_t>(primitive.dest_x) - segment->clip_x ||
        static_cast<int64_t>(primitive.logical_y) - segment->logical_y != static_cast<int64_t>(primitive.dest_y) - segment->clip_y ||
        primitive.logical_w != primitive.dest_w ||
        primitive.logical_h != primitive.dest_h ||
        primitive.logical_x < segment->logical_x || primitive.logical_y < segment->logical_y ||
        static_cast<int64_t>(primitive.logical_x) + primitive.logical_w >
            static_cast<int64_t>(segment->logical_x) + segment->logical_w ||
        static_cast<int64_t>(primitive.logical_y) + primitive.logical_h >
            static_cast<int64_t>(segment->logical_y) + segment->logical_h ||
        primitive.dest_x < segment->clip_x || primitive.dest_y < segment->clip_y ||
        static_cast<int64_t>(primitive.dest_x) + primitive.dest_w >
            static_cast<int64_t>(segment->clip_x) + segment->clip_w ||
        static_cast<int64_t>(primitive.dest_y) + primitive.dest_h >
            static_cast<int64_t>(segment->clip_y) + segment->clip_h)
        return false;
    primitive.has_target_segment = true;
    primitive.target_generation = segment->generation;
    primitive.target_segment = segment->sequence;
    primitive.target_w = segment->target_w;
    primitive.target_h = segment->target_h;
    primitive.target_clip_x = segment->clip_x;
    primitive.target_clip_y = segment->clip_y;
    primitive.target_clip_w = segment->clip_w;
    primitive.target_clip_h = segment->clip_h;
    primitive.target_logical_x = segment->logical_x;
    primitive.target_logical_y = segment->logical_y;
    primitive.target_logical_w = segment->logical_w;
    primitive.target_logical_h = segment->logical_h;
    return true;
}

// R022-S23: bounded history of strips actually registered by successful
// primary Begin/End bindings.  Pop does not erase the descriptor.
class RootSegmentRegistry
{
public:
    static const int kMaxSegments = 128; // 720/8 = 90 ordinary full-height strips
    void Begin(uint64_t generation)
    {
        Generation = generation;
        Count = 0;
        LastSequence = 0;
    }
    void Clear()
    {
        Generation = 0;
        Count = 0;
        LastSequence = 0;
    }
    bool Register(const RootTargetSegment &segment)
    {
        if (Generation == 0 || segment.generation != Generation ||
            segment.sequence == 0 || segment.sequence <= LastSequence ||
            Count >= kMaxSegments)
            return false;
        if (segment.target_type != 1 || !segment.target || segment.target_w <= 0 || segment.target_h <= 0 ||
            segment.clip_w <= 0 || segment.clip_h <= 0 ||
            segment.logical_w != segment.clip_w || segment.logical_h != segment.clip_h ||
            segment.clip_x < 0 || segment.clip_y < 0 ||
            segment.logical_x < 0 || segment.logical_y < 0 ||
            static_cast<int64_t>(segment.clip_x) + segment.clip_w > segment.target_w ||
            static_cast<int64_t>(segment.clip_y) + segment.clip_h > segment.target_h)
            return false;
        Items[Count].segment = segment;
        Items[Count].closed = false;
        ++Count;
        LastSequence = segment.sequence;
        return true;
    }
    bool Close(uint64_t sequence)
    {
        for (int i = Count - 1; i >= 0; --i)
        {
            if (Items[i].segment.sequence != sequence) continue;
            if (Items[i].closed) return false;
            Items[i].closed = true;
            return true;
        }
        return false;
    }
    int CountSegments() const { return Count; }
    uint64_t GenerationNumber() const { return Generation; }
    const RootTargetSegment *At(int i) const
    {
        return i >= 0 && i < Count ? &Items[i].segment : nullptr;
    }
    bool IsClosed(int i) const { return i >= 0 && i < Count && Items[i].closed; }

private:
    struct Entry
    {
        RootTargetSegment segment;
        bool closed = false;
    };
    uint64_t Generation = 0;
    uint64_t LastSequence = 0;
    int Count = 0;
    Entry Items[kMaxSegments];
};

struct ProjectedCopyCandidate
{
    const void *node_identity = nullptr;   // CPU qlieQuad node (leaf.dest)
    std::shared_ptr<void> source_snapshot; // original texture
    uint64_t generation = 0;
    double quad[8] = {0, 0, 0, 0, 0, 0, 0, 0}; // node-local, already origin-subtracted
    double src_x = 0, src_y = 0, src_w = 0, src_h = 0; // original texture rect
    int raw_w = 0, raw_h = 0;
};

// Shared production/test matcher: one unique current-generation node whose
// original texture snapshot, 8 local corners and raw dimensions are present.
inline bool AttachProjectedCopyPayload(RootPrimitive &primitive,
                                       const std::vector<ProjectedCopyCandidate> &candidates,
                                       uint64_t current_generation)
{
    // Failed reattachment must not leave a previously valid GPU payload.
    primitive.projected_copy = false;
    primitive.projected_blt = false;
    primitive.projected_source_snapshot.reset();
    primitive.projected_generation = 0;
    primitive.projected_raw_w = primitive.projected_raw_h = 0;

    if (current_generation == 0 || primitive.kind != RootCopy || primitive.opacity != 255 ||
        !primitive.source_identity || primitive.src_w <= 0 || primitive.src_h <= 0 ||
        primitive.src_w != primitive.dest_w || primitive.src_h != primitive.dest_h)
        return false;
    const ProjectedCopyCandidate *hit = nullptr;
    for (const ProjectedCopyCandidate &c : candidates)
    {
        if (c.node_identity != primitive.source_identity) continue;
        if (c.generation != current_generation) continue;
        if (hit) return false; // duplicate same node/generation
        hit = &c;
    }
    if (!hit || !hit->source_snapshot || hit->raw_w <= 0 || hit->raw_h <= 0 ||
        !std::isfinite(hit->src_x) || !std::isfinite(hit->src_y) ||
        !std::isfinite(hit->src_w) || !std::isfinite(hit->src_h) ||
        hit->src_w <= 0.0 || hit->src_h <= 0.0 ||
        primitive.src_x < 0 || primitive.src_y < 0 ||
        static_cast<int64_t>(primitive.src_x) + primitive.src_w > hit->raw_w ||
        static_cast<int64_t>(primitive.src_y) + primitive.src_h > hit->raw_h)
        return false;
    for (int i = 0; i < 8; ++i)
        if (!std::isfinite(hit->quad[i])) return false;
    primitive.projected_copy = true;
    primitive.projected_source_snapshot = hit->source_snapshot;
    for (int i = 0; i < 8; ++i) primitive.projected_quad[i] = hit->quad[i];
    primitive.projected_src_x = hit->src_x;
    primitive.projected_src_y = hit->src_y;
    primitive.projected_src_w = hit->src_w;
    primitive.projected_src_h = hit->src_h;
    primitive.projected_raw_w = hit->raw_w;
    primitive.projected_raw_h = hit->raw_h;
    primitive.projected_generation = current_generation;
    return true;
}

inline bool AttachProjectedBltPayload(RootPrimitive &primitive,
                                      const std::vector<ProjectedCopyCandidate> &candidates,
                                      uint64_t current_generation)
{
    primitive.projected_blt = false;
    primitive.projected_copy = false;
    primitive.projected_source_snapshot.reset();
    primitive.projected_generation = 0;
    primitive.projected_raw_w = primitive.projected_raw_h = 0;
    if (current_generation == 0 || primitive.kind != RootBlt ||
        primitive.type != 2 || primitive.target_type != 1 || primitive.opacity != 255 ||
        !primitive.source_identity || primitive.src_w <= 0 || primitive.src_h <= 0 ||
        primitive.src_w != primitive.dest_w || primitive.src_h != primitive.dest_h)
        return false;
    const ProjectedCopyCandidate *hit = nullptr;
    for (const ProjectedCopyCandidate &c : candidates)
    {
        if (c.node_identity != primitive.source_identity) continue;
        if (c.generation != current_generation) continue;
        if (hit) return false;
        hit = &c;
    }
    if (!hit || !hit->source_snapshot || hit->raw_w <= 0 || hit->raw_h <= 0 ||
        !std::isfinite(hit->src_x) || !std::isfinite(hit->src_y) ||
        !std::isfinite(hit->src_w) || !std::isfinite(hit->src_h) ||
        hit->src_w <= 0.0 || hit->src_h <= 0.0 ||
        primitive.src_x < 0 || primitive.src_y < 0 ||
        static_cast<int64_t>(primitive.src_x) + primitive.src_w > hit->raw_w ||
        static_cast<int64_t>(primitive.src_y) + primitive.src_h > hit->raw_h)
        return false;
    for (int i = 0; i < 8; ++i)
        if (!std::isfinite(hit->quad[i])) return false;
    primitive.projected_blt = true;
    primitive.projected_source_snapshot = hit->source_snapshot;
    for (int i = 0; i < 8; ++i) primitive.projected_quad[i] = hit->quad[i];
    primitive.projected_src_x = hit->src_x;
    primitive.projected_src_y = hit->src_y;
    primitive.projected_src_w = hit->src_w;
    primitive.projected_src_h = hit->src_h;
    primitive.projected_raw_w = hit->raw_w;
    primitive.projected_raw_h = hit->raw_h;
    primitive.projected_generation = current_generation;
    return true;
}

class RootCaptureLedger
{
public:
    static const size_t kMaxPrimitives = 4096;

    void Begin(uint64_t generation)
    {
        Generation = generation;
        Items.clear();
        Incomplete = false;
        Reason.clear();
    }

    void Clear()
    {
        Items.clear();
        Incomplete = false;
        Reason.clear();
    }

    bool Add(RootPrimitive primitive) noexcept
    {
        if (Items.size() >= kMaxPrimitives)
        {
            MarkIncomplete("primitive limit");
            return false;
        }
        if (primitive.dest_w <= 0 || primitive.dest_h <= 0 ||
            primitive.logical_w <= 0 || primitive.logical_h <= 0 ||
            primitive.dest_x < 0 || primitive.dest_y < 0 ||
            primitive.logical_x < 0 || primitive.logical_y < 0)
        {
            MarkIncomplete("invalid destination");
            return false;
        }
        const bool original_projected_source =
            primitive.projected_generation == Generation && primitive.projected_source_snapshot &&
            ((primitive.kind == RootCopy && primitive.projected_copy && !primitive.projected_blt) ||
             (primitive.kind == RootBlt && primitive.projected_blt && !primitive.projected_copy));
        if (primitive.kind == RootCopy &&
            (primitive.source_identity == nullptr || (!primitive.source_snapshot && !original_projected_source) ||
             primitive.src_w != primitive.dest_w || primitive.src_h != primitive.dest_h ||
             primitive.src_x < 0 || primitive.src_y < 0 ||
             primitive.src_w <= 0 || primitive.src_h <= 0))
        {
            MarkIncomplete("invalid copy");
            return false;
        }
        if (primitive.kind == RootBlt &&
            (primitive.source_identity == nullptr || (!primitive.source_snapshot && !original_projected_source) ||
             primitive.src_w <= 0 || primitive.src_h <= 0 ||
             primitive.src_x < 0 || primitive.src_y < 0))
        {
            MarkIncomplete("invalid blt");
            return false;
        }
        if (primitive.kind == RootClear &&
            (primitive.source_identity != nullptr || primitive.source_snapshot))
        {
            MarkIncomplete("clear with source");
            return false;
        }
        primitive.generation = Generation;
        try
        {
            Items.push_back(std::move(primitive));
            return true;
        }
        catch (...)
        {
            MarkIncomplete("primitive allocation failed");
            return false;
        }
    }

    void MarkIncomplete(const char *reason) noexcept
    {
        Incomplete = true;
        if (reason && *reason && Reason.empty())
        {
            try { Reason = reason; }
            catch (...) {} // observation failure must not prevent original CPU paint
        }
    }

    bool IsIncomplete() const { return Incomplete; }
    const std::string &IncompleteReason() const { return Reason; }
    uint64_t GenerationNumber() const { return Generation; }
    const std::vector<RootPrimitive> &Primitives() const { return Items; }
    size_t Count() const { return Items.size(); }

private:
    uint64_t Generation = 0;
    bool Incomplete = false;
    std::string Reason;
    std::vector<RootPrimitive> Items;
};

// R022-S23: read-only structural grouping of the original ledger order.
// It stores descriptors and index/count spans; no pixels and no ledger pointers.
struct RootSegmentSpan
{
    RootTargetSegment segment;
    size_t begin = 0;
    size_t count = 0;
};

class RootSegmentPlan
{
public:
    static const int kMaxSpans = RootSegmentRegistry::kMaxSegments;
    void Clear() { Valid = false; SpanCount = 0; for (auto &span : Spans) span = RootSegmentSpan{}; }
    bool Build(const RootSegmentRegistry &registry, const RootCaptureLedger &ledger,
               uint64_t current_generation, int logical_w, int logical_h,
               std::string *error = nullptr)
    {
        Clear();
        if (error) error->clear();
        if (ledger.IsIncomplete()) return Fail(error, "ledger incomplete");
        if (ledger.Count() == 0) return Fail(error, "empty ledger");
        if (current_generation == 0 || registry.GenerationNumber() != current_generation ||
            ledger.GenerationNumber() != current_generation)
            return Fail(error, "plan generation mismatch");
        const int segments = registry.CountSegments();
        if (segments <= 0 || static_cast<size_t>(segments) > kMaxSpans)
            return Fail(error, "no registered segments");
        for (int i = 0; i < segments; ++i)
        {
            const RootTargetSegment *s = registry.At(i);
            if (!s || !registry.IsClosed(i) || s->generation != current_generation ||
                s->sequence == 0 || (i > 0 && s->sequence <= registry.At(i - 1)->sequence))
                return Fail(error, "segment registry not closed/ordered");
            if (logical_w <= 0 || logical_h <= 0 ||
                static_cast<int64_t>(s->logical_x) + s->logical_w > logical_w ||
                static_cast<int64_t>(s->logical_y) + s->logical_h > logical_h)
                return Fail(error, "segment logical out of surface");
        }

        int active = -1;
        const auto &items = ledger.Primitives();
        for (size_t i = 0; i < items.size(); ++i)
        {
            const RootPrimitive &p = items[i];
            if (!p.has_target_segment || p.generation != current_generation ||
                p.target_generation != current_generation || p.target_segment == 0)
                return Fail(error, "record missing trusted segment");
            if (p.kind != RootCopy && p.kind != RootBlt && p.kind != RootClear)
                return Fail(error, "unknown primitive kind");
            if (active < 0)
            {
                if (p.target_segment != registry.At(0)->sequence)
                    return Fail(error, "first record not first segment");
                active = 0;
                Spans[0].begin = i;
                Spans[0].segment = *registry.At(0);
            }
            else if (p.target_segment == registry.At(active)->sequence)
            {
                // continue current contiguous span
            }
            else if (active + 1 < segments &&
                     p.target_segment == registry.At(active + 1)->sequence)
            {
                ++active;
                Spans[active].begin = i;
                Spans[active].segment = *registry.At(active);
            }
            else
            {
                return Fail(error, "segment order/reentry rejected");
            }
            const RootTargetSegment &s = *registry.At(active);
            if (p.target_buffer != s.target || p.target_w != s.target_w ||
                p.target_h != s.target_h || p.target_type != s.target_type ||
                p.target_clip_x != s.clip_x || p.target_clip_y != s.clip_y ||
                p.target_clip_w != s.clip_w || p.target_clip_h != s.clip_h ||
                p.target_logical_x != s.logical_x || p.target_logical_y != s.logical_y ||
                p.target_logical_w != s.logical_w || p.target_logical_h != s.logical_h)
                return Fail(error, "record segment descriptor mismatch");
            if (p.dest_w <= 0 || p.dest_h <= 0 || p.logical_w != p.dest_w ||
                p.logical_h != p.dest_h || p.logical_w <= 0 || p.logical_h <= 0 ||
                p.dest_x < s.clip_x || p.dest_y < s.clip_y ||
                static_cast<int64_t>(p.dest_x) + p.dest_w >
                    static_cast<int64_t>(s.clip_x) + s.clip_w ||
                static_cast<int64_t>(p.dest_y) + p.dest_h >
                    static_cast<int64_t>(s.clip_y) + s.clip_h ||
                p.logical_x < s.logical_x || p.logical_y < s.logical_y ||
                static_cast<int64_t>(p.logical_x) + p.logical_w >
                    static_cast<int64_t>(s.logical_x) + s.logical_w ||
                static_cast<int64_t>(p.logical_y) + p.logical_h >
                    static_cast<int64_t>(s.logical_y) + s.logical_h)
                return Fail(error, "record segment rect rejected");
            if (static_cast<int64_t>(p.logical_x) - s.logical_x !=
                    static_cast<int64_t>(p.dest_x) - s.clip_x ||
                static_cast<int64_t>(p.logical_y) - s.logical_y !=
                    static_cast<int64_t>(p.dest_y) - s.clip_y)
                return Fail(error, "record segment translation rejected");
            if (static_cast<int64_t>(p.logical_x) + p.logical_w > logical_w ||
                static_cast<int64_t>(p.logical_y) + p.logical_h > logical_h)
                return Fail(error, "record logical out of surface");
            ++Spans[active].count;
        }
        if (active != segments - 1)
            return Fail(error, "registered segment missing records");
        for (int i = 0; i < segments; ++i)
            if (Spans[i].count == 0)
                return Fail(error, "empty registered segment");
        SpanCount = segments;
        Valid = true;
        return true;
    }
    bool IsValid() const { return Valid; }
    int Count() const { return SpanCount; }
    const RootSegmentSpan *At(int i) const
    {
        return i >= 0 && i < SpanCount ? &Spans[i] : nullptr;
    }

private:
    bool Fail(std::string *error, const char *reason)
    {
        Clear();
        if (error) *error = reason;
        return false;
    }
    bool Valid = false;
    int SpanCount = 0;
    RootSegmentSpan Spans[kMaxSpans];
};

// R022-S27 narrow complete-window closure.  Only a full logical surface made
// of non-overlapping full-width strips in registry order is accepted; each
// strip must start with a full-strip Copy/Fill before any Blt.
class RootFrameClosure
{
public:
    void Clear() { Valid = false; Target = nullptr; TargetW = TargetH = LogicalW = LogicalH = 0; Generation = 0; }
    bool Build(const RootSegmentRegistry &registry, const RootCaptureLedger &ledger,
               uint64_t current_generation, int logical_w, int logical_h,
               std::string *error = nullptr)
    {
        Clear();
        if (error) error->clear();
        RootSegmentPlan plan;
        if (!plan.Build(registry, ledger, current_generation, logical_w, logical_h, error))
            return false;
        if (plan.Count() <= 0) return Fail(error, "empty closure");
        const RootTargetSegment *first = &plan.At(0)->segment;
        if (!first->target || first->target_type != 1 || first->target_w <= 0 ||
            first->target_h <= 0)
            return Fail(error, "closure target invalid");
        int64_t expected_y = 0;
        for (int i = 0; i < plan.Count(); ++i)
        {
            const RootSegmentSpan *span = plan.At(i);
            const RootTargetSegment &s = span->segment;
            if (s.target != first->target || s.target_w != first->target_w ||
                s.target_h != first->target_h || s.target_type != 1)
                return Fail(error, "closure target changed");
            if (s.logical_x != 0 || s.logical_w != logical_w ||
                s.clip_w != logical_w || s.logical_h != s.clip_h ||
                s.logical_y != expected_y)
                return Fail(error, "closure not contiguous full-width strips");
            expected_y += s.logical_h;
            bool initialized = false;
            const auto &items = ledger.Primitives();
            for (size_t k = 0; k < span->count; ++k)
            {
                const RootPrimitive &p = items[span->begin + k];
                if (p.kind == RootClear || p.kind == RootCopy)
                {
                    if (p.logical_x == 0 && p.logical_w == logical_w &&
                        p.logical_y == s.logical_y && p.logical_h == s.logical_h)
                        initialized = true;
                }
                else if (p.kind == RootBlt && !initialized)
                {
                    return Fail(error, "closure blt before full-strip initialization");
                }
            }
            if (!initialized)
                return Fail(error, "closure strip not initialized");
        }
        if (expected_y != logical_h)
            return Fail(error, "closure does not cover logical surface");
        Target = first->target;
        TargetW = first->target_w;
        TargetH = first->target_h;
        LogicalW = logical_w;
        LogicalH = logical_h;
        Generation = current_generation;
        Valid = true;
        return true;
    }
    bool IsValid() const { return Valid; }
    const void *TargetBuffer() const { return Target; }
    int Width() const { return TargetW; }
    int Height() const { return TargetH; }
    int LogicalWidth() const { return LogicalW; }
    int LogicalHeight() const { return LogicalH; }
    uint64_t GenerationNumber() const { return Generation; }

private:
    bool Fail(std::string *error, const char *reason)
    {
        Clear();
        if (error) *error = reason;
        return false;
    }
    bool Valid = false;
    const void *Target = nullptr;
    int TargetW = 0, TargetH = 0;
    int LogicalW = 0, LogicalH = 0;
    uint64_t Generation = 0;
};
} // namespace TsukiTitleGpu
