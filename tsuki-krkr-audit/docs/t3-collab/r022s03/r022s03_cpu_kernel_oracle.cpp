// R022-S03 CPU oracle using the real production C kernel, not a reimplemented
// formula: common/visual/tvpgl.c TVPAlphaBlend_d (dest-alpha-aware), initialized
// by TVPInitTVPGL.  This is the kernel selected by Layer operateRect(omAlpha)
// when the destination face is dfAlpha (LayerIntf.cpp: dfAlpha -> bmAlphaOnAlpha
// -> TVPAlphaBlend_d).  Inputs are the raw BGRA node/background produced by the
// S03 GPU harness.  One row at a time, exactly like LayerBitmapImpl's Blt loop.
// Build (mingw32):
//   gcc -O2 -std=c11 -c common/visual/tvpgl.c -Icommon/visual -Icommon/base \
//       -Icommon -Icommon/tjs2 -o tvpgl.o
//   g++ -O2 -std=c++17 -o r022s03_cpu_kernel_oracle.exe r022s03_cpu_kernel_oracle.cpp \
//       tvpgl.o -Icommon/visual -Icommon/base -Icommon/tjs2 -lm
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <string>
#include <vector>

extern "C" {
#include "tjsTypes.h"
#include "tvpgl.h"
}
// Production CPU compositor functors, compiled from the same headers as the
// engine: LayerBitmapImpl bmAlphaOnAlpha with opa=255 selects dest_alpha_op.
extern "C" {
extern unsigned char TVPOpacityOnOpacityTable[256 * 256];
extern unsigned char TVPNegativeMulTable[256 * 256];
}
#include "blend_variation.h"
#include "blend_functor_c.h"

static bool read_all(const std::string &path, std::vector<uint8_t> &v)
{
    std::ifstream f(path, std::ios::binary);
    if (!f) return false;
    v.assign((std::istreambuf_iterator<char>(f)), std::istreambuf_iterator<char>());
    return true;
}

static bool write_all(const std::string &path, const std::vector<uint8_t> &v)
{
    std::ofstream f(path, std::ios::binary);
    if (!f) return false;
    f.write(reinterpret_cast<const char *>(v.data()), v.size());
    return bool(f);
}

// Minimal BMP32 reader/writer used only for the input files produced by the
// GPU harness; the blend itself is always the real TVPAlphaBlend_d.
struct Image { int w = 0, h = 0; std::vector<uint8_t> bgra; };

static bool load_bmp32(const std::string &path, Image &img)
{
    std::vector<uint8_t> d;
    if (!read_all(path, d) || d.size() < 54 || d[0] != 'B' || d[1] != 'M') return false;
    uint32_t off = *reinterpret_cast<const uint32_t *>(&d[10]);
    int32_t w = *reinterpret_cast<const int32_t *>(&d[18]), h = *reinterpret_cast<const int32_t *>(&d[22]);
    uint16_t bpp = *reinterpret_cast<const uint16_t *>(&d[28]);
    if (bpp != 32 || w <= 0 || h == 0) return false;
    bool td = h < 0; if (td) h = -h;
    size_t stride = (size_t)w * 4;
    if (off + stride * (size_t)h > d.size()) return false;
    img.w = w; img.h = h; img.bgra.resize(stride * (size_t)h);
    for (int y = 0; y < h; ++y)
        std::memcpy(&img.bgra[(size_t)y * stride], &d[off + (size_t)(td ? y : (h - 1 - y)) * stride], stride);
    return true;
}

static void blend_rows(std::vector<uint8_t> &canvas, int W, int H,
                       const std::vector<uint8_t> &node, int NW, int NH,
                       int dx, int dy, int cx, int cy, int cw, int ch)
{
    (void)H;
    dest_alpha_op<alpha_blend_func> op;
    for (int y = 0; y < ch; ++y)
    {
        size_t doff = ((size_t)(dy + y) * W + dx) * 4;
        size_t soff = ((size_t)(cy + y) * NW + cx) * 4;
        for (int x = 0; x < cw; ++x)
        {
            tjs_uint32 d, s;
            std::memcpy(&d, &canvas[doff + (size_t)x * 4], 4);
            std::memcpy(&s, &node[soff + (size_t)x * 4], 4);
            d = op(d, s);
            std::memcpy(&canvas[doff + (size_t)x * 4], &d, 4);
        }
    }
}

int main(int argc, char **argv)
{
    std::string dir = ".";
    for (int i = 1; i < argc; ++i)
        if (!std::strcmp(argv[i], "--dir") && i + 1 < argc) dir = argv[++i];
    if (!dir.empty() && dir.back() != '/' && dir.back() != '\\') dir += "/";

    Image node, bg1, bg2;
    if (!load_bmp32(dir + "node.bmp", node) || !load_bmp32(dir + "bg1.bmp", bg1) ||
        !load_bmp32(dir + "bg2.bmp", bg2)) { std::fprintf(stderr, "bad inputs\n"); return 2; }
    if (node.w != 57 || node.h != 23 || bg1.w != 120 || bg1.h != 80 || bg2.w != 120 || bg2.h != 80)
    { std::fprintf(stderr, "unexpected input sizes\n"); return 2; }

    TVPInitTVPGL();
    std::printf("CPU_KERNEL=dest_alpha_op<alpha_blend_func> tables=%p/%p\n",
                reinterpret_cast<void *>(TVPOpacityOnOpacityTable),
                reinterpret_cast<void *>(TVPNegativeMulTable));

    std::vector<uint8_t> c1 = bg1.bgra;
    blend_rows(c1, 120, 80, node.bgra, 57, 23, 30, 20, 0, 0, 57, 23);
    if (!write_all(dir + "cpu1_kernel.rgba", c1)) return 3;

    std::vector<uint8_t> c2 = bg2.bgra;
    blend_rows(c2, 120, 80, node.bgra, 57, 23, 25, 18, 6, 5, 37, 14);
    if (!write_all(dir + "cpu2_kernel.rgba", c2)) return 3;

    std::printf("CPU_KERNEL ok size=120x80 c1=%zu c2=%zu\n", c1.size(), c2.size());
    return 0;
}