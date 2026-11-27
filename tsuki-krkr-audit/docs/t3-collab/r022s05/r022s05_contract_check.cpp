// R022-S05 shared descriptor/validation check (not native execution).
// Uses the production BuildProjectedLeaf helper with the real S02 node3 values.
#include <cmath>
#include <cstdio>
#include <cstring>
#include "tsuki_title_gpu.h"

int main()
{
    using namespace TsukiTitleGpu;
    auto dest = reinterpret_cast<tTVPBaseBitmap *>(static_cast<uintptr_t>(1));
    auto src = reinterpret_cast<const tTVPBaseBitmap *>(static_cast<uintptr_t>(2));
    const double rel[8] = {
        0.82413403235, 11.76047482236, 40.56498291589, 0.416800970168,
        56.53498063149, 11.195485547374, 17.04689281159, 22.118813525955};
    const int left = 1169, top = 684;
    double quad[8];
    for (int i = 0; i < 8; ++i) quad[i] = rel[i] + (i & 1 ? top : left);
    ProjectedLeaf leaf;
    bool ok = BuildProjectedLeaf(dest, src, 0, 0, 79, 66, quad,
                                 left, top, 1226, 707, 255, 0, leaf);
    double max_local = 0.0;
    for (int i = 0; i < 8; ++i) max_local = std::fmax(max_local, std::fabs(leaf.local_quad[i] - rel[i]));
    std::printf("build=%d src=%p dest=%p rect=%d,%d,%d,%d clip=%d,%d,%d,%d opacity=%d blend=%d generation=%llu max_local=%.17g\n",
                (int)ok, (void *)leaf.src, (void *)leaf.dest, leaf.sx, leaf.sy, leaf.sw, leaf.sh,
                leaf.left, leaf.top, leaf.right, leaf.bottom, leaf.opacity, leaf.blend,
                (unsigned long long)leaf.generation, max_local);
    std::printf("absolute=%s\n", [&] { static char b[512]; std::snprintf(b, sizeof(b),
        "%.17g,%.17g,%.17g,%.17g,%.17g,%.17g,%.17g,%.17g", leaf.quad[0], leaf.quad[1], leaf.quad[2], leaf.quad[3],
        leaf.quad[4], leaf.quad[5], leaf.quad[6], leaf.quad[7]); return b; }());
    std::printf("local=%s\n", [&] { static char b[512]; std::snprintf(b, sizeof(b),
        "%.17g,%.17g,%.17g,%.17g,%.17g,%.17g,%.17g,%.17g", leaf.local_quad[0], leaf.local_quad[1], leaf.local_quad[2], leaf.local_quad[3],
        leaf.local_quad[4], leaf.local_quad[5], leaf.local_quad[6], leaf.local_quad[7]); return b; }());

    double before[8]; std::memcpy(before, leaf.quad, sizeof(before));
    quad[0] = 9999.0; // must not alias the input array
    bool copied = leaf.quad[0] == before[0];

    double nanq[8]; std::memcpy(nanq, quad, sizeof(nanq)); nanq[3] = std::nan("");
    ProjectedLeaf bad;
    bool reject_nan = !BuildProjectedLeaf(dest, src, 0, 0, 79, 66, nanq, left, top, 1226, 707, 255, 0, bad);
    bool reject_rect = !BuildProjectedLeaf(dest, src, 0, 0, 0, 66, quad, left, top, 1226, 707, 255, 0, bad);
    bool reject_clip = !BuildProjectedLeaf(dest, src, 0, 0, 79, 66, quad, 10, 10, 10, 20, 255, 0, bad);
    bool reject_opacity = !BuildProjectedLeaf(dest, src, 0, 0, 79, 66, quad, left, top, 1226, 707, 256, 0, bad);
    bool reject_blend = !BuildProjectedLeaf(dest, src, 0, 0, 79, 66, quad, left, top, 1226, 707, 255, 12, bad);
    std::printf("copied=%d reject_nan=%d reject_rect=%d reject_clip=%d reject_opacity=%d reject_blend=%d\n",
                (int)copied, (int)reject_nan, (int)reject_rect, (int)reject_clip, (int)reject_opacity, (int)reject_blend);
    bool pass = ok && copied && max_local < 1e-12 && reject_nan && reject_rect && reject_clip &&
                reject_opacity && reject_blend && leaf.generation == 0;
    std::printf("PASS=%d\n", (int)pass);
    return pass ? 0 : 1;
}