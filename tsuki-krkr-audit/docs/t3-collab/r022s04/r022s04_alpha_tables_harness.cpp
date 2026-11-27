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
    if (!WriteBmp32(outdir + "node.bmp", node)) return 3;
    if (!WriteRaw(outdir + "node_cpu.rgba", node.bgra)) return 3;

    Image bg1; bg1.w = W; bg1.h = H; bg1.bgra.resize((size_t)W * H * 4);
    Image bg2; bg2.w = W; bg2.h = H; bg2.bgra.resize((size_t)W * H * 4);
    for (int y = 0; y < H; ++y)
        for (int x = 0; x < W; ++x)
        {
            size_t o = ((size_t)y * W + x) * 4;
            bg1.bgra[o + 0] = (uint8_t)((x * 11 + y * 13 + 0) & 255);
            bg1.bgra[o + 1] = (uint8_t)((x * 5 + y * 7 + 32) & 255);
            bg1.bgra[o + 2] = (uint8_t)((x * 3 + y * 2 + 64) & 255);
            bg1.bgra[o + 3] = 255;
            static const uint8_t av[5] = {0, 64, 128, 192, 255};
            bg2.bgra[o + 0] = (uint8_t)((x * 17 + y * 3 + 7) & 255);
            bg2.bgra[o + 1] = (uint8_t)((x * 7 + y * 19 + 11) & 255);
            bg2.bgra[o + 2] = (uint8_t)((x * 13 + y * 5 + 19) & 255);
            bg2.bgra[o + 3] = av[((x / 10) + (y / 8)) % 5];
        }
    if (!WriteBmp32(outdir + "bg1.bmp", bg1) || !WriteBmp32(outdir + "bg2.bmp", bg2)) return 3;

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S03CompositeHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S03CompositeHarness", "r022s03", WS_POPUP, 0, 0, 64, 64,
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

    TsukiTitleGpuGl::SourceView sv;
    sv.bits = src.bgra.data(); sv.pitch = src.w * 4; sv.x = 0; sv.y = 0; sv.w = src.w; sv.h = src.h;

    struct Case { const char *name; Image *bg; int dx, dy, cx, cy, cw, ch; };
    Case cases[] = {
        {"case1_opaque", &bg1, 30, 20, 0, 0, NW, NH},
        {"case2_alpha_clip", &bg2, 25, 18, 6, 5, 37, 14},
    };
    int failures = 0;
    for (const Case &c : cases)
    {
        if (!UploadSurface(r, W, H, c.bg->bgra))
        { std::fprintf(stderr, "%s background upload failed\n", c.name); failures++; continue; }
        r.ResetSession();

        TsukiTitleGpuGl::GlOp op;
        op.projected = true;
        op.quad = kQuad;
        op.raw_w = NW; op.raw_h = NH;
        op.src_cx = 0; op.src_cy = 0; op.src_cw = 79; op.src_ch = 66;
        op.src = &sv;
        op.src_off_x = c.cx; op.src_off_y = c.cy;
        op.dest_x = c.dx; op.dest_y = c.dy; op.w = c.cw; op.h = c.ch;
        op.clip_x = c.cx; op.clip_y = c.cy; op.clip_w = c.cw; op.clip_h = c.ch;
        // Production mapping: qlie_abmp emit mode 0 -> l.type=ltAlpha(2);
        // the real CPU oracle canvas is dfAlpha, so Layer operateRect(omAlpha)
        // selects bmAlphaOnAlpha -> TVPAlphaBlend_d.  Type 12 is the exact
        // dest-alpha-aware alpha path; the ordinary Layer/affine types are
        // unchanged.
        op.type = 12;
        op.opacity = 255;     // S01 reg opa=255
        std::vector<TsukiTitleGpuGl::GlOp> ops{op};

        int up0 = r.stats.uploads, raw0 = r.stats.raw_draws, draw0 = r.stats.draws, rb0 = r.stats.raw_readbacks;
        int ub0 = r.stats.upload_bytes;
        g_readpixels_calls = g_getteximage_calls = g_finish_calls = 0;
        g_teximage_calls = g_texsubimage_calls = 0;
        bool ok = r.Composite(ops, W, H, false);
        int rp_during = g_readpixels_calls, gti_during = g_getteximage_calls, fin_during = g_finish_calls;
        int ti_during = g_teximage_calls, tsi_during = g_texsubimage_calls;
        int up = r.stats.uploads - up0, raw = r.stats.raw_draws - raw0;
        int draw = r.stats.draws - draw0, rb = r.stats.raw_readbacks - rb0;
        int ub = r.stats.upload_bytes - ub0;
        std::vector<uint8_t> gpu;
        bool rok = ReadSurface(r, W, H, gpu);
        if (!rok) ok = false;
        if (!WriteRaw(outdir + std::string(c.name) + ".rgba", gpu)) return 3;
        std::vector<uint8_t> cpu = c.bg->bgra;
        cpu_alpha(cpu, W, node.bgra, NW, c.dx, c.dy, c.cx, c.cy, c.cw, c.ch);
        if (!WriteRaw(outdir + std::string(c.name) + "_cpu.rgba", cpu)) return 3;
        int cdiff = diff_bytes(cpu, gpu);
        if (cdiff) ok = false;

        std::printf("%s ok=%d cpu_diff=%d programs=%d background_upload=1 node_cpu_upload=0 uploads_delta=%d upload_bytes_delta=%d raw_draws_delta=%d draws_delta=%d raw_readbacks_delta=%d readpixels_during=%d getteximage_during=%d finish_during=%d teximage_calls=%d texsubimage_calls=%d final_readpixels=%d gl_errors=%d first_bytes=%02x%02x%02x%02x\n",
                    c.name, (int)ok, cdiff, r.stats.programs_built, up, ub, raw, draw, rb,
                    rp_during, gti_during, fin_during, ti_during, tsi_during, g_readpixels_calls,
                    r.stats.gl_errors,
                    gpu.empty() ? 0 : gpu[0], gpu.size() > 1 ? gpu[1] : 0,
                    gpu.size() > 2 ? gpu[2] : 0, gpu.size() > 3 ? gpu[3] : 0);
        if (!ok) failures++;
    }

    const int uploads_after_cases = r.stats.alpha_table_uploads;
    const int upload_bytes_after_cases = r.stats.alpha_table_upload_bytes;

    // 256x256 alpha combination: source alpha = row, destination alpha = col.
    const int AW = 256, AH = 256;
    Image asrc; asrc.w = AW; asrc.h = AH; asrc.bgra.resize((size_t)AW * AH * 4);
    Image adst; adst.w = AW; adst.h = AH; adst.bgra.resize((size_t)AW * AH * 4);
    for (int y = 0; y < AH; ++y)
        for (int x = 0; x < AW; ++x)
        {
            size_t o = ((size_t)y * AW + x) * 4;
            asrc.bgra[o + 0] = (uint8_t)((x * 17 + y * 29 + 3) & 255);
            asrc.bgra[o + 1] = (uint8_t)((x * 31 + y * 7 + 11) & 255);
            asrc.bgra[o + 2] = (uint8_t)((x * 13 + y * 19 + 23) & 255);
            asrc.bgra[o + 3] = (uint8_t)y;
            adst.bgra[o + 0] = (uint8_t)((x * 7 + y * 23 + 41) & 255);
            adst.bgra[o + 1] = (uint8_t)((x * 29 + y * 11 + 53) & 255);
            adst.bgra[o + 2] = (uint8_t)((x * 19 + y * 13 + 67) & 255);
            adst.bgra[o + 3] = (uint8_t)x;
        }
    bool ok256 = r.EnsureSurface(AW, AH) && UploadSurface(r, AW, AH, adst.bgra);
    TsukiTitleGpuGl::SourceView asv;
    asv.bits = asrc.bgra.data(); asv.pitch = AW * 4; asv.x = 0; asv.y = 0; asv.w = AW; asv.h = AH;
    TsukiTitleGpuGl::GlOp aop;
    aop.type = 12; aop.opacity = 255; aop.src = &asv;
    aop.dest_x = 0; aop.dest_y = 0; aop.w = AW; aop.h = AH;
    aop.clip_x = 0; aop.clip_y = 0; aop.clip_w = AW; aop.clip_h = AH;
    g_readpixels_calls = g_getteximage_calls = g_finish_calls = 0;
    g_teximage_calls = g_texsubimage_calls = 0;
    if (ok256) ok256 = r.Composite(std::vector<TsukiTitleGpuGl::GlOp>{aop}, AW, AH, false);
    int rp256 = g_readpixels_calls, gti256 = g_getteximage_calls, fin256 = g_finish_calls;
    int ti256 = g_teximage_calls, tsi256 = g_texsubimage_calls;
    std::vector<uint8_t> gpu256, cpu256 = adst.bgra;
    if (ok256) ok256 = ReadSurface(r, AW, AH, gpu256);
    if (ok256)
    {
        cpu_alpha(cpu256, AW, asrc.bgra, AW, 0, 0, 0, 0, AW, AH);
        if (!WriteRaw(outdir + "alpha256_gpu.rgba", gpu256)) return 3;
        if (!WriteRaw(outdir + "alpha256_cpu.rgba", cpu256)) return 3;
    }
    const int diff256 = ok256 ? diff_bytes(cpu256, gpu256) : -1;
    const int uploads_after_256 = r.stats.alpha_table_uploads;
    std::printf("alpha256 ok=%d cpu_diff=%d table_uploads_total=%d table_bytes_total=%d readpixels_during=%d getteximage_during=%d finish_during=%d teximage_calls=%d texsubimage_calls=%d gl_errors=%d\n",
                (int)ok256, diff256, uploads_after_256, r.stats.alpha_table_upload_bytes,
                rp256, gti256, fin256, ti256, tsi256, r.stats.gl_errors);
    if (!ok256 || diff256 != 0) failures++;

    // Release the context resources; the new Renderer + same CPU tables must
    // upload the table exactly once again (131,072 B), not retain dangling GL ids.
    r.Release();
    TsukiTitleGpuGl::Renderer r2;
    bool ok2 = r2.EnsureResources() &&
               r2.SetAlphaTables(TVPOpacityOnOpacityTable, TVPNegativeMulTable) &&
               r2.EnsureSurface(4, 4);
    std::vector<uint8_t> small(4 * 4 * 4, 0);
    for (int i = 0; i < 16; ++i) { small[i * 4 + 0] = (uint8_t)(i * 9); small[i * 4 + 1] = 80; small[i * 4 + 2] = 160; small[i * 4 + 3] = 255; }
    if (ok2) ok2 = UploadSurface(r2, 4, 4, small);
    TsukiTitleGpuGl::SourceView ssv;
    ssv.bits = small.data(); ssv.pitch = 4 * 4; ssv.x = 0; ssv.y = 0; ssv.w = 4; ssv.h = 4;
    TsukiTitleGpuGl::GlOp sop;
    sop.type = 12; sop.opacity = 255; sop.src = &ssv;
    sop.dest_x = 0; sop.dest_y = 0; sop.w = 4; sop.h = 4;
    sop.clip_x = 0; sop.clip_y = 0; sop.clip_w = 4; sop.clip_h = 4;
    if (ok2) ok2 = r2.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop}, 4, 4, false);
    std::vector<uint8_t> gpu2;
    if (ok2) ok2 = ReadSurface(r2, 4, 4, gpu2);
    std::printf("reinit ok=%d table_uploads=%d table_bytes=%d gl_errors=%d\n",
                (int)ok2, r2.stats.alpha_table_uploads, r2.stats.alpha_table_upload_bytes, r2.stats.gl_errors);
    if (!ok2 || r2.stats.alpha_table_uploads != 1 || r2.stats.alpha_table_upload_bytes != 256 * 256 * 2) failures++;

    // A table replacement marks the GPU table dirty and uploads exactly once on
    // the next type12 Composite.
    std::vector<uint8_t> sopa2(TVPOpacityOnOpacityTable, TVPOpacityOnOpacityTable + 256 * 256);
    std::vector<uint8_t> neg2(TVPNegativeMulTable, TVPNegativeMulTable + 256 * 256);
    sopa2[0] = (uint8_t)(sopa2[0] ^ 1u);
    r2.SetAlphaTables(sopa2.data(), neg2.data());
    int up_before_swap = r2.stats.alpha_table_uploads;
    bool swap_ok = r2.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop}, 4, 4, true);
    std::printf("table_swap ok=%d uploads_delta=%d bytes_total=%d\n",
                (int)swap_ok, r2.stats.alpha_table_uploads - up_before_swap,
                r2.stats.alpha_table_upload_bytes);
    if (!swap_ok || r2.stats.alpha_table_uploads - up_before_swap != 1) failures++;
    r2.SetAlphaTables(TVPOpacityOnOpacityTable, TVPNegativeMulTable); // restore original tables

    // Missing-table type12 must fail before any draw and must not silently keep
    // the background as a successful op.
    TsukiTitleGpuGl::Renderer r3;
    bool ok3 = r3.EnsureResources() && r3.EnsureSurface(4, 4);
    int draw_before_missing = r3.stats.draws;
    bool missing_accepted = false;
    if (ok3) missing_accepted = r3.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop}, 4, 4, true);
    std::printf("missing_table accepted=%d draws_delta=%d\n",
                (int)missing_accepted, r3.stats.draws - draw_before_missing);
    if (missing_accepted || r3.stats.draws != draw_before_missing) failures++;

    // opacity != 255 for type12 must fail before draw.
    int draw_before_opacity = r2.stats.draws;
    sop.opacity = 128;
    bool opacity_accepted = r2.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop}, 4, 4, true);
    std::printf("opacity128 accepted=%d draws_delta=%d\n",
                (int)opacity_accepted, r2.stats.draws - draw_before_opacity);
    if (opacity_accepted || r2.stats.draws != draw_before_opacity) failures++;

    // Normal op with no table supplied still succeeds via the 1x1 fallback.
    sop.type = 2; sop.opacity = 255;
    int draw_before_normal = r3.stats.draws;
    bool normal_ok = r3.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop}, 4, 4, true);
    std::printf("normal_no_table accepted=%d draws_delta=%d gl_errors=%d\n",
                (int)normal_ok, r3.stats.draws - draw_before_normal, r3.stats.gl_errors);
    if (!normal_ok || r3.stats.draws - draw_before_normal != 1) failures++;

    std::printf("SUMMARY uploads_after_cases=%d bytes_after_cases=%d uploads_after_256=%d\n",
                uploads_after_cases, upload_bytes_after_cases, uploads_after_256);
    if (uploads_after_cases != 1 || upload_bytes_after_cases != 256 * 256 * 2 ||
        uploads_after_256 != 1) failures++;

    r2.Release(); r3.Release();
    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}