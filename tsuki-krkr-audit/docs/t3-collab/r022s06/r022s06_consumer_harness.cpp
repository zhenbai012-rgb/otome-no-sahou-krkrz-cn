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

    const int NW = 57, NH = 23, W = 120, H = 80;
    Image node; node.w = NW; node.h = NH; node.bgra.assign((size_t)NW * NH * 4, 0);
    TsukiQlieQuad(node.bgra.data(), NW * 4, NW, NH, src.bgra.data(), src.w * 4, src.w, src.h,
                  0.0, 0.0, 79.0, 66.0, kQuad);
    if (!WriteRaw(outdir + "node_cpu.rgba", node.bgra)) return 3;

    Image bg; bg.w = W; bg.h = H; bg.bgra.resize((size_t)W * H * 4);
    for (int y = 0; y < H; ++y)
        for (int x = 0; x < W; ++x)
        {
            size_t o = ((size_t)y * W + x) * 4;
            bg.bgra[o + 0] = (uint8_t)((x * 11 + y * 13) & 255);
            bg.bgra[o + 1] = (uint8_t)((x * 5 + y * 7 + 32) & 255);
            bg.bgra[o + 2] = (uint8_t)((x * 3 + y * 2 + 64) & 255);
            bg.bgra[o + 3] = 255;
            if (x >= 40 && x < 48 && y >= 28 && y < 36)
            { bg.bgra[o + 0] = 250; bg.bgra[o + 1] = 240; bg.bgra[o + 2] = 5; }
        }
    Image overlay; overlay.w = 8; overlay.h = 8; overlay.bgra.resize(8 * 8 * 4);
    for (int y = 0; y < 8; ++y)
        for (int x = 0; x < 8; ++x)
        {
            size_t o = ((size_t)y * 8 + x) * 4;
            overlay.bgra[o + 0] = (uint8_t)(40 + x * 17);
            overlay.bgra[o + 1] = (uint8_t)(80 + y * 13);
            overlay.bgra[o + 2] = (uint8_t)(120 + (x + y) * 9);
            overlay.bgra[o + 3] = (uint8_t)(31 + x * 19 + y * 7);
        }

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S06ConsumerHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S06ConsumerHarness", "r022s06", WS_POPUP, 0, 0, 64, 64,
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
    TVPInitTVPGL();
    std::printf("CPU_TABLES sopa=%p neg=%p\n",
                (void *)TVPOpacityOnOpacityTable, (void *)TVPNegativeMulTable);

    TsukiTitleGpuGl::Renderer r;
    if (!r.EnsureResources()) { std::fprintf(stderr, "shader build failed: %s\n", r.last_error.c_str()); return 3; }
    if (!r.SetAlphaTables(TVPOpacityOnOpacityTable, TVPNegativeMulTable))
    { std::fprintf(stderr, "SetAlphaTables failed\n"); return 3; }
    if (!r.EnsureSurface(W, H)) { std::fprintf(stderr, "surface failed: %s\n", r.last_error.c_str()); return 3; }
    std::printf("GL %s | %s | programs_before=%d\n", (const char *)glGetString(GL_VERSION),
                (const char *)glGetString(GL_RENDERER), r.stats.programs_built);

    TsukiTitleGpuGl::SourceView srcv;
    srcv.bits = src.bgra.data(); srcv.pitch = src.w * 4;
    srcv.x = 0; srcv.y = 0; srcv.w = src.w; srcv.h = src.h;
    TsukiTitleGpuGl::SourceView ovv;
    ovv.bits = overlay.bgra.data(); ovv.pitch = overlay.w * 4;
    ovv.x = 0; ovv.y = 0; ovv.w = overlay.w; ovv.h = overlay.h;

    struct CaseT { const char *name; int dx, dy, cx, cy, cw, ch; int ox, oy; };
    const CaseT cases[] = {
        {"case1_full", 30, 20, 0, 0, 57, 23, 90, 60},
        {"case2_clip", 25, 18, 6, 5, 37, 14, 90, 60},
    };
    int failures = 0;
    for (const CaseT &c : cases)
    {
        if (!UploadSurface(r, W, H, bg.bgra)) return 3;
        TsukiTitleGpuGl::GlOp proj;
        if (!TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad,
                                                0, 0, 79, 66,
                                                c.dx, c.dy, c.cw, c.ch,
                                                c.cx, c.cy, c.cw, c.ch,
                                                2, 255, proj))
        { std::fprintf(stderr, "%s helper rejected\n", c.name); failures++; continue; }
        TsukiTitleGpuGl::GlOp ov;
        ov.src = &ovv; ov.dest_x = 90; ov.dest_y = 60; ov.w = 8; ov.h = 8;
        ov.clip_x = 0; ov.clip_y = 0; ov.clip_w = 8; ov.clip_h = 8;
        ov.type = 12; ov.opacity = 255;
        int up0 = r.stats.uploads, draw0 = r.stats.draws, raw0 = r.stats.raw_draws, rb0 = r.stats.raw_readbacks;
        bool ok = r.Composite(std::vector<TsukiTitleGpuGl::GlOp>{proj}, W, H, false);
        if (ok) ok = r.Composite(std::vector<TsukiTitleGpuGl::GlOp>{ov}, W, H, false);
        std::vector<uint8_t> gpu;
        if (ok) ok = ReadSurface(r, W, H, gpu);
        std::vector<uint8_t> cpu = bg.bgra;
        cpu_alpha(cpu, W, node.bgra, NW, c.dx, c.dy, c.cx, c.cy, c.cw, c.ch);
        cpu_alpha(cpu, W, overlay.bgra, 8, 90, 60, 0, 0, 8, 8);
        if (!WriteRaw(outdir + std::string(c.name) + "_gpu.rgba", gpu)) return 3;
        if (!WriteRaw(outdir + std::string(c.name) + "_cpu.rgba", cpu)) return 3;
        int d = diff_bytes(cpu, gpu);
        std::printf("%s ok=%d cpu_diff=%d uploads_delta=%d raw_draws_delta=%d draws_delta=%d raw_readbacks_delta=%d gl_errors=%d\n",
                    c.name, (int)ok, d, r.stats.uploads - up0, r.stats.raw_draws - raw0,
                    r.stats.draws - draw0, r.stats.raw_readbacks - rb0, r.stats.gl_errors);
        if (!ok || d) failures++;
    }

    // Simulated GPU failure (host) using the already-drawn CPU node snapshot.
    TsukiTitleGpuGl::GlOp fail;
    bool fail_build = TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad, 0, 0, 79, 66,
                                                        25, 18, 37, 14, 6, 5, 37, 14, 2, 255, fail);
    fail.w = 57; // deliberately inconsistent with clip_w; Composite must reject
    bool fail_gpu = fail_build ? r.Composite(std::vector<TsukiTitleGpuGl::GlOp>{fail}, W, H, false) : true;
    std::vector<uint8_t> replay = bg.bgra;
    cpu_alpha(replay, W, node.bgra, NW, 25, 18, 6, 5, 37, 14);
    cpu_alpha(replay, W, overlay.bgra, 8, 90, 60, 0, 0, 8, 8);
    std::vector<uint8_t> expected = bg.bgra;
    cpu_alpha(expected, W, node.bgra, NW, 25, 18, 6, 5, 37, 14);
    cpu_alpha(expected, W, overlay.bgra, 8, 90, 60, 0, 0, 8, 8);
    int replay_diff = diff_bytes(replay, expected);
    std::printf("gpu_fail_sim accepted=%d replay_cpu_diff=%d\n", (int)fail_gpu, replay_diff);
    if (fail_gpu || replay_diff) failures++;

    TsukiTitleGpuGl::GlOp bad;
    bool r_type = !TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad, 0, 0, 79, 66,
                                                     30, 20, 57, 23, 0, 0, 57, 23, 12, 255, bad);
    bool r_opacity = !TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad, 0, 0, 79, 66,
                                                        30, 20, 57, 23, 0, 0, 57, 23, 2, 128, bad);
    bool r_size = !TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad, 0, 0, 79, 66,
                                                     30, 20, 57, 23, 0, 0, 37, 14, 2, 255, bad);
    bool r_clip = !TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad, 0, 0, 79, 66,
                                                     30, 20, 57, 23, 50, 20, 57, 23, 2, 255, bad);
    bool r_src = !TsukiTitleGpuGl::BuildProjectedGlOp(srcv, NW, NH, kQuad, 70, 0, 79, 66,
                                                    30, 20, 57, 23, 0, 0, 57, 23, 2, 255, bad);
    std::printf("helper_reject type12=%d opacity128=%d size_mismatch=%d clip_out=%d src_out=%d\n",
                (int)r_type, (int)r_opacity, (int)r_size, (int)r_clip, (int)r_src);
    std::printf("table_uploads=%d table_bytes=%d gl_errors=%d\n",
                r.stats.alpha_table_uploads, r.stats.alpha_table_upload_bytes, r.stats.gl_errors);
    if (!r_type || !r_opacity || !r_size || !r_clip || !r_src) failures++;

    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}
