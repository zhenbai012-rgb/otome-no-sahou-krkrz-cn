// R022-S13 shared observation selector for the real CopySelfForRect branch.
// It classifies what the existing code is about to do; it never performs or
// replaces the CPU CopyRect/Fill/transition operation.
#pragma once

#include <cstdint>
#include <limits>

namespace TsukiTitleGpu
{
struct RootSelfInput
{
    bool in_transition = false;
    bool trans_with_children = false;
    bool has_transition_handler = false;
    bool has_main = false;
    int image_left = 0, image_top = 0;
    int display_type = 1; // ltOpaque == 1
    uint32_t neutral_color = 0;
    uint32_t transparent_color = 0;
    int dest_x = 0, dest_y = 0;
    int logical_x = 0, logical_y = 0, logical_w = 0, logical_h = 0;
    int logical_delta_x = 0, logical_delta_y = 0;
    int source_w = 0, source_h = 0;
    int dest_w = 0, dest_h = 0;
};

enum class RootSelfKind { None, Copy, Fill, Transition, Unsupported };

struct RootSelfRecord
{
    RootSelfKind kind = RootSelfKind::None;
    int dest_x = 0, dest_y = 0, dest_w = 0, dest_h = 0;
    int logical_x = 0, logical_y = 0, logical_w = 0, logical_h = 0;
    int src_x = 0, src_y = 0, src_w = 0, src_h = 0;
    uint32_t fill_color = 0;
};

inline RootSelfRecord ClassifyRootSelf(const RootSelfInput &in)
{
    RootSelfRecord out;
    const int64_t lx = static_cast<int64_t>(in.logical_x) + in.logical_delta_x;
    const int64_t ly = static_cast<int64_t>(in.logical_y) + in.logical_delta_y;
    const int64_t lo = std::numeric_limits<int>::min();
    const int64_t hi = std::numeric_limits<int>::max();
    if (lx < lo || lx > hi || ly < lo || ly > hi ||
        (in.logical_w > 0 && lx + in.logical_w > hi) ||
        (in.logical_h > 0 && ly + in.logical_h > hi))
    {
        out.kind = RootSelfKind::Unsupported;
        return out;
    }
    out.logical_x = static_cast<int>(lx);
    out.logical_y = static_cast<int>(ly);
    out.logical_w = in.logical_w;
    out.logical_h = in.logical_h;
    out.dest_x = in.dest_x;
    out.dest_y = in.dest_y;
    out.dest_w = in.logical_w;
    out.dest_h = in.logical_h;

    if (in.logical_w <= 0 || in.logical_h <= 0 || in.dest_x < 0 || in.dest_y < 0)
    {
        out.kind = RootSelfKind::Unsupported;
        return out;
    }
    if (in.in_transition && !in.trans_with_children && in.has_transition_handler)
    {
        out.kind = RootSelfKind::Transition;
        return out;
    }

    const int64_t cr_x = static_cast<int64_t>(in.logical_x) - in.image_left;
    const int64_t cr_y = static_cast<int64_t>(in.logical_y) - in.image_top;
    if (in.has_main && (cr_x < lo || cr_x > hi || cr_y < lo || cr_y > hi))
    {
        out.kind = RootSelfKind::Unsupported;
        return out;
    }
    out.src_x = in.has_main ? static_cast<int>(cr_x) : 0;
    out.src_y = in.has_main ? static_cast<int>(cr_y) : 0;
    out.src_w = in.logical_w;
    out.src_h = in.logical_h;
    const bool dest_exact = static_cast<int64_t>(in.dest_x) + in.logical_w <= in.dest_w &&
                            static_cast<int64_t>(in.dest_y) + in.logical_h <= in.dest_h;
    if (in.has_main)
    {
        out.kind = RootSelfKind::Copy;
        const bool source_exact = cr_x >= 0 && cr_y >= 0 &&
            cr_x + in.logical_w <= in.source_w && cr_y + in.logical_h <= in.source_h;
        if (!dest_exact || !source_exact)
        {
            out.kind = RootSelfKind::Unsupported;
            out.fill_color = 0; // not a fill
        }
        return out;
    }

    out.kind = RootSelfKind::Fill;
    out.fill_color = in.display_type == 1 ? in.neutral_color : in.transparent_color;
    if (!dest_exact)
        out.kind = RootSelfKind::Unsupported;
    return out;
}
struct RootSelfObservationContext
{
    const void *owner = nullptr;
    const void *target = nullptr;
    int delta_x = 0, delta_y = 0;
};

inline RootSelfObservationContext *&RootSelfContextSlot()
{
    static thread_local RootSelfObservationContext *slot = nullptr;
    return slot;
}

inline bool CurrentRootSelfOffset(const void *owner, const void *target,
                                  int &delta_x, int &delta_y)
{
    RootSelfObservationContext *ctx = RootSelfContextSlot();
    if (!ctx || ctx->owner != owner || ctx->target != target) return false;
    delta_x = ctx->delta_x;
    delta_y = ctx->delta_y;
    return true;
}

// Scoped call-site coordinate context.  Disabled scopes never touch TLS;
// nested/exception exits restore the previous context.
class RootSelfObservationScope
{
public:
    RootSelfObservationScope(bool enabled, const void *owner, const void *target,
                             int delta_x, int delta_y)
        : Active(enabled)
    {
        if (!Active) return;
        Ctx.owner = owner; Ctx.target = target;
        Ctx.delta_x = delta_x; Ctx.delta_y = delta_y;
        Previous = RootSelfContextSlot();
        RootSelfContextSlot() = &Ctx;
    }
    ~RootSelfObservationScope()
    {
        if (Active) RootSelfContextSlot() = Previous;
    }
    RootSelfObservationScope(const RootSelfObservationScope &) = delete;
    RootSelfObservationScope &operator=(const RootSelfObservationScope &) = delete;
    bool IsActive() const { return Active; }

private:
    bool Active = false;
    RootSelfObservationContext Ctx;
    RootSelfObservationContext *Previous = nullptr;
};
} // namespace TsukiTitleGpu
