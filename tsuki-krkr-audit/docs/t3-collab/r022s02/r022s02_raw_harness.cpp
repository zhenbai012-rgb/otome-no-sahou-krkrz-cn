// R022-S02 minimal WGL harness: executes the production shared raw projected
// quad raster (tsuki_title_gpu_gl.h) and compares its independent RGBA readback
// with the original CPU TsukiQlieQuad on the same source/rect/four corners.
// Build (mingw32):
//   g++ -O2 -std=c++17 -DTSUKI_TITLE_GL_DESKTOP -o r022s02_raw_harness.exe \
//       r022s02_raw_harness.cpp -ID:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual \
//       -lopengl32 -lgdi32 -luser32
#include <windows.h>
#include <GL/gl.h>
#include <GL/glext.h>

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <string>
#include <vector>

#include "tsuki_qlie_quad.h"

struct GLProcs
{
    PFNGLCREATESHADERPROC CreateShader; PFNGLSHADERSOURCEPROC ShaderSource;
    PFNGLCOMPILESHADERPROC CompileShader; PFNGLGETSHADERIVPROC GetShaderiv;
    PFNGLGETSHADERINFOLOGPROC GetShaderInfoLog; PFNGLCREATEPROGRAMPROC CreateProgram;
    PFNGLATTACHSHADERPROC AttachShader; PFNGLLINKPROGRAMPROC LinkProgram;
    PFNGLDELETESHADERPROC DeleteShader; PFNGLDELETEPROGRAMPROC DeleteProgram;
    PFNGLGETPROGRAMIVPROC GetProgramiv; PFNGLGETPROGRAMINFOLOGPROC GetProgramInfoLog;
    PFNGLUSEPROGRAMPROC UseProgram; PFNGLGETUNIFORMLOCATIONPROC GetUniformLocation;
    PFNGLUNIFORM1IPROC Uniform1i; PFNGLUNIFORM2IPROC Uniform2i;
    PFNGLUNIFORM2FPROC Uniform2f; PFNGLUNIFORM4IPROC Uniform4i; PFNGLUNIFORM4FPROC Uniform4f;
    PFNGLGENVERTEXARRAYSPROC GenVertexArrays; PFNGLBINDVERTEXARRAYPROC BindVertexArray;
    PFNGLGENFRAMEBUFFERSPROC GenFramebuffers; PFNGLBINDFRAMEBUFFERPROC BindFramebuffer;
    PFNGLDELETEFRAMEBUFFERSPROC DeleteFramebuffers;
    PFNGLFRAMEBUFFERTEXTURE2DPROC FramebufferTexture2D;
    PFNGLCHECKFRAMEBUFFERSTATUSPROC CheckFramebufferStatus;
    PFNGLBLITFRAMEBUFFERPROC BlitFramebuffer; PFNGLACTIVETEXTUREPROC ActiveTexture;
    PFNGLDELETEVERTEXARRAYSPROC DeleteVertexArrays;
};
static GLProcs gp;
static void *GetGL(const char *n)
{
    void *p = reinterpret_cast<void *>(wglGetProcAddress(n));
    if (!p) p = reinterpret_cast<void *>(GetProcAddress(GetModuleHandleA("opengl32.dll"), n));
    if (!p) { std::fprintf(stderr, "missing %s\n", n); std::exit(2); }
    return p;
}
static void LoadGL()
{
    gp.CreateShader=(PFNGLCREATESHADERPROC)GetGL("glCreateShader");
    gp.ShaderSource=(PFNGLSHADERSOURCEPROC)GetGL("glShaderSource");
    gp.CompileShader=(PFNGLCOMPILESHADERPROC)GetGL("glCompileShader");
    gp.GetShaderiv=(PFNGLGETSHADERIVPROC)GetGL("glGetShaderiv");
    gp.GetShaderInfoLog=(PFNGLGETSHADERINFOLOGPROC)GetGL("glGetShaderInfoLog");
    gp.CreateProgram=(PFNGLCREATEPROGRAMPROC)GetGL("glCreateProgram");
    gp.AttachShader=(PFNGLATTACHSHADERPROC)GetGL("glAttachShader");
    gp.LinkProgram=(PFNGLLINKPROGRAMPROC)GetGL("glLinkProgram");
    gp.DeleteShader=(PFNGLDELETESHADERPROC)GetGL("glDeleteShader");
    gp.DeleteProgram=(PFNGLDELETEPROGRAMPROC)GetGL("glDeleteProgram");
    gp.GetProgramiv=(PFNGLGETPROGRAMIVPROC)GetGL("glGetProgramiv");
    gp.GetProgramInfoLog=(PFNGLGETPROGRAMINFOLOGPROC)GetGL("glGetProgramInfoLog");
    gp.UseProgram=(PFNGLUSEPROGRAMPROC)GetGL("glUseProgram");
    gp.GetUniformLocation=(PFNGLGETUNIFORMLOCATIONPROC)GetGL("glGetUniformLocation");
    gp.Uniform1i=(PFNGLUNIFORM1IPROC)GetGL("glUniform1i");
    gp.Uniform2i=(PFNGLUNIFORM2IPROC)GetGL("glUniform2i");
    gp.Uniform2f=(PFNGLUNIFORM2FPROC)GetGL("glUniform2f");
    gp.Uniform4i=(PFNGLUNIFORM4IPROC)GetGL("glUniform4i");
    gp.Uniform4f=(PFNGLUNIFORM4FPROC)GetGL("glUniform4f");
    gp.GenVertexArrays=(PFNGLGENVERTEXARRAYSPROC)GetGL("glGenVertexArrays");
    gp.BindVertexArray=(PFNGLBINDVERTEXARRAYPROC)GetGL("glBindVertexArray");
    gp.GenFramebuffers=(PFNGLGENFRAMEBUFFERSPROC)GetGL("glGenFramebuffers");
    gp.BindFramebuffer=(PFNGLBINDFRAMEBUFFERPROC)GetGL("glBindFramebuffer");
    gp.DeleteFramebuffers=(PFNGLDELETEFRAMEBUFFERSPROC)GetGL("glDeleteFramebuffers");
    gp.FramebufferTexture2D=(PFNGLFRAMEBUFFERTEXTURE2DPROC)GetGL("glFramebufferTexture2D");
    gp.CheckFramebufferStatus=(PFNGLCHECKFRAMEBUFFERSTATUSPROC)GetGL("glCheckFramebufferStatus");
    gp.BlitFramebuffer=(PFNGLBLITFRAMEBUFFERPROC)GetGL("glBlitFramebuffer");
    gp.ActiveTexture=(PFNGLACTIVETEXTUREPROC)GetGL("glActiveTexture");
    gp.DeleteVertexArrays=(PFNGLDELETEVERTEXARRAYSPROC)GetGL("glDeleteVertexArrays");
}
#define glCreateShader gp.CreateShader
#define glShaderSource gp.ShaderSource
#define glCompileShader gp.CompileShader
#define glGetShaderiv gp.GetShaderiv
#define glGetShaderInfoLog gp.GetShaderInfoLog
#define glCreateProgram gp.CreateProgram
#define glAttachShader gp.AttachShader
#define glLinkProgram gp.LinkProgram
#define glDeleteShader gp.DeleteShader
#define glDeleteProgram gp.DeleteProgram
#define glGetProgramiv gp.GetProgramiv
#define glGetProgramInfoLog gp.GetProgramInfoLog
#define glUseProgram gp.UseProgram
#define glGetUniformLocation gp.GetUniformLocation
#define glUniform1i gp.Uniform1i
#define glUniform2i gp.Uniform2i
#define glUniform2f gp.Uniform2f
#define glUniform4i gp.Uniform4i
#define glUniform4f gp.Uniform4f
#define glGenVertexArrays gp.GenVertexArrays
#define glBindVertexArray gp.BindVertexArray
#define glGenFramebuffers gp.GenFramebuffers
#define glBindFramebuffer gp.BindFramebuffer
#define glDeleteFramebuffers gp.DeleteFramebuffers
#define glFramebufferTexture2D gp.FramebufferTexture2D
#define glCheckFramebufferStatus gp.CheckFramebufferStatus
#define glBlitFramebuffer gp.BlitFramebuffer
#define glActiveTexture gp.ActiveTexture
#define glDeleteVertexArrays gp.DeleteVertexArrays

#include "tsuki_title_gpu.h"
#include "tsuki_title_gpu_gl.h"

struct Image { int w = 0, h = 0; std::vector<uint8_t> bgra; };
static bool LoadBmp32(const std::string &path, Image &img)
{
    std::ifstream f(path, std::ios::binary);
    if (!f) return false;
    std::vector<uint8_t> d((std::istreambuf_iterator<char>(f)), std::istreambuf_iterator<char>());
    if (d.size() < 54 || d[0] != 'B' || d[1] != 'M') return false;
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

static bool WriteAll(const std::string &path, const void *data, size_t bytes)
{
    std::ofstream f(path, std::ios::binary);
    if (!f) return false;
    f.write(reinterpret_cast<const char *>(data), bytes);
    return bool(f);
}

// S01 new-rec-4500 first registration, absolute screen quad minus clip left/top.
static const double kQuad[8] = {
    0.82413403235, 11.76047482236,
    40.56498291589, 0.416800970168,
    56.53498063149, 11.195485547374,
    17.04689281159, 22.118813525955,
};

int main(int argc, char **argv)
{
    std::string src_path;
    std::string outdir = ".";
    for (int i = 1; i < argc; ++i)
    {
        if (!std::strcmp(argv[i], "--src") && i + 1 < argc) src_path = argv[++i];
        else if (!std::strcmp(argv[i], "--out") && i + 1 < argc) outdir = argv[++i];
    }
    if (src_path.empty()) { std::fprintf(stderr, "need --src\n"); return 2; }
    if (outdir.back() != '/' && outdir.back() != '\\') outdir += "/";
    Image src;
    if (!LoadBmp32(src_path, src)) { std::fprintf(stderr, "bad source bmp\n"); return 2; }
    if (src.w != 79 || src.h != 66) { std::fprintf(stderr, "unexpected source %dx%d\n", src.w, src.h); return 2; }

    const double acx = kQuad[0] + kQuad[4], acy = kQuad[1] + kQuad[5];
    const double bdx = kQuad[2] + kQuad[6], bdy = kQuad[3] + kQuad[7];
    std::printf("QUAD A+C-B-D residual %.12f %.12f (non-affine if nonzero)\n", acx - bdx, acy - bdy);

    const int W = 57, H = 23;
    std::vector<uint8_t> cpu((size_t)W * H * 4, 0);
    TsukiQlieQuad(cpu.data(), W * 4, W, H, src.bgra.data(), src.w * 4, src.w, src.h,
                  0.0, 0.0, 79.0, 66.0, kQuad);
    if (!WriteAll(outdir + "r022s02_cpu.rgba", cpu.data(), cpu.size())) return 3;

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S02RawHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S02RawHarness", "r022s02", WS_POPUP, 0, 0, 64, 64,
                                nullptr, nullptr, wc.hInstance, nullptr);
    if (!hwnd) { std::fprintf(stderr, "window failed\n"); return 2; }
    HDC hdc = GetDC(hwnd);
    PIXELFORMATDESCRIPTOR pfd = {}; pfd.nSize = sizeof(pfd); pfd.nVersion = 1;
    pfd.dwFlags = PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER;
    pfd.iPixelType = PFD_TYPE_RGBA; pfd.cColorBits = 32; pfd.cAlphaBits = 8; pfd.cDepthBits = 24;
    int pf = ChoosePixelFormat(hdc, &pfd);
    if (!pf || !SetPixelFormat(hdc, pf, &pfd)) { std::fprintf(stderr, "pf failed\n"); return 2; }
    HGLRC ctx = wglCreateContext(hdc);
    if (!ctx || !wglMakeCurrent(hdc, ctx)) { std::fprintf(stderr, "wgl failed\n"); return 2; }
    LoadGL();

    TsukiTitleGpuGl::Renderer r;
    if (!r.EnsureResources()) { std::fprintf(stderr, "shader build failed: %s\n", r.last_error.c_str()); return 3; }
    const int programs_before = r.stats.programs_built;
    std::printf("GL %s | %s | programs_before=%d\n", (const char *)glGetString(GL_VERSION),
                (const char *)glGetString(GL_RENDERER), programs_before);

    TsukiTitleGpuGl::SourceView sv;
    sv.bits = src.bgra.data(); sv.pitch = src.w * 4; sv.x = 0; sv.y = 0; sv.w = src.w; sv.h = src.h;
    bool ok = r.RasterRawQuad(sv, W, H, kQuad, 0.0, 0.0, 79.0, 66.0);
    std::vector<uint8_t> gpu((size_t)W * H * 4, 0);
    if (ok) ok = r.ReadRawQuad(gpu.data(), W * 4, W, H);
    if (!WriteAll(outdir + "r022s02_gpu.rgba", gpu.data(), gpu.size())) return 3;

    int diff = 0, maxd = 0, first = -1;
    int minx = W, miny = H, maxx = -1, maxy = -1;
    int alpha_cpu[256] = {0}, alpha_gpu[256] = {0};
    for (int i = 0; i < W * H; ++i)
    {
        alpha_cpu[cpu[(size_t)i * 4 + 3]]++;
        alpha_gpu[gpu[(size_t)i * 4 + 3]]++;
        bool any = false;
        for (int c = 0; c < 4; ++c)
        {
            int a = cpu[(size_t)i * 4 + c], b = gpu[(size_t)i * 4 + c];
            int d = std::abs(a - b);
            if (d) { any = true; if (d > maxd) maxd = d; }
        }
        if (any)
        {
            if (first < 0) first = i;
            int x = i % W, y = i / W;
            minx = std::min(minx, x); miny = std::min(miny, y);
            maxx = std::max(maxx, x); maxy = std::max(maxy, y);
            diff++;
        }
    }
    if (r.stats.raw_draws != 2) ok = false;
    std::printf("PROGRAMS after=%d RAW_DRAWS=%d RAW_READBACKS=%d UPLOADS=%d UPLOAD_BYTES=%d\n",
                r.stats.programs_built, r.stats.raw_draws, r.stats.raw_readbacks,
                r.stats.uploads, r.stats.upload_bytes);
    std::printf("GLSL %s\n", (const char *)glGetString(GL_SHADING_LANGUAGE_VERSION));
    std::printf("RASTER ok=%d size=%dx%d draws=%d readbacks=%d gl_errors=%d diff=%d max=%d bbox=%d,%d-%d,%d\n",
                (int)ok, W, H, r.stats.raw_draws, r.stats.raw_readbacks, r.stats.gl_errors,
                diff, maxd, minx, miny, maxx, maxy);
    if (first >= 0)
    {
        int x = first % W, y = first / W;
        std::printf("FIRST x=%d y=%d cpu=%d,%d,%d,%d gpu=%d,%d,%d,%d\n", x, y,
                    cpu[(size_t)first * 4 + 0], cpu[(size_t)first * 4 + 1],
                    cpu[(size_t)first * 4 + 2], cpu[(size_t)first * 4 + 3],
                    gpu[(size_t)first * 4 + 0], gpu[(size_t)first * 4 + 1],
                    gpu[(size_t)first * 4 + 2], gpu[(size_t)first * 4 + 3]);
    }
    int an = 0, gn = 0;
    for (int i = 0; i < 256; ++i) { if (alpha_cpu[i]) an++; if (alpha_gpu[i]) gn++; }
    std::printf("ALPHA distinct cpu=%d gpu=%d\n", an, gn);

    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return (ok && diff == 0) ? 0 : 4;
}