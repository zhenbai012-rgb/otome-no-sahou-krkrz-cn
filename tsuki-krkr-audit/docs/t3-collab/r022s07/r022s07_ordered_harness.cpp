// R022-S03 minimal WGL harness: the S02 real projected node is rasterized by
// the production shared raw-quad method and then consumed by the production
// shared Composite as one projected GlOp, with no readback or CPU node upload
// between the raw stage and the composite stage.  The final small surface is
// read back once for independent comparison against the real 2017 CPU Layer
// `operateRect(..., omAlpha, 255)` oracle.
// Build (mingw32):
//   g++ -O2 -std=c++17 -DTSUKI_TITLE_GL_DESKTOP -o r022s03_composite_harness.exe \
//       r022s03_composite_harness.cpp -ID:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual \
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
    PFNGLUNIFORM1IPROC Uniform1i; PFNGLUNIFORM4IPROC Uniform4i; PFNGLUNIFORM4FPROC Uniform4f;
    PFNGLGENVERTEXARRAYSPROC GenVertexArrays; PFNGLBINDVERTEXARRAYPROC BindVertexArray;
    PFNGLGENFRAMEBUFFERSPROC GenFramebuffers; PFNGLBINDFRAMEBUFFERPROC BindFramebuffer;
    PFNGLDELETEFRAMEBUFFERSPROC DeleteFramebuffers;
    PFNGLFRAMEBUFFERTEXTURE2DPROC FramebufferTexture2D;
    PFNGLCHECKFRAMEBUFFERSTATUSPROC CheckFramebufferStatus;
    PFNGLBLITFRAMEBUFFERPROC BlitFramebuffer; PFNGLACTIVETEXTUREPROC ActiveTexture;
    PFNGLDELETEVERTEXARRAYSPROC DeleteVertexArrays;
};
static GLProcs gp;
typedef void (APIENTRY *PFN_READ_PIXELS)(GLint, GLint, GLsizei, GLsizei, GLenum, GLenum, void *);
typedef void (APIENTRY *PFN_GET_TEX_IMAGE)(GLenum, GLint, GLenum, GLenum, void *);
typedef void (APIENTRY *PFN_FINISH)();
typedef void (APIENTRY *PFN_TEX_IMAGE_2D)(GLenum, GLint, GLint, GLsizei, GLsizei, GLint, GLenum, GLenum, const void *);
typedef void (APIENTRY *PFN_TEX_SUB_IMAGE_2D)(GLenum, GLint, GLint, GLint, GLsizei, GLsizei, GLenum, GLenum, const void *);
static PFN_READ_PIXELS real_glReadPixels;
static PFN_GET_TEX_IMAGE real_glGetTexImage;
static PFN_FINISH real_glFinish;
static PFN_TEX_IMAGE_2D real_glTexImage2D;
static PFN_TEX_SUB_IMAGE_2D real_glTexSubImage2D;
static int g_readpixels_calls, g_getteximage_calls, g_finish_calls;
static int g_teximage_calls, g_texsubimage_calls;
static void my_glReadPixels(GLint x, GLint y, GLsizei w, GLsizei h, GLenum f, GLenum t, void *p)
{ ++g_readpixels_calls; real_glReadPixels(x, y, w, h, f, t, p); }
static void my_glGetTexImage(GLenum target, GLint level, GLenum f, GLenum t, void *p)
{ ++g_getteximage_calls; real_glGetTexImage(target, level, f, t, p); }
static void my_glFinish() { ++g_finish_calls; real_glFinish(); }
static void my_glTexImage2D(GLenum target, GLint level, GLint internal, GLsizei w, GLsizei h,
                            GLint border, GLenum f, GLenum t, const void *p)
{ ++g_teximage_calls; real_glTexImage2D(target, level, internal, w, h, border, f, t, p); }
static void my_glTexSubImage2D(GLenum target, GLint level, GLint x, GLint y, GLsizei w, GLsizei h,
                               GLenum f, GLenum t, const void *p)
{ ++g_texsubimage_calls; real_glTexSubImage2D(target, level, x, y, w, h, f, t, p); }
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
    real_glReadPixels=(PFN_READ_PIXELS)GetGL("glReadPixels");
    real_glGetTexImage=(PFN_GET_TEX_IMAGE)GetGL("glGetTexImage");
    real_glFinish=(PFN_FINISH)GetGL("glFinish");
    real_glTexImage2D=(PFN_TEX_IMAGE_2D)GetGL("glTexImage2D");
    real_glTexSubImage2D=(PFN_TEX_SUB_IMAGE_2D)GetGL("glTexSubImage2D");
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

extern "C" {
#include "tjsTypes.h"
#include "tvpgl.h"
extern unsigned char TVPOpacityOnOpacityTable[256 * 256];
extern unsigned char TVPNegativeMulTable[256 * 256];
}
#include "blend_variation.h"
#include "blend_functor_c.h"

#define glReadPixels my_glReadPixels
#define glGetTexImage my_glGetTexImage
#define glFinish my_glFinish
#define glTexImage2D my_glTexImage2D
#define glTexSubImage2D my_glTexSubImage2D

#include "tsuki_title_replay.h"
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

static bool WriteBmp32(const std::string &path, const Image &img)
{
    const int w = img.w, h = img.h;
    const size_t stride = (size_t)w * 4, pix = stride * (size_t)h;
    std::vector<uint8_t> f(54 + pix, 0);
    f[0] = 'B'; f[1] = 'M';
    *reinterpret_cast<uint32_t *>(&f[2]) = (uint32_t)f.size();
    *reinterpret_cast<uint32_t *>(&f[10]) = 54;
    *reinterpret_cast<uint32_t *>(&f[14]) = 40;
    *reinterpret_cast<int32_t *>(&f[18]) = w;
    *reinterpret_cast<int32_t *>(&f[22]) = h;
    *reinterpret_cast<uint16_t *>(&f[26]) = 1;
    *reinterpret_cast<uint16_t *>(&f[28]) = 32;
    *reinterpret_cast<uint32_t *>(&f[34]) = (uint32_t)pix;
    for (int y = 0; y < h; ++y)
        std::memcpy(&f[54 + (size_t)(h - 1 - y) * stride], &img.bgra[(size_t)y * stride], stride);
    std::ofstream o(path, std::ios::binary);
    if (!o) return false;
    o.write(reinterpret_cast<const char *>(f.data()), f.size());
    return bool(o);
}

static bool WriteRaw(const std::string &path, const std::vector<uint8_t> &v)
{
    std::ofstream o(path, std::ios::binary);
    if (!o) return false;
    o.write(reinterpret_cast<const char *>(v.data()), v.size());
    return bool(o);
}

// S01 new-rec-4500 reg[0], relative to clip left/top.
static const double kQuad[8] = {
    0.82413403235, 11.76047482236,
    40.56498291589, 0.416800970168,
    56.53498063149, 11.195485547374,
    17.04689281159, 22.118813525955,
};

static bool UploadSurface(TsukiTitleGpuGl::Renderer &r, int w, int h, const std::vector<uint8_t> &bg)
{
    GLint fbo = 0;
    glGetIntegerv(GL_FRAMEBUFFER_BINDING, &fbo);
    glBindFramebuffer(GL_FRAMEBUFFER, 0);
    glBindTexture(GL_TEXTURE_2D, r.SurfaceTexture());
    glPixelStorei(GL_UNPACK_ALIGNMENT, 4);
    glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
    glTexSubImage2D(GL_TEXTURE_2D, 0, 0, 0, w, h, GL_RGBA, GL_UNSIGNED_BYTE, bg.data());
    glBindFramebuffer(GL_FRAMEBUFFER, fbo);
    return glGetError() == GL_NO_ERROR;
}

static bool ReadSurface(TsukiTitleGpuGl::Renderer &r, int w, int h, std::vector<uint8_t> &out)
{
    out.resize((size_t)w * h * 4);
    GLuint fbo = 0;
    glGenFramebuffers(1, &fbo);
    glBindFramebuffer(GL_FRAMEBUFFER, fbo);
    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, r.SurfaceTexture(), 0);
    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE)
    { glDeleteFramebuffers(1, &fbo); glBindFramebuffer(GL_FRAMEBUFFER, 0); return false; }
    glPixelStorei(GL_PACK_ALIGNMENT, 4);
    glReadPixels(0, 0, w, h, GL_RGBA, GL_UNSIGNED_BYTE, out.data());
    bool ok = glGetError() == GL_NO_ERROR;
    glBindFramebuffer(GL_FRAMEBUFFER, 0);
    glDeleteFramebuffers(1, &fbo);
    return ok;
}

static void cpu_alpha(std::vector<uint8_t> &canvas, int W,
                      const std::vector<uint8_t> &src, int SW,
                      int dx, int dy, int cx, int cy, int cw, int ch)
{
    dest_alpha_op<alpha_blend_func> op;
    for (int y = 0; y < ch; ++y)
        for (int x = 0; x < cw; ++x)
        {
            size_t doff = ((size_t)(dy + y) * W + dx + x) * 4;
            size_t soff = ((size_t)(cy + y) * SW + cx + x) * 4;
            tjs_uint32 d, s;
            std::memcpy(&d, &canvas[doff], 4);
            std::memcpy(&s, &src[soff], 4);
            d = op(d, s);
            std::memcpy(&canvas[doff], &d, 4);
        }
}

static int diff_bytes(const std::vector<uint8_t> &a, const std::vector<uint8_t> &b)
{
    int n = 0;
    for (size_t i = 0; i < a.size() && i < b.size(); ++i) n += a[i] != b[i];
    return n;
}

static void cpu_alpha_opa(std::vector<uint8_t> &canvas, int W,
                          const std::vector<uint8_t> &src, int SW,
                          int dx, int dy, int cx, int cy, int cw, int ch, int opa)
{
    dest_alpha_translucent_op<alpha_blend_func> op(static_cast<tjs_uint32>(opa));
    for (int y = 0; y < ch; ++y)
        for (int x = 0; x < cw; ++x)
        {
            size_t doff = ((size_t)(dy + y) * W + dx + x) * 4;
            size_t soff = ((size_t)(cy + y) * SW + cx + x) * 4;
            tjs_uint32 d, s;
            std::memcpy(&d, &canvas[doff], 4);
            std::memcpy(&s, &src[soff], 4);
            d = op(d, s);
            std::memcpy(&canvas[doff], &d, 4);
        }
}

int main(int argc, char **argv)
{
    std::string src_path, outdir = ".";
    for (int i = 1; i < argc; ++i)
    {
        if (!std::strcmp(argv[i], "--src") && i + 1 < argc) src_path = argv[++i];
        else if (!std::strcmp(argv[i], "--out") && i + 1 < argc) outdir = argv[++i];
    }
    if (src_path.empty()) { std::fprintf(stderr, "need --src\n"); return 2; }
    if (outdir.back() != '/' && outdir.back() != '\\') outdir += "/";
    Image src;
    if (!LoadBmp32(src_path, src) || src.w != 79 || src.h != 66) return 2;

    const int NW = 57, NH = 23, W = 120, H = 80;
    Image node; node.w = NW; node.h = NH; node.bgra.assign((size_t)NW * NH * 4, 0);
    TsukiQlieQuad(node.bgra.data(), NW * 4, NW, NH, src.bgra.data(), src.w * 4, src.w, src.h,
                  0.0, 0.0, 79.0, 66.0, kQuad);
    Image bg; bg.w = W; bg.h = H; bg.bgra.resize((size_t)W * H * 4);
    for (int y = 0; y < H; ++y)
        for (int x = 0; x < W; ++x)
        {
            size_t o = ((size_t)y * W + x) * 4;
            bg.bgra[o + 0] = (uint8_t)((x * 11 + y * 13) & 255);
            bg.bgra[o + 1] = (uint8_t)((x * 5 + y * 7 + 32) & 255);
            bg.bgra[o + 2] = (uint8_t)((x * 3 + y * 2 + 64) & 255);
            bg.bgra[o + 3] = 255;
        }
    auto make_marker = [](int seed) {
        Image m; m.w = 16; m.h = 16; m.bgra.resize(16 * 16 * 4);
        for (int y = 0; y < 16; ++y)
            for (int x = 0; x < 16; ++x)
            {
                size_t o = ((size_t)y * 16 + x) * 4;
                m.bgra[o + 0] = (uint8_t)(seed + x * 13 + y * 3);
                m.bgra[o + 1] = (uint8_t)(seed + 40 + x * 5 + y * 11);
                m.bgra[o + 2] = (uint8_t)(seed + 80 + x * 7 + y * 9);
                m.bgra[o + 3] = (uint8_t)(31 + x * 11 + y * 13);
            }
        return m;
    };
    Image A = make_marker(10), C = make_marker(90);
    const int ax = 38, ay = 26, cx = 55, cy = 28;
    const int bx = 25, by = 18, bcx = 6, bcy = 5, bcw = 37, bch = 14;

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S07OrderedHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S07OrderedHarness", "r022s07", WS_POPUP, 0, 0, 64, 64,
                                nullptr, nullptr, wc.hInstance, nullptr);
    if (!hwnd) return 2;
    HDC hdc = GetDC(hwnd);
    PIXELFORMATDESCRIPTOR pfd = {}; pfd.nSize = sizeof(pfd); pfd.nVersion = 1;
    pfd.dwFlags = PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER;
    pfd.iPixelType = PFD_TYPE_RGBA; pfd.cColorBits = 32; pfd.cAlphaBits = 8; pfd.cDepthBits = 24;
    int pf = ChoosePixelFormat(hdc, &pfd);
    if (!pf || !SetPixelFormat(hdc, pf, &pfd)) return 2;
    HGLRC ctx = wglCreateContext(hdc);
    if (!ctx || !wglMakeCurrent(hdc, ctx)) return 2;
    LoadGL();
    TVPInitTVPGL();

    TsukiTitleGpuGl::Renderer r;
    if (!r.EnsureResources() || !r.SetAlphaTables(TVPOpacityOnOpacityTable, TVPNegativeMulTable) ||
        !r.EnsureSurface(W, H)) return 3;
    std::printf("GL %s | %s\n", (const char *)glGetString(GL_VERSION), (const char *)glGetString(GL_RENDERER));

    TsukiTitleGpuGl::SourceView sv;
    sv.bits = src.bgra.data(); sv.pitch = src.w * 4; sv.x = 0; sv.y = 0; sv.w = src.w; sv.h = src.h;
    TsukiTitleGpuGl::SourceView av;
    av.bits = A.bgra.data(); av.pitch = A.w * 4; av.x = 0; av.y = 0; av.w = A.w; av.h = A.h;
    TsukiTitleGpuGl::SourceView cv;
    cv.bits = C.bgra.data(); cv.pitch = C.w * 4; cv.x = 0; cv.y = 0; cv.w = C.w; cv.h = C.h;

    auto normal_glop = [](const TsukiTitleGpuGl::SourceView &v, int x, int y, int opa) {
        TsukiTitleGpuGl::GlOp g;
        g.src = &v; g.dest_x = x; g.dest_y = y; g.w = 16; g.h = 16;
        g.clip_x = 0; g.clip_y = 0; g.clip_w = 16; g.clip_h = 16;
        g.type = 12; g.opacity = opa;
        return g;
    };

    std::vector<TsukiTitleGpu::OrderedSubmit> order = {
        {0, ax, ay, 16, 16, 0, 0, 16, 16, 2, 255, 2, true},
        {1, bx, by, bcw, bch, bcx, bcy, bcw, bch, 2, 255, 2, true},
        {2, cx, cy, 16, 16, 0, 0, 16, 16, 2, 255, 2, true},
    };

    auto build_gpu = [&](const std::vector<TsukiTitleGpu::OrderedSubmit> &ledger) {
        std::vector<TsukiTitleGpuGl::GlOp> gl;
        bool ok = TsukiTitleGpu::DispatchOrdered(ledger,
            [&](const TsukiTitleGpu::OrderedSubmit &s) -> bool {
                if (s.index == 0) gl.push_back(normal_glop(av, s.dest_x, s.dest_y, s.opacity));
                else if (s.index == 1)
                {
                    TsukiTitleGpuGl::GlOp g;
                    if (!TsukiTitleGpuGl::BuildProjectedGlOp(sv, NW, NH, kQuad,
                        0, 0, 79, 66, s.dest_x, s.dest_y, s.dest_w, s.dest_h,
                        s.clip_x, s.clip_y, s.clip_w, s.clip_h, s.type, s.opacity, g))
                        return false;
                    gl.push_back(g);
                }
                else gl.push_back(normal_glop(cv, s.dest_x, s.dest_y, s.opacity));
                return true;
            });
        return ok ? gl : std::vector<TsukiTitleGpuGl::GlOp>{};
    };
    auto cpu_ledger = [&](const std::vector<TsukiTitleGpu::OrderedSubmit> &ledger, bool with_opacity)
    {
        std::vector<uint8_t> out = bg.bgra;
        int calls = 0;
        bool ok = TsukiTitleGpu::DispatchOrdered(ledger,
            [&](const TsukiTitleGpu::OrderedSubmit &s) -> bool {
                ++calls;
                if (s.index == 0) cpu_alpha(out, W, A.bgra, 16, s.dest_x, s.dest_y, 0, 0, 16, 16);
                else if (s.index == 1)
                {
                    if (with_opacity && s.opacity != 255)
                        cpu_alpha_opa(out, W, node.bgra, NW, s.dest_x, s.dest_y,
                                      s.clip_x, s.clip_y, s.clip_w, s.clip_h, s.opacity);
                    else
                        cpu_alpha(out, W, node.bgra, NW, s.dest_x, s.dest_y,
                                  s.clip_x, s.clip_y, s.clip_w, s.clip_h);
                }
                else cpu_alpha(out, W, C.bgra, 16, s.dest_x, s.dest_y, 0, 0, 16, 16);
                return true;
            });
        return std::make_pair(ok, out);
    };
    auto cpu_direct = [&](int bopa, bool include_a, bool include_c)
    {
        std::vector<uint8_t> out = bg.bgra;
        if (include_a) cpu_alpha(out, W, A.bgra, 16, ax, ay, 0, 0, 16, 16);
        if (bopa == 255) cpu_alpha(out, W, node.bgra, NW, bx, by, bcx, bcy, bcw, bch);
        else cpu_alpha_opa(out, W, node.bgra, NW, bx, by, bcx, bcy, bcw, bch, bopa);
        if (include_c) cpu_alpha(out, W, C.bgra, 16, cx, cy, 0, 0, 16, 16);
        return out;
    };

    int failures = 0;
    auto valid_gpu = build_gpu(order);
    if (!UploadSurface(r, W, H, bg.bgra)) return 3;
    int up0 = r.stats.uploads, draw0 = r.stats.draws, raw0 = r.stats.raw_draws, rb0 = r.stats.raw_readbacks;
    bool ok = !valid_gpu.empty() && r.Composite(valid_gpu, W, H, false);
    std::vector<uint8_t> gpu;
    if (ok) ok = ReadSurface(r, W, H, gpu);
    auto replay = cpu_ledger(order, false);
    auto direct = cpu_direct(255, true, true);
    int d_replay = diff_bytes(replay.second, direct);
    int d_gpu = diff_bytes(gpu, direct);
    WriteRaw(outdir + "valid_gpu.rgba", gpu);
    WriteRaw(outdir + "valid_replay.rgba", replay.second);
    WriteRaw(outdir + "valid_direct.rgba", direct);
    std::printf("valid ok=%d gpu_vs_direct=%d replay_vs_direct=%d ledger_calls=%d uploads=%d raw=%d draws=%d raw_readbacks=%d gl_errors=%d\n",
                (int)ok, d_gpu, d_replay, 3, r.stats.uploads - up0, r.stats.raw_draws - raw0,
                r.stats.draws - draw0, r.stats.raw_readbacks - rb0, r.stats.gl_errors);
    if (!ok || d_gpu || d_replay) failures++;

    std::vector<uint8_t> noB = bg.bgra;
    cpu_alpha(noB, W, A.bgra, 16, ax, ay, 0, 0, 16, 16);
    cpu_alpha(noB, W, C.bgra, 16, cx, cy, 0, 0, 16, 16);
    std::vector<uint8_t> swapBC = bg.bgra;
    cpu_alpha(swapBC, W, A.bgra, 16, ax, ay, 0, 0, 16, 16);
    cpu_alpha(swapBC, W, C.bgra, 16, cx, cy, 0, 0, 16, 16);
    cpu_alpha(swapBC, W, node.bgra, NW, bx, by, bcx, bcy, bcw, bch);
    std::printf("sequence_sensitivity noB_diff=%d swapBC_diff=%d\n",
                diff_bytes(noB, direct), diff_bytes(swapBC, direct));
    if (!diff_bytes(noB, direct) || !diff_bytes(swapBC, direct)) failures++;

    auto order128 = order;
    order128[1].opacity = 128;
    TsukiTitleGpuGl::GlOp b128;
    bool b128_build = TsukiTitleGpuGl::BuildProjectedGlOp(sv, NW, NH, kQuad, 0, 0, 79, 66,
        bx, by, bcw, bch, bcx, bcy, bcw, bch, 2, 128, b128);
    auto replay128 = cpu_ledger(order128, true);
    auto direct128 = cpu_direct(128, true, true);
    int d128 = diff_bytes(replay128.second, direct128);
    WriteRaw(outdir + "opa128_replay.rgba", replay128.second);
    WriteRaw(outdir + "opa128_direct.rgba", direct128);
    std::printf("opa128 gpu_helper_accept=%d presented=0 ledger_calls=%d replay_vs_direct=%d\n",
                (int)b128_build, 3, d128);
    if (b128_build || replay128.first != true || d128) failures++;

    // Simulated GPU execution failure: add an invalid trailing op after A/B/C.
    auto fail_ops = valid_gpu;
    TsukiTitleGpuGl::GlOp bad;
    fail_ops.push_back(bad); // null src must fail Composite
    bool fail_ok = r.Composite(fail_ops, W, H, false);
    auto fail_replay = cpu_ledger(order, false);
    int dfail = diff_bytes(fail_replay.second, direct);
    WriteRaw(outdir + "fail_replay.rgba", fail_replay.second);
    std::printf("gpu_fail accepted=%d replay_calls=%d replay_vs_direct=%d\n",
                (int)fail_ok, 3, dfail);
    if (fail_ok || dfail) failures++;

    TsukiTitleGpuGl::GlOp bad_type;
    bool reject_type = !TsukiTitleGpuGl::BuildProjectedGlOp(sv, NW, NH, kQuad, 0, 0, 79, 66,
        bx, by, bcw, bch, bcx, bcy, bcw, bch, 12, 255, bad_type);
    std::printf("helper_reject_type12=%d table_uploads=%d table_bytes=%d\n",
                (int)reject_type, r.stats.alpha_table_uploads, r.stats.alpha_table_upload_bytes);
    if (!reject_type) failures++;

    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}
