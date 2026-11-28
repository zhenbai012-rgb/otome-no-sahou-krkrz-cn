// R022-S28E: same-generation CPU replay of the trusted root plan.
// This is the fallback bit that can replace eager projected CPU nodes later.
// It reuses the original bitmap Blt core and the production TsukiQlieQuad
// kernel; it never reads back the GPU.
#pragma once

#include "tsuki_title_root_capture.h"
#include "tsuki_qlie_quad.h"
#include "LayerBitmapIntf.h"

#include <map>
#include <memory>
#include <string>

namespace TsukiTitleGpu
{
class RootCpuReplay
{
public:
    static bool Build(const RootSegmentRegistry &registry,
                      const RootCaptureLedger &ledger,
                      uint64_t current_generation,
                      int logical_w, int logical_h,
                      std::shared_ptr<tTVPBaseBitmap> &out,
                      std::string *error = nullptr)
    {
        out.reset();
        if (error) error->clear();
        if (ledger.IsIncomplete()) return Fail(error, "replay ledger incomplete");
        if (logical_w <= 0 || logical_h <= 0 || logical_w > 4096 || logical_h > 4096)
            return Fail(error, "replay surface invalid");
        RootSegmentPlan plan;
        if (!plan.Build(registry, ledger, current_generation, logical_w, logical_h, error))
            return false;
        if (plan.Count() <= 0) return Fail(error, "replay empty plan");
        const RootTargetSegment *first = &plan.At(0)->segment;
        if (!first->target || first->target_type != 1) return Fail(error, "replay target invalid");
        const auto &items = ledger.Primitives();

        // Validate the complete batch before allocating/publishing a bitmap.
        for (int si = 0; si < plan.Count(); ++si)
        {
            const RootSegmentSpan *span = plan.At(si);
            if (!span) return Fail(error, "replay span missing");
            for (size_t k = 0; k < span->count; ++k)
            {
                const RootPrimitive &p = items[span->begin + k];
                if (p.generation != current_generation ||
                    p.target_generation != current_generation ||
                    p.target_buffer != first->target)
                    return Fail(error, "replay generation/target mismatch");
                if (p.kind != RootClear && p.kind != RootCopy && p.kind != RootBlt)
                    return Fail(error, "replay operation unsupported");
                if (p.kind == RootClear) continue;
                if (!p.source_snapshot) return Fail(error, "replay source snapshot missing");
                if (p.projected_blt || p.projected_copy)
                {
                    if (p.projected_generation != current_generation ||
                        !p.projected_source_snapshot)
                        return Fail(error, "replay projected payload missing");
                }
            }
        }

        std::shared_ptr<tTVPBaseBitmap> bmp =
            std::make_shared<tTVPBaseBitmap>(logical_w, logical_h, 32);
        if (!bmp || !bmp->GetScanLine(0)) return Fail(error, "replay bitmap allocation failed");
        bmp->Fill(tTVPRect(0, 0, logical_w, logical_h), 0);

        std::map<const void *, std::shared_ptr<tTVPBaseBitmap>> projected_nodes;
        for (int si = 0; si < plan.Count(); ++si)
        {
            const RootSegmentSpan *span = plan.At(si);
            for (size_t k = 0; k < span->count; ++k)
            {
                const RootPrimitive &p = items[span->begin + k];
                if (p.kind == RootClear)
                {
                    bmp->Fill(tTVPRect(p.logical_x, p.logical_y,
                                       p.logical_x + p.logical_w, p.logical_y + p.logical_h),
                              p.fill_color);
                    continue;
                }
                std::shared_ptr<tTVPBaseBitmap> src;
                if (p.projected_blt || p.projected_copy)
                {
                    auto it = projected_nodes.find(p.source_identity);
                    if (it != projected_nodes.end())
                        src = it->second;
                    else
                    {
                        std::shared_ptr<tTVPBaseBitmap> raw =
                            std::static_pointer_cast<tTVPBaseBitmap>(p.projected_source_snapshot);
                        if (!raw || p.dest_w <= 0 || p.dest_h <= 0 ||
                            p.projected_raw_w <= 0 || p.projected_raw_h <= 0)
                            return Fail(error, "replay projected source invalid");
                        src = std::make_shared<tTVPBaseBitmap>(p.dest_w, p.dest_h, 32);
                        if (!src || !src->GetScanLine(0))
                            return Fail(error, "replay projected node allocation failed");
                        TsukiQlieQuad(static_cast<uint8_t *>(const_cast<void *>(src->GetScanLine(0))), src->GetPitchBytes(),
                                      p.dest_w, p.dest_h,
                                      static_cast<const uint8_t *>(raw->GetScanLine(0)), raw->GetPitchBytes(),
                                      p.projected_raw_w, p.projected_raw_h,
                                      p.projected_src_x, p.projected_src_y,
                                      p.projected_src_w, p.projected_src_h,
                                      p.projected_quad);
                        projected_nodes[p.source_identity] = src;
                    }
                }
                else
                {
                    src = std::static_pointer_cast<tTVPBaseBitmap>(p.source_snapshot);
                    if (!src) return Fail(error, "replay source invalid");
                }
                const tTVPRect sr(p.src_x, p.src_y, p.src_x + p.src_w, p.src_y + p.src_h);
                bmp->Blt(p.logical_x, p.logical_y, src.get(), sr,
                         MethodFor(p.type), p.opacity, true);
            }
        }
        out = bmp;
        return true;
    }

private:
    static bool Fail(std::string *error, const char *reason)
    {
        if (error) *error = reason;
        return false;
    }
    static tTVPBBBltMethod MethodFor(int type)
    {
        switch (type)
        {
        case 1: return bmCopy;
        case 2: return bmAlpha;
        case 3: return bmAdd;
        case 4: return bmSub;
        case 5: return bmMul;
        case 8: return bmDodge;
        case 9: return bmDarken;
        case 10: return bmLighten;
        case 11: return bmScreen;
        case 12: return bmAddAlpha;
        case 13: return bmPsNormal;
        case 14: return bmPsAdditive;
        case 15: return bmPsSubtractive;
        case 16: return bmPsMultiplicative;
        case 17: return bmPsScreen;
        default: return bmAlpha;
        }
    }
};
} // namespace TsukiTitleGpu