// R020 narrow direct-GPU path for the title P_Sakura family.
//
// This module deliberately does NOT contain the archived R016/R017 atlas
// bridge: there is no atlas, no GPU->CPU readback, no node-bitmap scatter and
// no replay list.  It only provides
//   * the exact TVP InternalAffineBlt scanline plan used by the original
//     affineCopy (same 16.16 intersection/DDA arithmetic), and
//   * a tiny interface the SDLOGL draw device implements, so the real KAG
//     layer tree can submit the ordered title segment on the GPU.
#pragma once

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <memory>
#include <vector>

class tTVPBaseBitmap;
struct tTVPRect;

namespace TsukiTitleGpu
{
struct AffineRow
{
    int32_t x0 = 0, x1 = 0;   // destination span, [x0,x1)
    int32_t sx0 = 0, sy0 = 0; // source 16.16 at x0
    int32_t sxs = 0, sys = 0; // source 16.16 step per pixel
};

inline int32_t WrapMul(int32_t a, int32_t b)
{
    return static_cast<int32_t>(static_cast<uint32_t>(a) * static_cast<uint32_t>(b));
}
inline int32_t WrapAdd(int32_t a, int32_t b)
{
    return static_cast<int32_t>(static_cast<uint32_t>(a) + static_cast<uint32_t>(b));
}
inline int32_t Div16(int32_t x, int32_t y)
{
    return static_cast<int32_t>(static_cast<int64_t>(x) * 65536 / y);
}
inline int32_t Mul16(int32_t x, int32_t y)
{
    return static_cast<int32_t>(static_cast<int64_t>(x) * y / 65536);
}

// Replicates tTVPBaseBitmap::AffineBlt(matrix) -> InternalAffineBlt's
// scanline setup for a destination bitmap of dw x dh and source rectangle
// (sx,sy,sw,sh).  a,b,c,d,tx,ty follow the TJS affineCopy order:
//   x' = a*x + c*y + tx,  y' = b*x + d*y + ty
inline bool BuildAffinePlan(int dw, int dh, int sx, int sy, int sw, int sh,
                            double a, double b, double c, double d, double tx, double ty,
                            std::vector<AffineRow> &rows, int32_t &sxstep_out, int32_t &systep_out)
{
    rows.assign(static_cast<size_t>(std::max(0, dh)), AffineRow{});
    sxstep_out = systep_out = 0;
    if (dw <= 0 || dh <= 0 || sw <= 0 || sh <= 0) return false;
    const int32_t srcrect_l = sx, srcrect_t = sy;
    const int32_t srcrect_r = sx + sw, srcrect_b = sy + sh;

    // AffineBlt(matrix) uses the pixel centres of the source rectangle.
    const double ulx = a * (-0.5) + c * (-0.5) + tx;
    const double uly = b * (-0.5) + d * (-0.5) + ty;
    const double urx = a * (sw - 0.5) + c * (-0.5) + tx;
    const double ury = b * (sw - 0.5) + d * (-0.5) + ty;
    const double blx = a * (-0.5) + c * (sh - 0.5) + tx;
    const double bly = b * (-0.5) + d * (sh - 0.5) + ty;

    const int32_t px0 = static_cast<int32_t>(ulx * 65536.0);
    const int32_t py0 = static_cast<int32_t>(uly * 65536.0);
    const int32_t px1 = static_cast<int32_t>(urx * 65536.0);
    const int32_t py1 = static_cast<int32_t>(ury * 65536.0);
    const int32_t px3 = static_cast<int32_t>(blx * 65536.0);
    const int32_t py3 = static_cast<int32_t>(bly * 65536.0);

    int32_t px[4], py[4];
    px[0] = px0; py[0] = py0;
    px[1] = px1; py[1] = py1;
    px[2] = WrapAdd(WrapAdd(px1, -px0), px3);
    py[2] = WrapAdd(WrapAdd(py1, -py0), py3);
    px[3] = px3; py[3] = py3;

    const int32_t scanlinestart = std::min(std::min(py[0], py[1]), std::min(py[2], py[3]));
    const int32_t scanlineend = std::max(std::max(py[0], py[1]), std::max(py[2], py[3]));

    const int32_t rl = sx * 65536 - 32768;
    const int32_t rt = sy * 65536 - 32768;
    const int32_t rr = (sx + sw) * 65536 - 32768;
    const int32_t rb = (sy + sh) * 65536 - 32768;

    const double dv01x = (px[1] - px[0]) * (1.0 / 65536.0);
    const double dv01y = (py[1] - py[0]) * (1.0 / 65536.0);
    const double dv02x = (px[2] - px[0]) * (1.0 / 65536.0);
    const double dv02y = (py[2] - py[0]) * (1.0 / 65536.0);

    int32_t sxstep = 0, systep = 0;
    if (py[1] == py[0])
    {
        if (dv01x == 0.0) return false;
        sxstep = static_cast<int32_t>((rr - rl) / dv01x);
        systep = 0;
    }
    else if (py[2] == py[0])
    {
        if (dv02x == 0.0) return false;
        sxstep = 0;
        systep = static_cast<int32_t>((rb - rt) / dv02x);
    }
    else
    {
        if (dv01y == 0.0 || dv02y == 0.0) return false;
        const double x01 = dv01x / dv01y;
        const double s01 = (rr - rl) / dv01y;
        const double x02 = dv02x / dv02y;
        const double s02 = (rt - rb) / dv02y;
        const double len = x01 - x02;
        if (len == 0.0) return false;
        sxstep = static_cast<int32_t>(s01 / len);
        systep = static_cast<int32_t>(s02 / len);
    }
    sxstep_out = sxstep;
    systep_out = systep;

    int32_t yc = static_cast<int32_t>((scanlinestart + 32768) / 65536);
    int32_t yclim = static_cast<int32_t>((scanlineend + 32768) / 65536);
    if (yc < 0) yc = 0;
    if (yclim >= dh) yclim = dh - 1;
    if (yc >= dh || yclim < 0) return false;

    for (; yc <= yclim; ++yc)
    {
        const int32_t yl = static_cast<int32_t>(static_cast<int64_t>(yc) * 65536);
        if (yl < scanlinestart || yl >= scanlineend) continue;

        int line_code0 = -1;
        int32_t where0 = 0;
        for (int code = 0; code < 4; ++code)
        {
            const int ip0 = code, ip1 = (code + 1) & 3;
            if (py[ip0] == yl && py[ip1] == yl)
            {
                where0 = px[ip1] > px[ip0] ? 0 : 65536;
                line_code0 = code + 8;
                break;
            }
            if (py[ip0] <= yl && py[ip1] > yl)
            {
                where0 = Div16(yl - py[ip0], py[ip1] - py[ip0]);
                line_code0 = code;
                break;
            }
            if (py[ip0] > yl && py[ip1] <= yl)
            {
                where0 = Div16(py[ip0] - yl, py[ip0] - py[ip1]);
                line_code0 = code;
                break;
            }
        }
        if (line_code0 < 0) continue;

        int line_code1 = -1;
        int32_t where1 = 0;
        if (line_code0 < 4)
        {
            for (int code = 0; code < 4; ++code)
            {
                if (code == line_code0) continue;
                const int ip0 = code, ip1 = (code + 1) & 3;
                if (py[ip0] == yl && py[ip1] == yl)
                {
                    where1 = px[ip1] > px[ip0] ? 0 : 65536;
                    line_code1 = code + 8;
                    break;
                }
                if (py[ip0] <= yl && py[ip1] > yl)
                {
                    where1 = Div16(yl - py[ip0], py[ip1] - py[ip0]);
                    line_code1 = code;
                    break;
                }
                if (py[ip0] > yl && py[ip1] <= yl)
                {
                    where1 = Div16(py[ip0] - yl, py[ip0] - py[ip1]);
                    line_code1 = code;
                    break;
                }
            }
        }
        else
        {
            line_code0 &= 3;
            line_code1 = line_code0;
            where1 = 65536 - where0;
        }
        if (line_code1 < 0) continue;
        if (line_code1 >= 4) line_code1 &= 3;

        int32_t ll = 0, rrx = 0, sxl = 0, syl = 0, sxr = 0, syr = 0;
        switch (line_code0)
        {
        case 0:
            ll = WrapAdd(Mul16(px[1] - px[0], where0), px[0]);
            sxl = WrapAdd(Mul16(rr - rl, where0), rl);
            syl = rt;
            break;
        case 1:
            ll = WrapAdd(Mul16(px[2] - px[1], where0), px[1]);
            sxl = rr;
            syl = WrapAdd(Mul16(rb - rt, where0), rt);
            break;
        case 2:
            ll = WrapAdd(Mul16(px[3] - px[2], where0), px[2]);
            sxl = WrapAdd(Mul16(rl - rr, where0), rr);
            syl = rb;
            break;
        case 3:
            ll = WrapAdd(Mul16(px[0] - px[3], where0), px[3]);
            sxl = rl;
            syl = WrapAdd(Mul16(rt - rb, where0), rb);
            break;
        default:
            continue;
        }
        switch (line_code1)
        {
        case 0:
            rrx = WrapAdd(Mul16(px[1] - px[0], where1), px[0]);
            sxr = WrapAdd(Mul16(rr - rl, where1), rl);
            syr = rt;
            break;
        case 1:
            rrx = WrapAdd(Mul16(px[2] - px[1], where1), px[1]);
            sxr = rr;
            syr = WrapAdd(Mul16(rb - rt, where1), rt);
            break;
        case 2:
            rrx = WrapAdd(Mul16(px[3] - px[2], where1), px[2]);
            sxr = WrapAdd(Mul16(rl - rr, where1), rr);
            syr = rb;
            break;
        case 3:
            rrx = WrapAdd(Mul16(px[0] - px[3], where1), px[3]);
            sxr = rl;
            syr = WrapAdd(Mul16(rt - rb, where1), rb);
            break;
        default:
            continue;
        }

        if (ll > rrx)
        {
            std::swap(ll, rrx);
            std::swap(sxl, sxr);
            std::swap(syl, syr);
        }

        const uint32_t u0 = static_cast<uint32_t>(ll) + 0x7FFFFFFFu;
        int32_t l = static_cast<int32_t>(u0 / 65536u) - 32768 + 1;
        sxl = WrapAdd(sxl, Mul16(65535 - static_cast<int32_t>(u0 % 65536u), sxstep));
        syl = WrapAdd(syl, Mul16(65535 - static_cast<int32_t>(u0 % 65536u), systep));
        const uint32_t u1 = static_cast<uint32_t>(rrx) + 0x7FFFFFFFu;
        int32_t r = static_cast<int32_t>(u1 / 65536u) - 32768 + 1;

        if (l < 0)
        {
            const int32_t dd = -l;
            sxl = WrapAdd(sxl, WrapMul(dd, sxstep));
            syl = WrapAdd(syl, WrapMul(dd, systep));
            l = 0;
        }
        if (r > dw) r = dw;
        if (r <= l) continue;

        // Exact replication of TVPDoBilinearAffineLoop's end trimming: pixels
        // whose source sample lies outside srcrect at either end of the span
        // are not drawn at all (interior samples are clamped by FIX_SX_SY).
        {
            int32_t len_remain = r - l;
            int32_t tpx = WrapAdd(WrapAdd(sxl, 32768), WrapMul(len_remain - 1, sxstep));
            int32_t tpy = WrapAdd(WrapAdd(syl, 32768), WrapMul(len_remain - 1, systep));
            while (len_remain > 0)
            {
                const int32_t sx = tpx >> 16, sy = tpy >> 16;
                if (sx >= srcrect_l && sx < srcrect_r && sy >= srcrect_t && sy < srcrect_b) break;
                tpx = WrapAdd(tpx, -sxstep);
                tpy = WrapAdd(tpy, -systep);
                --len_remain;
            }
            tpx = WrapAdd(sxl, 32768);
            tpy = WrapAdd(syl, 32768);
            while (len_remain > 0)
            {
                const int32_t sx = tpx >> 16, sy = tpy >> 16;
                if (sx >= srcrect_l && sx < srcrect_r && sy >= srcrect_t && sy < srcrect_b) break;
                ++l;
                tpx = WrapAdd(tpx, sxstep);
                tpy = WrapAdd(tpy, systep);
                --len_remain;
                sxl = WrapAdd(sxl, sxstep);
                syl = WrapAdd(syl, systep);
            }
            if (len_remain <= 0) continue;
            r = l + len_remain;
            if (r <= l) continue;
        }

        AffineRow row;
        row.x0 = l;
        row.x1 = r;
        row.sx0 = sxl;
        row.sy0 = syl;
        row.sxs = sxstep;
        row.sys = systep;
        rows[static_cast<size_t>(yc)] = row;
    }
    return true;
}

// One GPU-visible draw in the title segment, in real tree order.
struct TitleOp
{
    enum Kind { Layer, Petal } kind = Layer;
    const tTVPBaseBitmap *src = nullptr;   // layer bitmap or petal source bitmap
    tTVPBaseBitmap *dest = nullptr;  // petal destination node bitmap (identity)
    int dest_x = 0, dest_y = 0;            // top-left in the final surface
    int clip_x = 0, clip_y = 0, clip_w = 0, clip_h = 0; // source rectangle
    int type = 0;                          // tTVPLayerType
    int opacity = 255;
    // petal affine plan / CPU replay data
    int sx = 0, sy = 0, sw = 0, sh = 0;
    int bw = 0, bh = 0;
    double m[6] = {1, 0, 0, 1, 0, 0};
    std::vector<AffineRow> rows;
    int32_t sxstep = 0, systep = 0;
};

// R022-S05: a real projected leaf descriptor shared by the native method, the
// SDL device and the small C++ contract test.  All eight quad doubles are
// copied; local_quad is the absolute quad minus the clip origin exactly once.
struct ProjectedLayerAssociation
{
    // Copyable, non-owning structural identity captured from the real target
    // Layer at registration; never a raw parent pointer.
    int dest_type = 0;
    int dest_absolute = -1;
    int parent_type = 0;
    int parent_absolute = -1;
    int grandparent_type = 0;
    int grandparent_absolute = -1;
    bool dest_is_primary = false;
    bool parent_is_binder = false;
    uint64_t generation = 0;
};

struct ProjectedLeaf;
class ProjectedDestination
{
public:
    virtual ~ProjectedDestination() = default;
    virtual bool Valid(const ProjectedLeaf &, uint64_t generation) const = 0;
    virtual bool Materialize(const ProjectedLeaf &, const tTVPBaseBitmap *, uint64_t generation) = 0;
};

struct ProjectedLeaf
{
    const tTVPBaseBitmap *src = nullptr;
    tTVPBaseBitmap *dest = nullptr;
    int sx = 0, sy = 0, sw = 0, sh = 0;
    double quad[8] = {0, 0, 0, 0, 0, 0, 0, 0};       // absolute screen pixels
    double local_quad[8] = {0, 0, 0, 0, 0, 0, 0, 0}; // quad - (left, top)
    int left = 0, top = 0, right = 0, bottom = 0;    // clip
    int opacity = 255, blend = 0;
    uint64_t generation = 0;
    ProjectedLayerAssociation layer_origin;
    std::shared_ptr<ProjectedDestination> destination_owner;
};

// Numeric/descriptor validation only.  Bitmap extents are checked by the
// device, which has the complete tTVPBaseBitmap definition.  This helper does
// not retain TJS arrays or closures.
inline bool BuildProjectedLeaf(tTVPBaseBitmap *dest, const tTVPBaseBitmap *src,
                               int sx, int sy, int sw, int sh, const double *quad,
                               int left, int top, int right, int bottom,
                               int opacity, int blend, ProjectedLeaf &out)
{
    if (!dest || !src || !quad) return false;
    if (sx < 0 || sy < 0 || sw <= 0 || sh <= 0) return false;
    if (left < 0 || top < 0 || right <= left || bottom <= top) return false;
    if (right > 8192 || bottom > 8192) return false;
    if (opacity < 0 || opacity > 255 || blend < 0 || blend > 11) return false;
    for (int i = 0; i < 8; ++i)
    {
        const double v = quad[i];
        if (!std::isfinite(v) || v < -1.0e7 || v > 1.0e7) return false;
    }
    out.dest = dest;
    out.src = src;
    out.sx = sx; out.sy = sy; out.sw = sw; out.sh = sh;
    out.left = left; out.top = top; out.right = right; out.bottom = bottom;
    out.opacity = opacity; out.blend = blend;
    out.generation = 0;
    for (int i = 0; i < 8; ++i)
    {
        out.quad[i] = quad[i];
        out.local_quad[i] = quad[i] - (i & 1 ? static_cast<double>(top) : static_cast<double>(left));
    }
    return true;
}

class iTitleGpu
{
public:
    virtual ~iTitleGpu() {}
    virtual bool Ready() const = 0;
    // Starts a pending registration generation.  Petals registered after this
    // call (and before BeginFrame) belong to the frame that is about to be
    // composed; the previous frame's records are not reused.
    virtual void ArmNextFrame() = 0;
    virtual bool FrameActive() const = 0;
    // Consumes the pending generation.  Returns true when a new retained
    // session was created (the caller must force a full primary redraw).
    virtual bool BeginFrame(int surface_w, int surface_h) = 0;
    virtual bool FinishFrame() = 0;
    virtual bool GpuSurfaceReady() const = 0;
    virtual void DrawSurface(const float *position, int surface_w, int surface_h) = 0;
    // Accepted while a generation is pending or active.
    virtual bool RegisterPetal(tTVPBaseBitmap *dest, const tTVPBaseBitmap *src,
                               int sx, int sy, int sw, int sh,
                               double a, double b, double c, double d, double tx, double ty,
                               int left, int top, int right, int bottom,
                               int opacity, int blend) = 0;
    // R022-S05: records a real projected leaf for the current generation.
    // Returns 2 for eager CPU, 3 only with an owned validated destination and
    // complete deferred materialization/repaint support. 0 rejects the entry.
    virtual int RegisterProjectedLeaf(const ProjectedLeaf &leaf) = 0;
    virtual void PrepareCpuRead(const tTVPBaseBitmap *) {}
    virtual bool TakeCpuRedraw() { return false; }
    // Records every ordered primary-leaf draw, including unsupported types.
    virtual void SubmitLayer(tTVPBaseBitmap *bmp, const tTVPRect &dest,
                             const tTVPRect &clip, int type, int opacity,
                             int target_type) = 0;
    // R022-S12 root DrawCompleted primitive observation.  These calls only
    // build a bounded ledger; they never replace the original CPU operation.
    virtual void BeginRootCapture() = 0;
    virtual bool RootCaptureActive() const = 0;
    // A descendant may borrow the primary strip bitmap and write in place.
    // Identify that exact live strip, including its buffer-to-window offset.
    virtual bool RootTargetCoordinates(const void *target, int &dx, int &dy,
                                       int &target_type) const { return false; }
    // R022-S28A: one real primary window Draw observation ticket.  It starts
    // unproven and is closed by the Draw RAII scope.
    virtual bool BeginRootDrawObservation(const void *target, int type, int opacity,
                                          bool transition, bool cache_enabled,
                                          int visible_children, bool exposed_intersect) = 0;
    virtual void CompleteRootDrawObservation() = 0;
    virtual void EndRootDrawObservation() = 0;
    virtual void RejectRootDrawObservation(const char *reason) = 0;
    virtual bool RootDrawObservationPassed(const void *target, uint64_t generation) const = 0;
    // R022-S21: one actual primary opaque Draw strip.  The buffer clip may
    // start at 0 while logical y advances; both are kept separately.
    virtual bool BeginRootTargetSegment(const void *target, int target_w, int target_h,
                                        int clip_x, int clip_y, int clip_w, int clip_h,
                                        int logical_x, int logical_y, int logical_w, int logical_h,
                                        int target_type) = 0;
    virtual void EndRootTargetSegment() = 0;
    virtual bool CaptureRootCopy(const tTVPBaseBitmap *src,
                                 const void *target_buffer,
                                 const tTVPRect &dest_buffer,
                                 const tTVPRect &dest_logical,
                                 const tTVPRect &src_rect,
                                 int type, int opacity, int target_type) = 0;
    virtual bool CaptureRootBlt(const tTVPBaseBitmap *src,
                                const void *target_buffer,
                                const tTVPRect &dest_buffer,
                                const tTVPRect &dest_logical,
                                const tTVPRect &src_rect,
                                int type, int opacity, int target_type) = 0;
    virtual bool CaptureRootClear(const void *target_buffer,
                                  const tTVPRect &dest_buffer,
                                  const tTVPRect &dest_logical,
                                  uint32_t fill_color, int target_type) = 0;
    // A root strip write was reproduced in the ledger, so its CPU raster is
    // skipped.  Only destinations covered by a recorded segment are skipped.
    virtual void NoteSkippedCpuWrite() = 0;
    // Present-path timing, reported by the draw device so the next step knows whether
    // the frame interval is spent in Show()/swap or elsewhere.
    virtual void NoteShowTime(int64_t us) = 0;
    virtual void NoteSwapTime(int64_t us) = 0;
    virtual void MarkRootCaptureIncomplete(const char *reason) = 0;
    // The retained GPU/CPU frame must be rebuilt with a full primary redraw
    // once (session start, fallback, or GPU disable).
    virtual bool NeedsFullRedraw() const = 0;
    virtual void ConsumeFullRedraw() = 0;
    virtual void EndSession() = 0;
    virtual void Abort() = 0;
    virtual int Stat(int index) = 0;
};

} // namespace TsukiTitleGpu

TsukiTitleGpu::iTitleGpu *TVPGetTitleGpu();
void TVPRegisterTitleGpu(TsukiTitleGpu::iTitleGpu *device);
