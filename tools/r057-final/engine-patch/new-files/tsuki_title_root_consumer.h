// R022-S16 finite single-target consumption of the root primitive ledger.
// It validates the whole ledger against one explicit buffer identity, builds
// FrameItems, and calls the existing FrameAssembler.  It does not infer a
// window target or consume projected/petal CPU hotspots.
#pragma once

#include "tsuki_title_gpu_frame.h"
#include "tsuki_title_root_capture.h"

#include <cstdint>
#include <cstring>
#include <limits>
#include <string>
#include <vector>

namespace TsukiTitleGpu
{
class RootFrameSourceResolver
{
public:
    virtual ~RootFrameSourceResolver() {}
    // Return the complete bitmap for a recorded source identity/snapshot.
    // The provider only needs to remain valid for the synchronous Render call.
    virtual const TsukiTitleGpuFrame::BitmapProvider *Resolve(const RootPrimitive &primitive) = 0;
};

class RootFrameConsumer
{
public:
    static bool Render(TsukiTitleGpuGl::Renderer &renderer,
                       const RootCaptureLedger &ledger,
                       const void *target_buffer,
                       int surface_w, int surface_h,
                       RootFrameSourceResolver &resolver,
                       const uint8_t *opacity_table,
                       const uint8_t *negative_table,
                       std::string *error = nullptr)
    {
        if (ledger.IsIncomplete())
            return Fail(error, "root ledger incomplete");
        if (!target_buffer)
            return Fail(error, "root target unbound");
        if (ledger.Count() == 0)
            return Fail(error, "empty root ledger");
        if (surface_w <= 0 || surface_h <= 0)
            return Fail(error, "invalid surface");
        if (!renderer.SessionValid || renderer.Width() != surface_w || renderer.Height() != surface_h)
            return Fail(error, "root surface not initialized");

        std::vector<TsukiTitleGpuFrame::FrameItem> items;
        items.reserve(ledger.Count());
        const uint64_t generation = ledger.GenerationNumber();
        for (const RootPrimitive &p : ledger.Primitives())
        {
            if (p.generation != generation)
                return Fail(error, "generation mismatch");
            if (p.target_buffer != target_buffer)
                return Fail(error, "target mismatch");
            if (p.dest_w <= 0 || p.dest_h <= 0 || p.dest_x < 0 || p.dest_y < 0 ||
                static_cast<int64_t>(p.dest_x) + p.dest_w > surface_w ||
                static_cast<int64_t>(p.dest_y) + p.dest_h > surface_h)
                return Fail(error, "root destination out of bounds");

            if (p.projected_copy && p.kind != RootCopy)
                return Fail(error, "projected payload on non-copy primitive");
            if (p.projected_blt && p.kind != RootBlt)
                return Fail(error, "blt payload on non-blt primitive");
            TsukiTitleGpuFrame::FrameItem it;
            it.dest_x = p.dest_x; it.dest_y = p.dest_y;
            it.dest_w = p.dest_w; it.dest_h = p.dest_h;
            if (p.kind == RootCopy)
            {
                if (p.projected_blt)
                    return Fail(error, "blt payload on copy");
                if (p.opacity != 255 || p.src_w != p.dest_w || p.src_h != p.dest_h ||
                    p.src_w <= 0 || p.src_h <= 0 || p.src_x < 0 || p.src_y < 0 ||
                    !p.source_snapshot)
                    return Fail(error, "unsupported root copy");
                if (p.projected_copy)
                {
                    if (!p.projected_source_snapshot || p.projected_raw_w <= 0 ||
                        p.projected_raw_h <= 0 || p.projected_src_w <= 0.0 ||
                        p.projected_src_h <= 0.0 || p.projected_generation == 0)
                        return Fail(error, "invalid projected root copy");
                    const auto *provider = resolver.Resolve(p);
                    if (!provider || !provider->Pixels() || provider->Pitch() == 0)
                        return Fail(error, "projected root source unavailable");
                    it.projected = true;
                    it.copy = true;
                    it.source = provider;
                    it.raw_w = p.projected_raw_w;
                    it.raw_h = p.projected_raw_h;
                    std::memcpy(it.quad, p.projected_quad, sizeof(it.quad));
                    it.src_x = p.projected_src_x;
                    it.src_y = p.projected_src_y;
                    it.src_w = p.projected_src_w;
                    it.src_h = p.projected_src_h;
                    it.clip_x = p.src_x; it.clip_y = p.src_y;
                    it.clip_w = p.src_w; it.clip_h = p.src_h;
                    it.type = 2; it.opacity = 255; it.target_uses_alpha = true;
                }
                else
                {
                    const auto *provider = resolver.Resolve(p);
                    if (!provider || !provider->Pixels() || provider->Pitch() == 0)
                        return Fail(error, "root copy source unavailable");
                    it.copy = true;
                    it.source = provider;
                    it.clip_x = p.src_x; it.clip_y = p.src_y;
                    it.clip_w = p.src_w; it.clip_h = p.src_h;
                    it.type = 2; it.opacity = 255; it.target_uses_alpha = true;
                }
            }
            else if (p.kind == RootBlt)
            {
                if (p.projected_copy)
                    return Fail(error, "copy payload on blt");
                if (p.projected_blt)
                {
                    if (p.type != 2 || p.target_type != 1 || p.opacity < 0 || p.opacity > 255 ||
                        p.src_w != p.dest_w || p.src_h != p.dest_h ||
                        p.src_w <= 0 || p.src_h <= 0 || p.src_x < 0 || p.src_y < 0 ||
                        !p.projected_source_snapshot || p.projected_raw_w <= 0 ||
                        p.projected_raw_h <= 0 || p.projected_src_w <= 0.0 ||
                        p.projected_src_h <= 0.0 || p.projected_generation == 0)
                        return Fail(error, "invalid projected root blt");
                    const auto *provider = resolver.Resolve(p);
                    if (!provider || !provider->Pixels() || provider->Pitch() == 0)
                        return Fail(error, "projected root blt source unavailable");
                    it.projected = true;
                    it.copy = false;
                    it.source = provider;
                    it.raw_w = p.projected_raw_w;
                    it.raw_h = p.projected_raw_h;
                    std::memcpy(it.quad, p.projected_quad, sizeof(it.quad));
                    it.src_x = p.projected_src_x;
                    it.src_y = p.projected_src_y;
                    it.src_w = p.projected_src_w;
                    it.src_h = p.projected_src_h;
                    it.clip_x = p.src_x; it.clip_y = p.src_y;
                    it.clip_w = p.src_w; it.clip_h = p.src_h;
                    it.type = 2; it.opacity = p.opacity;
                    it.target_type = 1; it.target_uses_alpha = false;
                }
                else
                {
                    // These are the existing core non-HDA operations on an
                    // opaque target. Affine leaves retain their CPU raster.
                    const bool opaque_target = p.target_type == 1;
                    const bool opaque_type = p.type == 1 || p.type == 2 || p.type == 3 || p.type == 5 || p.type == 11;
                    if ((opaque_target ? !opaque_type : (p.target_type != 2 || p.type != 2)) ||
                        p.opacity < 0 || p.opacity > 255 ||
                        p.src_w != p.dest_w || p.src_h != p.dest_h ||
                        p.src_w <= 0 || p.src_h <= 0 || p.src_x < 0 || p.src_y < 0 ||
                        !p.source_snapshot)
                        return Fail(error, "unsupported root blt");
                    const auto *provider = resolver.Resolve(p);
                    if (!provider || !provider->Pixels() || provider->Pitch() == 0)
                        return Fail(error, "root blt source unavailable");
                    it.projected = false;
                    it.source = provider;
                    it.clip_x = p.src_x; it.clip_y = p.src_y;
                    it.clip_w = p.src_w; it.clip_h = p.src_h;
                    it.type = p.type; it.opacity = p.opacity;
                    it.target_type = opaque_target ? 1 : 2;
                    it.target_uses_alpha = !opaque_target;
                }
            }
            else if (p.kind == RootClear)
            {
                if (p.source_identity != nullptr || p.source_snapshot)
                    return Fail(error, "root clear with source");
                it.fill = true;
                it.fill_color = p.fill_color;
                it.source = nullptr;
                it.opacity = 255;
            }
            else
            {
                return Fail(error, "unknown root primitive");
            }
            items.push_back(it);
        }

        TsukiTitleGpuFrame::FrameInput input;
        input.items = items.data();
        input.count = items.size();
        input.opacity_table = opacity_table;
        input.negative_table = negative_table;
        TsukiTitleGpuFrame::FrameAssembler assembler;
        return assembler.Render(renderer, surface_w, surface_h, input, false, error);
    }

    // R022-S24: rebuild the trusted plan internally, map the complete ledger, and
    // submit it to the existing Render/FrameAssembler exactly once.  No prefix
    // segment can be drawn before a later unsupported operation is discovered.
    static bool RenderMappedBatch(TsukiTitleGpuGl::Renderer &renderer,
                                  const RootSegmentRegistry &registry,
                                  const RootCaptureLedger &ledger,
                                  uint64_t current_generation,
                                  int logical_w, int logical_h,
                                  RootFrameSourceResolver &resolver,
                                  const uint8_t *opacity_table,
                                  const uint8_t *negative_table,
                                  std::string *error = nullptr)
    {
        RootSegmentPlan plan;
        if (!plan.Build(registry, ledger, current_generation, logical_w, logical_h, error))
            return false;
        const RootTargetSegment *first = plan.At(0) ? &plan.At(0)->segment : nullptr;
        if (!first) return Fail(error, "empty batch plan");
        for (int i = 0; i < plan.Count(); ++i)
        {
            const RootSegmentSpan *span = plan.At(i);
            if (!span || span->segment.target != first->target ||
                span->segment.target_w != first->target_w ||
                span->segment.target_h != first->target_h ||
                span->segment.target_type != 1)
                return Fail(error, "batch target identity mismatch");
        }

        RootCaptureLedger mapped;
        mapped.Begin(current_generation);
        for (int si = 0; si < plan.Count(); ++si)
        {
            const RootSegmentSpan *span = plan.At(si);
            const auto &items = ledger.Primitives();
            for (size_t k = 0; k < span->count; ++k)
            {
                const size_t index = span->begin + k;
                if (index >= items.size()) return Fail(error, "batch plan span out of range");
                const RootPrimitive &p = items[index];
                RootPrimitive q = p;
                q.dest_x = p.logical_x;
                q.dest_y = p.logical_y;
                q.target_buffer = first->target;
                q.target_type = 1;
                if (!mapped.Add(q))
                    return Fail(error, "batch mapped ledger add rejected");
            }
        }
        bool ok = false;
        try
        {
            // Existing Render performs all FrameItem/FrameAssembler semantic
            // checks before its single Composite call.
            ok = Render(renderer, mapped, first->target, logical_w, logical_h,
                        resolver, opacity_table, negative_table, error);
        }
        catch (...)
        {
            renderer.ResetSession();
            return Fail(error, "batch execution exception");
        }
        if (!ok)
        {
            // Precheck failures are already no-draw.  Composite itself clears
            // SessionValid on a real GL failure; keep that invalid state.
            return false;
        }
        return true;
    }

// R022-S22: explicit one-segment mapping.  The caller supplies the trusted
    // strip and logical surface; every record is checked against it before any
    // GPU work, then the existing Render path receives logical destinations.
    static bool RenderMappedSegment(TsukiTitleGpuGl::Renderer &renderer,
                                    const RootCaptureLedger &ledger,
                                    const RootTargetSegment &segment,
                                    uint64_t current_generation,
                                    int logical_w, int logical_h,
                                    RootFrameSourceResolver &resolver,
                                    const uint8_t *opacity_table,
                                    const uint8_t *negative_table,
                                    std::string *error = nullptr)
    {
        if (ledger.IsIncomplete())
            return Fail(error, "root ledger incomplete");
        if (ledger.Count() == 0)
            return Fail(error, "empty root ledger");
        if (!segment.target || segment.target_type != 1 || segment.sequence == 0 ||
            segment.generation == 0 || current_generation == 0 ||
            segment.generation != current_generation ||
            ledger.GenerationNumber() != current_generation)
            return Fail(error, "segment generation/target mismatch");
        if (segment.target_w <= 0 || segment.target_h <= 0 ||
            segment.clip_w <= 0 || segment.clip_h <= 0 ||
            segment.logical_w != segment.clip_w || segment.logical_h != segment.clip_h ||
            segment.clip_x < 0 || segment.clip_y < 0 ||
            segment.logical_x < 0 || segment.logical_y < 0 ||
            static_cast<int64_t>(segment.clip_x) + segment.clip_w > segment.target_w ||
            static_cast<int64_t>(segment.clip_y) + segment.clip_h > segment.target_h)
            return Fail(error, "invalid segment rect");
        if (logical_w <= 0 || logical_h <= 0 ||
            static_cast<int64_t>(segment.logical_x) + segment.logical_w > logical_w ||
            static_cast<int64_t>(segment.logical_y) + segment.logical_h > logical_h)
            return Fail(error, "segment logical out of surface");

        RootCaptureLedger mapped;
        mapped.Begin(current_generation);
        for (const RootPrimitive &p : ledger.Primitives())
        {
            if (p.generation != current_generation || p.target_generation != current_generation ||
                !p.has_target_segment || p.target_segment != segment.sequence ||
                p.target_buffer != segment.target || p.target_w != segment.target_w ||
                p.target_h != segment.target_h || p.target_type != 1 ||
                p.target_logical_x != segment.logical_x || p.target_logical_y != segment.logical_y ||
                p.target_logical_w != segment.logical_w || p.target_logical_h != segment.logical_h ||
                p.target_clip_x != segment.clip_x || p.target_clip_y != segment.clip_y ||
                p.target_clip_w != segment.clip_w || p.target_clip_h != segment.clip_h)
                return Fail(error, "record not in bound segment");
            if (p.dest_w <= 0 || p.dest_h <= 0 || p.logical_w != p.dest_w ||
                p.logical_h != p.dest_h ||
                p.logical_x < segment.logical_x || p.logical_y < segment.logical_y ||
                static_cast<int64_t>(p.logical_x) + p.logical_w >
                    static_cast<int64_t>(segment.logical_x) + segment.logical_w ||
                static_cast<int64_t>(p.logical_y) + p.logical_h >
                    static_cast<int64_t>(segment.logical_y) + segment.logical_h ||
                p.dest_x < segment.clip_x || p.dest_y < segment.clip_y ||
                static_cast<int64_t>(p.dest_x) + p.dest_w >
                    static_cast<int64_t>(segment.clip_x) + segment.clip_w ||
                static_cast<int64_t>(p.dest_y) + p.dest_h >
                    static_cast<int64_t>(segment.clip_y) + segment.clip_h)
                return Fail(error, "record segment rect rejected");
            if (static_cast<int64_t>(p.logical_x) - segment.logical_x !=
                    static_cast<int64_t>(p.dest_x) - segment.clip_x ||
                static_cast<int64_t>(p.logical_y) - segment.logical_y !=
                    static_cast<int64_t>(p.dest_y) - segment.clip_y)
                return Fail(error, "record segment translation rejected");
            if (static_cast<int64_t>(p.logical_x) + p.logical_w > logical_w ||
                static_cast<int64_t>(p.logical_y) + p.logical_h > logical_h)
                return Fail(error, "record logical out of surface");

            RootPrimitive q = p;
            q.dest_x = p.logical_x;
            q.dest_y = p.logical_y;
            q.target_buffer = segment.target;
            q.target_type = 1;
            if (!mapped.Add(q))
                return Fail(error, "mapped ledger add rejected");
        }
        return Render(renderer, mapped, segment.target, logical_w, logical_h,
                      resolver, opacity_table, negative_table, error);
    }

private:
    static bool Fail(std::string *error, const char *reason)
    {
        if (error) *error = reason;
        return false;
    }
};
} // namespace TsukiTitleGpu
