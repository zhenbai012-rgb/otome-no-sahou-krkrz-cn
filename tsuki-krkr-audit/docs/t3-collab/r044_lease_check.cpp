// R044: one small host check for the production projected-destination lease.
//
// It exercises the exact predicates the TJS adapter uses
// (tsuki_title_projected_lease.h) and the exact materialization kernel
// (TsukiQlieQuad).  The reference image is produced from the *absolute* quad
// over the full screen and then cropped to the node rectangle the TJS code
// derives, so the check is sensitive to a wrong left/top rebasing, a wrong
// destination size or a wrong pitch.  TJS object liveness is not modelled here;
// it needs the real VM and is covered by the device run instead.
#include "tsuki_title_projected_lease.h"
#include "tsuki_qlie_quad.h"

#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>

namespace
{
constexpr int kScreenW = 1280;
constexpr int kScreenH = 720;
int Failures = 0;
int Cases = 0;

void Check(bool ok, const char *name)
{
    ++Cases;
    std::printf("%s %s\n", ok ? "ok  " : "FAIL", name);
    if (!ok) ++Failures;
}

struct FakeBitmap
{
    int w = 0, h = 0, pitch = 0;
    std::vector<uint8_t> pixels;
    void Reset(int width, int height)
    {
        w = width; h = height; pitch = width * 4;
        pixels.assign(static_cast<size_t>(pitch) * height, 0);
    }
    uint8_t *Line(int y) { return pixels.data() + static_cast<size_t>(pitch) * y; }
    const uint8_t *Line(int y) const { return pixels.data() + static_cast<size_t>(pitch) * y; }
};

uint32_t Pattern(int x, int y)
{
    const uint32_t r = static_cast<uint32_t>((x * 7 + y * 3) & 255);
    const uint32_t g = static_cast<uint32_t>((x * 11 + 40) & 255);
    const uint32_t b = static_cast<uint32_t>((y * 13 + 90) & 255);
    const uint32_t a = 96u + static_cast<uint32_t>((x + y) & 127);
    return r | (g << 8) | (b << 16) | (a << 24);
}

// Same projection as global.QABMP.projectQuad in qlie_abmp.ks.
bool ProjectQuad(const double mat[12], double w, double h, double xy[8])
{
    const double uv[8] = {0, 0, w, 0, w, h, 0, h};
    bool inside = false;
    for (int i = 0; i < 4; ++i)
    {
        const double u = uv[i * 2], v = uv[i * 2 + 1];
        const double z = 1000.0 + mat[6] * u + mat[7] * v + mat[11];
        if (z >= 10.0) inside = true;
        const double scale = 1000.0 / std::max(10.0, z);
        xy[i * 2] = 640.0 + (mat[0] * u + mat[1] * v + mat[9] - 640.0) * scale;
        xy[i * 2 + 1] = 360.0 + (mat[3] * u + mat[4] * v + mat[10] - 360.0) * scale;
    }
    return inside;
}

struct Case
{
    const char *name;
    double mat[12];
    int sx, sy, sw, sh;
};

int BytesDifferent(const std::vector<uint8_t> &a, const std::vector<uint8_t> &b)
{
    if (a.size() != b.size()) return 1 << 30;
    int n = 0;
    for (size_t i = 0; i < a.size(); ++i) if (a[i] != b[i]) ++n;
    return n;
}
} // namespace

int main()
{
    const int src_w = 200, src_h = 150;
    FakeBitmap src;
    src.Reset(src_w, src_h);
    for (int y = 0; y < src_h; ++y)
        for (int x = 0; x < src_w; ++x)
        {
            const uint32_t texel = Pattern(x, y);
            std::memcpy(src.Line(y) + x * 4, &texel, 4);
        }

    const Case cases[] = {
        // Rotated/scale petal that starts above the screen: exercises the
        // floor/min clamp to 0 for top and a non-zero left.
        {"rotated_partially_offscreen",
         {0.8, 0.45, 0, -0.45, 0.8, 0, 0, 0, 0, 140.0, -30.0, 0}, 0, 0, 200, 150},
        // Same shape fully on screen.
        {"rotated_inside",
         {0.8, 0.45, 0, -0.45, 0.8, 0, 0, 0, 0, 400.0, 200.0, 0}, 0, 0, 200, 150},
        // Cropped source rectangle plus a different matrix.
        {"cropped_source",
         {0.62, -0.31, 0, 0.31, 0.62, 0, 0, 0, 0, 210.0, 140.0, 0}, 10, 20, 120, 90},
    };

    for (const Case &c : cases)
    {
        double xy[8];
        if (!ProjectQuad(c.mat, c.sw, c.sh, xy))
        {
            Check(false, c.name);
            continue;
        }
        double minx = xy[0], miny = xy[1], maxx = xy[0], maxy = xy[1];
        for (int i = 1; i < 4; ++i)
        {
            minx = std::min(minx, xy[i * 2]); maxx = std::max(maxx, xy[i * 2]);
            miny = std::min(miny, xy[i * 2 + 1]); maxy = std::max(maxy, xy[i * 2 + 1]);
        }
        const int left = std::max(0, static_cast<int>(std::floor(minx)));
        const int top = std::max(0, static_cast<int>(std::floor(miny)));
        const int right = std::min(kScreenW, static_cast<int>(std::ceil(maxx)));
        const int bottom = std::min(kScreenH, static_cast<int>(std::ceil(maxy)));
        const int dest_w = right - left, dest_h = bottom - top;

        double local[8];
        for (int i = 0; i < 4; ++i)
        {
            local[i * 2] = xy[i * 2] - left;
            local[i * 2 + 1] = xy[i * 2 + 1] - top;
        }

        // Reference: the same absolute quad rasterized over the whole screen and
        // cropped to the node rectangle, i.e. the pixels the original CPU path
        // must have produced for this node before the lease existed.
        std::vector<uint8_t> full(static_cast<size_t>(kScreenW) * kScreenH * 4, 0);
        TsukiQlieQuad(full.data(), kScreenW * 4, kScreenW, kScreenH,
                      src.pixels.data(), src.pitch, src.w, src.h,
                      c.sx, c.sy, c.sw, c.sh, xy);
        std::vector<uint8_t> reference(static_cast<size_t>(dest_w) * dest_h * 4, 0);
        for (int y = 0; y < dest_h; ++y)
            std::memcpy(reference.data() + static_cast<size_t>(y) * dest_w * 4,
                        full.data() + (static_cast<size_t>(top + y) * kScreenW + left) * 4,
                        static_cast<size_t>(dest_w) * 4);

        // Materialized node: the lease writes into exactly this bitmap.
        FakeBitmap node;
        node.Reset(dest_w, dest_h);
        std::memset(node.pixels.data(), 0xCD, node.pixels.size());
        TsukiTitleGpu::ProjectedLeaseCore lease;
        lease.Identity = &node;
        lease.Pixels = node.Line(0);
        lease.Width = node.w;
        lease.Height = node.h;
        lease.Pitch = node.pitch;
        const bool accepted = lease.Accept(&node, 7, 7, node.Line(0), node.w, node.h, node.pitch);
        Check(accepted, (std::string(c.name) + ": lease accepts the live node").c_str());
        if (accepted)
        {
            TsukiQlieQuad(node.Line(0), lease.Pitch, lease.Width, lease.Height,
                          src.Line(0), src.pitch, src.w, src.h,
                          c.sx, c.sy, c.sw, c.sh, local);
        }
        const int diff = BytesDifferent(node.pixels, reference);
        std::printf("     %s: %dx%d at (%d,%d) diff_bytes=%d\n", c.name, dest_w, dest_h, left, top, diff);
        Check(diff == 0, (std::string(c.name) + ": materialized RGBA equals the CPU reference").c_str());

        // Control: feeding the absolute quad into the node-local space must be
        // visually different, otherwise the comparison above proves nothing.
        FakeBitmap wrong;
        wrong.Reset(dest_w, dest_h);
        TsukiQlieQuad(wrong.Line(0), wrong.pitch, wrong.w, wrong.h,
                      src.Line(0), src.pitch, src.w, src.h,
                      c.sx, c.sy, c.sw, c.sh, xy);
        Check(BytesDifferent(wrong.pixels, reference) > 0,
              (std::string(c.name) + ": control rejects an absolute quad in local space").c_str());

        // Rejections on this very lease.
        Check(!lease.Accept(&node, 7, 8, node.Line(0), node.w, node.h, node.pitch),
              (std::string(c.name) + ": later generation rejected").c_str());
        Check(!lease.Accept(&node, 6, 7, node.Line(0), node.w, node.h, node.pitch),
              (std::string(c.name) + ": stale leaf generation rejected").c_str());
        Check(!lease.Accept(&node, 7, 0, node.Line(0), node.w, node.h, node.pitch),
              (std::string(c.name) + ": generation zero rejected").c_str());
        FakeBitmap other;
        other.Reset(dest_w, dest_h);
        Check(!lease.Accept(&other, 7, 7, other.Line(0), other.w, other.h, other.pitch),
              (std::string(c.name) + ": different destination object rejected").c_str());
        Check(!lease.LayoutMatches(dest_w + 1, dest_h),
              (std::string(c.name) + ": resized node rejected").c_str());
        Check(!lease.StorageMatches(other.Line(0), node.w, node.h, node.pitch),
              (std::string(c.name) + ": rebound storage rejected").c_str());
        Check(!lease.StorageMatches(node.Line(0), node.w, node.h, node.pitch + 4),
              (std::string(c.name) + ": changed pitch rejected").c_str());
        Check(!lease.StorageMatches(nullptr, node.w, node.h, node.pitch),
              (std::string(c.name) + ": empty storage rejected").c_str());
        TsukiTitleGpu::ProjectedLeaseCore released = lease;
        released.Identity = nullptr;
        Check(!released.Accept(&node, 7, 7, node.Line(0), node.w, node.h, node.pitch),
              (std::string(c.name) + ": released destination rejected").c_str());
    }

    std::printf("R044_LEASE_%s cases=%d failures=%d\n",
                Failures == 0 ? "PASS" : "FAIL", Cases, Failures);
    return Failures == 0 ? 0 : 1;
}