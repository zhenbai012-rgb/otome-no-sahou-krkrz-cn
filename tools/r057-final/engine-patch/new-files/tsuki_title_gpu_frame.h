// R022-S09/S10: shared frame assembly and synchronous consumption for the two
// accepted ordinary-alpha/projected routes.  The SDL device and the host WGL
// test both call this component; neither keeps a parallel GlOp builder.
//
// BitmapProvider layout: Pixels() is the first pixel of the logical top row;
// Pitch() is the signed byte step to the next logical row.  Negative pitch is
// the native bottom-up storage layout and is normalized only at Upload.
#pragma once

#include "tsuki_title_gpu_gl.h"

#include <cstddef>
#include <cstdint>
#include <limits>
#include <string>
#include <vector>

namespace TsukiTitleGpuFrame
{
class BitmapProvider
{
public:
    virtual ~BitmapProvider() {}
    virtual const uint8_t *Pixels() const = 0;
    virtual int Pitch() const = 0;
    virtual int Width() const = 0;
    virtual int Height() const = 0;
};

struct FrameItem
{
    bool projected = false;
    bool copy = false; // explicit full-RGBA CopyRect primitive
    bool fill = false; // source-less full-RGBA Fill primitive
    uint32_t fill_color = 0;
    const BitmapProvider *source = nullptr;
    int dest_x = 0, dest_y = 0, dest_w = 0, dest_h = 0;
    int clip_x = 0, clip_y = 0, clip_w = 0, clip_h = 0;
    int type = 0, opacity = 255, target_type = 0;
    bool target_uses_alpha = false;
    double quad[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    double src_x = 0, src_y = 0, src_w = 0, src_h = 0;
    int raw_w = 0, raw_h = 0;
};

struct FrameInput
{
    const FrameItem *items = nullptr;
    size_t count = 0;
    const uint8_t *opacity_table = nullptr;
    const uint8_t *negative_table = nullptr;
};

class FrameAssembler
{
public:
    FrameAssembler() {}
    FrameAssembler(const FrameAssembler &) = delete;
    FrameAssembler &operator=(const FrameAssembler &) = delete;

    bool Render(TsukiTitleGpuGl::Renderer &renderer, int surface_w, int surface_h,
                const FrameInput &input, bool clear_first, std::string *error = nullptr)
    {
        views_.clear();
        ops_.clear();
        if (surface_w <= 0 || surface_h <= 0 || !input.items || input.count == 0)
            return Fail(error, "empty frame");
        views_.reserve(input.count);
        ops_.reserve(input.count);
        bool need_alpha = false;
        for (size_t i = 0; i < input.count; ++i)
        {
            const FrameItem &it = input.items[i];
            if (it.fill)
            {
                if (it.source || it.projected || it.copy || it.opacity != 255 ||
                    it.dest_w <= 0 || it.dest_h <= 0 || it.dest_x < 0 || it.dest_y < 0 ||
                    static_cast<int64_t>(it.dest_x) + it.dest_w > surface_w ||
                    static_cast<int64_t>(it.dest_y) + it.dest_h > surface_h)
                    return Fail(error, "unsupported fill item");
                TsukiTitleGpuGl::GlOp g;
                if (!TsukiTitleGpuGl::BuildFillGlOp(it.dest_x, it.dest_y,
                        it.dest_w, it.dest_h, it.fill_color, g))
                    return Fail(error, "fill assembly rejected");
                ops_.push_back(g);
                continue; // Fill-only does not require source or alpha tables
            }
            if (!it.source || !it.source->Pixels())
                return Fail(error, "source missing");
            const int src_w = it.source->Width(), src_h = it.source->Height();
            const int pitch = it.source->Pitch();
            const bool opaque_alpha = !it.copy && !it.projected &&
                (it.type == 1 || it.type == 2 || it.type == 3 || it.type == 5 || it.type == 11) &&
                it.target_type == 1 && !it.target_uses_alpha && it.opacity >= 0 && it.opacity <= 255;
            const bool projected_opaque = it.projected && !it.copy &&
                it.type == 2 && it.target_type == 1 && !it.target_uses_alpha &&
                it.opacity >= 0 && it.opacity <= 255;
            if (src_w <= 0 || src_h <= 0 || pitch == 0 || (pitch % 4) != 0 ||
                it.dest_w <= 0 || it.dest_h <= 0 || it.clip_w <= 0 || it.clip_h <= 0 ||
                (!it.copy && !opaque_alpha && !projected_opaque &&
                 (it.type != 2 || !it.target_uses_alpha)))
            {
                return Fail(error, "unsupported frame item");
            }
            const int64_t abs_pitch = pitch < 0 ? -static_cast<int64_t>(pitch)
                                                : static_cast<int64_t>(pitch);
            if (abs_pitch < static_cast<int64_t>(src_w) * 4 ||
                abs_pitch > std::numeric_limits<int>::max())
                return Fail(error, "invalid source pitch");
            if (it.copy)
            {
                if (it.opacity != 255 || it.dest_w != it.clip_w || it.dest_h != it.clip_h ||
                    it.clip_x < 0 || it.clip_y < 0)
                    return Fail(error, "unsupported copy item");
                if (it.projected)
                {
                    if (it.raw_w <= 0 || it.raw_h <= 0 ||
                        it.src_w <= 0.0 || it.src_h <= 0.0)
                        return Fail(error, "unsupported projected copy");
                    TsukiTitleGpuGl::SourceView sv;
                    sv.bits = it.source->Pixels();
                    sv.pitch = pitch; sv.x = 0; sv.y = 0;
                    sv.w = src_w; sv.h = src_h;
                    views_.push_back(sv);
                    TsukiTitleGpuGl::GlOp g;
                    if (!TsukiTitleGpuGl::BuildProjectedCopyGlOp(
                            views_.back(), it.raw_w, it.raw_h, it.quad,
                            it.src_x, it.src_y, it.src_w, it.src_h,
                            it.dest_x, it.dest_y, it.dest_w, it.dest_h,
                            it.clip_x, it.clip_y, it.clip_w, it.clip_h, g))
                        return Fail(error, "projected copy rejected");
                    ops_.push_back(g);
                }
                else
                {
                    if (static_cast<int64_t>(it.clip_x) + it.clip_w > src_w ||
                        static_cast<int64_t>(it.clip_y) + it.clip_h > src_h)
                        return Fail(error, "copy source crop rejected");
                    const int64_t byte_off = static_cast<int64_t>(it.clip_y) * pitch +
                                             static_cast<int64_t>(it.clip_x) * 4;
                    if (byte_off > std::numeric_limits<std::ptrdiff_t>::max() ||
                        byte_off < std::numeric_limits<std::ptrdiff_t>::min())
                        return Fail(error, "copy source offset overflow");
                    TsukiTitleGpuGl::SourceView sv;
                    sv.bits = it.source->Pixels() + static_cast<std::ptrdiff_t>(byte_off);
                    sv.pitch = pitch; sv.x = 0; sv.y = 0;
                    sv.w = it.clip_w; sv.h = it.clip_h;
                    views_.push_back(sv);
                    TsukiTitleGpuGl::GlOp g;
                    if (!TsukiTitleGpuGl::BuildOrdinaryCopyGlOp(
                            views_.back(), it.dest_x, it.dest_y, it.clip_w, it.clip_h, g))
                        return Fail(error, "ordinary copy rejected");
                    ops_.push_back(g);
                }
                continue; // copy-only does not require alpha tables
            }
            if (opaque_alpha)
            {
                if (it.dest_w != it.clip_w || it.dest_h != it.clip_h ||
                    it.clip_x < 0 || it.clip_y < 0 ||
                    static_cast<int64_t>(it.clip_x) + it.clip_w > src_w ||
                    static_cast<int64_t>(it.clip_y) + it.clip_h > src_h)
                    return Fail(error, "opaque alpha crop rejected");
                const int64_t byte_off = static_cast<int64_t>(it.clip_y) * pitch +
                                         static_cast<int64_t>(it.clip_x) * 4;
                if (byte_off > std::numeric_limits<std::ptrdiff_t>::max() ||
                    byte_off < std::numeric_limits<std::ptrdiff_t>::min())
                    return Fail(error, "opaque alpha source offset overflow");
                TsukiTitleGpuGl::SourceView sv;
                sv.bits = it.source->Pixels() + static_cast<std::ptrdiff_t>(byte_off);
                sv.pitch = pitch; sv.x = 0; sv.y = 0;
                sv.w = it.clip_w; sv.h = it.clip_h;
                views_.push_back(sv);
                TsukiTitleGpuGl::GlOp g;
                if (!TsukiTitleGpuGl::BuildOrdinaryAlphaOpaqueGlOp(
                        views_.back(), it.dest_x, it.dest_y, it.clip_w, it.clip_h,
                        it.type, it.target_type, it.opacity, g))
                    return Fail(error, "opaque alpha assembly rejected");
                ops_.push_back(g);
                continue; // bmAlpha to opaque does not require alpha tables
            }
            if (projected_opaque)
            {
                if (it.raw_w <= 0 || it.raw_h <= 0 ||
                    it.src_w <= 0.0 || it.src_h <= 0.0)
                    return Fail(error, "unsupported projected opaque item");
                TsukiTitleGpuGl::SourceView sv;
                sv.bits = it.source->Pixels();
                sv.pitch = pitch; sv.x = 0; sv.y = 0;
                sv.w = src_w; sv.h = src_h;
                views_.push_back(sv);
                TsukiTitleGpuGl::GlOp g;
                if (!TsukiTitleGpuGl::BuildProjectedOpaqueGlOp(
                        views_.back(), it.raw_w, it.raw_h, it.quad,
                        it.src_x, it.src_y, it.src_w, it.src_h,
                        it.dest_x, it.dest_y, it.dest_w, it.dest_h,
                        it.clip_x, it.clip_y, it.clip_w, it.clip_h,
                        it.type, it.target_type, it.opacity, g))
                    return Fail(error, "projected opaque rejected");
                ops_.push_back(g);
                continue; // projected bmAlpha to opaque has no AA table
            }
            if (it.projected)
            {
                if (it.opacity != 255 || it.raw_w <= 0 || it.raw_h <= 0 ||
                    it.src_w <= 0.0 || it.src_h <= 0.0)
                    return Fail(error, "unsupported projected item");
                TsukiTitleGpuGl::SourceView sv;
                sv.bits = it.source->Pixels();
                sv.pitch = it.source->Pitch();
                sv.x = 0; sv.y = 0;
                sv.w = it.source->Width(); sv.h = it.source->Height();
                views_.push_back(sv);
                TsukiTitleGpuGl::GlOp g;
                if (!TsukiTitleGpuGl::BuildProjectedGlOp(views_.back(), it.raw_w, it.raw_h,
                        it.quad, it.src_x, it.src_y, it.src_w, it.src_h,
                        it.dest_x, it.dest_y, it.dest_w, it.dest_h,
                        it.clip_x, it.clip_y, it.clip_w, it.clip_h,
                        it.type, it.opacity, g))
                    return Fail(error, "projected assembly rejected");
                ops_.push_back(g);
                need_alpha = true;
            }
            else
            {
                if (it.opacity < 0 || it.opacity > 255 ||
                    it.clip_x < 0 || it.clip_y < 0 ||
                    static_cast<int64_t>(it.clip_x) + it.clip_w > src_w ||
                    static_cast<int64_t>(it.clip_y) + it.clip_h > src_h ||
                    it.dest_w != it.clip_w || it.dest_h != it.clip_h)
                    return Fail(error, "ordinary crop rejected");
                const int64_t byte_off = static_cast<int64_t>(it.clip_y) * pitch +
                                         static_cast<int64_t>(it.clip_x) * 4;
                if (byte_off > std::numeric_limits<std::ptrdiff_t>::max() ||
                    byte_off < std::numeric_limits<std::ptrdiff_t>::min())
                    return Fail(error, "source offset overflow");
                TsukiTitleGpuGl::SourceView sv;
                sv.bits = it.source->Pixels() + static_cast<std::ptrdiff_t>(byte_off);
                sv.pitch = pitch;
                sv.x = 0; sv.y = 0;
                sv.w = it.clip_w; sv.h = it.clip_h;
                views_.push_back(sv);
                TsukiTitleGpuGl::GlOp g;
                if (!TsukiTitleGpuGl::BuildOrdinaryAlphaGlOp(
                        views_.back(), it.dest_x, it.dest_y, it.clip_w, it.clip_h,
                        it.type, it.target_uses_alpha, it.opacity, g))
                    return Fail(error, "ordinary assembly rejected");
                ops_.push_back(g);
                need_alpha = true;
            }
        }
        if (need_alpha && !renderer.HasAlphaTables())
        {
            if (!input.opacity_table || !input.negative_table)
                return Fail(error, "alpha tables missing");
            if (!renderer.SetAlphaTables(input.opacity_table, input.negative_table))
                return Fail(error, "alpha table supply failed");
        }
        const bool ok = renderer.Composite(ops_, surface_w, surface_h, clear_first);
        if (!ok)
        {
            if (error) *error = renderer.last_error;
            views_.clear();
            ops_.clear();
            return false;
        }
        // The component is synchronous: all GlOp SourceView pointers are valid
        // only for this call, and are released before returning to the caller.
        views_.clear();
        ops_.clear();
        return true;
    }

private:
    std::vector<TsukiTitleGpuGl::SourceView> views_;
    std::vector<TsukiTitleGpuGl::GlOp> ops_;

    bool Fail(std::string *error, const char *message)
    {
        ops_.clear();
        views_.clear();
        if (error) *error = message;
        return false;
    }
};
} // namespace TsukiTitleGpuFrame
