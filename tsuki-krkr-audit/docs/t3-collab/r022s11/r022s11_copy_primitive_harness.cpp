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

#include "tsuki_title_gpu_frame.h"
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

class HostBitmap : public TsukiTitleGpuFrame::BitmapProvider
{
public:
    explicit HostBitmap(const Image &i) : Img(i) { ++Live; }
    ~HostBitmap() override { --Live; }
    const uint8_t *Pixels() const override { return Img.bgra.data(); }
    int Pitch() const override { return Img.w * 4; }
    int Width() const override { return Img.w; }
    int Height() const override { return Img.h; }
    static int Live;
private:
    const Image &Img;
};
int HostBitmap::Live = 0;

static void cpu_opa(std::vector<uint8_t> &canvas, int W, const std::vector<uint8_t> &src, int SW,
                    int dx, int dy, int cx, int cy, int cw, int ch, int opa)
{
    if (opa == 0) return;
    if (opa == 255) { cpu_alpha(canvas, W, src, SW, dx, dy, cx, cy, cw, ch); return; }
    cpu_alpha_opa(canvas, W, src, SW, dx, dy, cx, cy, cw, ch, opa);
}

class PitchedBitmap : public TsukiTitleGpuFrame::BitmapProvider
{
public:
    PitchedBitmap(const Image &logical, int abs_pitch, bool bottom_up)
        : W(logical.w), H(logical.h), AbsPitch(abs_pitch), Bottom(bottom_up)
    {
        Data.assign(static_cast<size_t>(AbsPitch) * (H + 2), 0xEE);
        for (int y = 0; y < H; ++y)
        {
            int py = Bottom ? (H - 1 - y) : y;
            std::memcpy(Data.data() + static_cast<size_t>(py) * AbsPitch,
                        logical.bgra.data() + static_cast<size_t>(y) * W * 4,
                        static_cast<size_t>(W) * 4);
        }
        Top = Data.data() + (Bottom ? static_cast<size_t>(H - 1) * AbsPitch : 0);
        PitchBytes = Bottom ? -AbsPitch : AbsPitch;
    }
    const uint8_t *Pixels() const override { return Top; }
    int Pitch() const override { return PitchBytes; }
    int Width() const override { return W; }
    int Height() const override { return H; }
private:
    int W, H, AbsPitch, PitchBytes;
    bool Bottom;
    std::vector<uint8_t> Data;
    const uint8_t *Top = nullptr;
};

static void cpu_copy(std::vector<uint8_t> &dst, int W, const std::vector<uint8_t> &src, int SW,
                     int dx, int dy, int cx, int cy, int cw, int ch)
{
    for (int y = 0; y < ch; ++y)
        std::memcpy(&dst[(static_cast<size_t>(dy + y) * W + dx) * 4],
                    &src[(static_cast<size_t>(cy + y) * SW + cx) * 4],
                    static_cast<size_t>(cw) * 4);
}

int main(int argc, char **argv)
{
    std::string src_path, outdir = ".";
    for (int i = 1; i < argc; ++i)
    {
        if (!std::strcmp(argv[i], "--src") && i + 1 < argc) src_path = argv[++i];
        else if (!std::strcmp(argv[i], "--out") && i + 1 < argc) outdir = argv[++i];
    }
    if (src_path.empty()) return 2;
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
            bg.bgra[o + 3] = (uint8_t)((x * 9 + y * 17 + 7) & 255);
        }
    Image N; N.w = 30; N.h = 40; N.bgra.resize(30 * 40 * 4);
    for (int y = 0; y < 40; ++y)
        for (int x = 0; x < 30; ++x)
        {
            size_t o = ((size_t)y * 30 + x) * 4;
            N.bgra[o + 0] = (uint8_t)(20 + x * 7 + y * 3);
            N.bgra[o + 1] = (uint8_t)(50 + x * 5 + y * 9);
            N.bgra[o + 2] = (uint8_t)(90 + x * 11 + y * 5);
            N.bgra[o + 3] = (uint8_t)(((x * 13 + y * 19) % 7) == 0 ? 0 : (31 + x * 7 + y * 11));
        }
    const int nx = 20, ny = 15, ncx = 3, ncy = 5, ncw = 17, nch = 13;
    const int bx = 18, by = 12, bcx = 6, bcy = 5, bcw = 37, bch = 14;

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S11CopyPrimitiveHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S11CopyPrimitiveHarness", "r022s11", WS_POPUP, 0, 0, 64, 64,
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
    if (!r.EnsureResources() || !r.EnsureSurface(W, H)) return 3;
    TsukiTitleGpuFrame::FrameAssembler assembler;
    std::printf("GL %s | %s\n", (const char *)glGetString(GL_VERSION), (const char *)glGetString(GL_RENDERER));

    int failures = 0;
    auto copy_item = [](TsukiTitleGpuFrame::BitmapProvider &p, int dx, int dy, int cx, int cy, int cw, int ch) {
        TsukiTitleGpuFrame::FrameItem it;
        it.copy = true; it.projected = false; it.source = &p;
        it.dest_x = dx; it.dest_y = dy; it.dest_w = cw; it.dest_h = ch;
        it.clip_x = cx; it.clip_y = cy; it.clip_w = cw; it.clip_h = ch;
        it.type = 0; it.opacity = 255; it.target_type = 0; it.target_uses_alpha = false;
        return it;
    };

    // Ordinary copy: negative pitch/padding, nonzero crop, target with varied alpha.
    {
        if (!UploadSurface(r, W, H, bg.bgra)) return 3;
        PitchedBitmap pn(N, 128, true);
        TsukiTitleGpuFrame::FrameItem it = copy_item(pn, nx, ny, ncx, ncy, ncw, nch);
        TsukiTitleGpuFrame::FrameInput in;
        in.items = &it; in.count = 1;
        in.opacity_table = TVPOpacityOnOpacityTable; in.negative_table = TVPNegativeMulTable;
        std::string err;
        int up0 = r.stats.uploads, draw0 = r.stats.draws, cp0 = r.stats.copy_draws, tb0 = r.stats.alpha_table_uploads;
        bool ok = assembler.Render(r, W, H, in, false, &err);
        std::vector<uint8_t> gpu;
        if (ok) ok = ReadSurface(r, W, H, gpu);
        std::vector<uint8_t> cpu = bg.bgra;
        cpu_copy(cpu, W, N.bgra, 30, nx, ny, ncx, ncy, ncw, nch);
        int d = diff_bytes(cpu, gpu);
        WriteRaw(outdir + "copy_ordinary_gpu.rgba", gpu);
        WriteRaw(outdir + "copy_ordinary_cpu.rgba", cpu);
        std::printf("copy_ordinary ok=%d diff=%d uploads=%d draws=%d copy_draws=%d table_delta=%d gl=%d err=%s\n",
                    (int)ok, d, r.stats.uploads - up0, r.stats.draws - draw0,
                    r.stats.copy_draws - cp0, r.stats.alpha_table_uploads - tb0, r.stats.gl_errors, err.c_str());
        if (!ok || d) failures++;
    }

    // Projected copy: raw node3 texture copied whole RGBA, no CPU node upload.
    {
        if (!UploadSurface(r, W, H, bg.bgra)) return 3;
        PitchedBitmap ps(src, 320, true);
        TsukiTitleGpuFrame::FrameItem it;
        it.copy = true; it.projected = true; it.source = &ps;
        it.dest_x = bx; it.dest_y = by; it.dest_w = bcw; it.dest_h = bch;
        it.clip_x = bcx; it.clip_y = bcy; it.clip_w = bcw; it.clip_h = bch;
        it.type = 0; it.opacity = 255; it.target_type = 0; it.target_uses_alpha = false;
        std::memcpy(it.quad, kQuad, sizeof(it.quad));
        it.src_x = 0; it.src_y = 0; it.src_w = 79; it.src_h = 66;
        it.raw_w = NW; it.raw_h = NH;
        TsukiTitleGpuFrame::FrameInput in;
        in.items = &it; in.count = 1;
        in.opacity_table = TVPOpacityOnOpacityTable; in.negative_table = TVPNegativeMulTable;
        std::string err;
        int up0 = r.stats.uploads, draw0 = r.stats.draws, cp0 = r.stats.copy_draws, raw0 = r.stats.raw_draws;
        int tb0 = r.stats.alpha_table_uploads;
        bool ok = assembler.Render(r, W, H, in, false, &err);
        std::vector<uint8_t> gpu;
        if (ok) ok = ReadSurface(r, W, H, gpu);
        std::vector<uint8_t> cpu = bg.bgra;
        cpu_copy(cpu, W, node.bgra, NW, bx, by, bcx, bcy, bcw, bch);
        int d = diff_bytes(cpu, gpu);
        WriteRaw(outdir + "copy_projected_gpu.rgba", gpu);
        WriteRaw(outdir + "copy_projected_cpu.rgba", cpu);
        std::printf("copy_projected ok=%d diff=%d uploads=%d draws=%d copy_draws=%d raw=%d table_delta=%d gl=%d err=%s\n",
                    (int)ok, d, r.stats.uploads - up0, r.stats.draws - draw0,
                    r.stats.copy_draws - cp0, r.stats.raw_draws - raw0,
                    r.stats.alpha_table_uploads - tb0, r.stats.gl_errors, err.c_str());
        if (!ok || d) failures++;
    }

    // Overlap: ordinary copy -> projected copy -> ordinary alpha opa128.
    {
        if (!UploadSurface(r, W, H, bg.bgra)) return 3;
        PitchedBitmap pn(N, 128, true), ps(src, 320, true);
        TsukiTitleGpuFrame::FrameItem c1 = copy_item(pn, 20, 15, 3, 5, 17, 13);
        TsukiTitleGpuFrame::FrameItem c2;
        c2.copy = true; c2.projected = true; c2.source = &ps;
        c2.dest_x = bx; c2.dest_y = by; c2.dest_w = bcw; c2.dest_h = bch;
        c2.clip_x = bcx; c2.clip_y = bcy; c2.clip_w = bcw; c2.clip_h = bch;
        c2.type = 0; c2.opacity = 255; c2.target_type = 0; c2.target_uses_alpha = false;
        std::memcpy(c2.quad, kQuad, sizeof(c2.quad));
        c2.src_x = 0; c2.src_y = 0; c2.src_w = 79; c2.src_h = 66;
        c2.raw_w = NW; c2.raw_h = NH;
        TsukiTitleGpuFrame::FrameItem a;
        a.copy = false; a.projected = false; a.source = &pn;
        a.dest_x = 24; a.dest_y = 17; a.dest_w = 17; a.dest_h = 13;
        a.clip_x = 3; a.clip_y = 5; a.clip_w = 17; a.clip_h = 13;
        a.type = 2; a.opacity = 128; a.target_type = 2; a.target_uses_alpha = true;
        std::vector<TsukiTitleGpuFrame::FrameItem> items{c1, c2, a};
        TsukiTitleGpuFrame::FrameInput in;
        in.items = items.data(); in.count = items.size();
        in.opacity_table = TVPOpacityOnOpacityTable; in.negative_table = TVPNegativeMulTable;
        std::string err;
        int cp0 = r.stats.copy_draws, tb0 = r.stats.alpha_table_uploads;
        int up0 = r.stats.uploads, draw0 = r.stats.draws, raw0 = r.stats.raw_draws;
        bool ok = assembler.Render(r, W, H, in, false, &err);
        std::vector<uint8_t> gpu;
        if (ok) ok = ReadSurface(r, W, H, gpu);
        std::vector<uint8_t> cpu = bg.bgra;
        cpu_copy(cpu, W, N.bgra, 30, 20, 15, 3, 5, 17, 13);
        cpu_copy(cpu, W, node.bgra, NW, bx, by, bcx, bcy, bcw, bch);
        cpu_opa(cpu, W, N.bgra, 30, 24, 17, 3, 5, 17, 13, 128);
        int d = diff_bytes(cpu, gpu);
        WriteRaw(outdir + "copy_overlap_gpu.rgba", gpu);
        WriteRaw(outdir + "copy_overlap_cpu.rgba", cpu);
        std::printf("copy_overlap ok=%d diff=%d uploads=%d raw=%d draws=%d copy_draws=%d table_delta=%d gl=%d err=%s\n",
                    (int)ok, d, r.stats.uploads - up0, r.stats.raw_draws - raw0,
                    r.stats.draws - draw0, r.stats.copy_draws - cp0,
                    r.stats.alpha_table_uploads - tb0, r.stats.gl_errors, err.c_str());
        if (!ok || d) failures++;

        // Negative control: first copy routed as ordinary Alpha must differ.
        TsukiTitleGpuFrame::FrameItem wrong = c1;
        wrong.copy = false; wrong.type = 2; wrong.target_type = 2; wrong.target_uses_alpha = true;
        std::vector<TsukiTitleGpuFrame::FrameItem> wrongs{wrong};
        in.items = wrongs.data(); in.count = 1;
        std::string e2;
        bool okw = assembler.Render(r, W, H, in, false, &e2);
        std::vector<uint8_t> gw;
        if (okw) okw = ReadSurface(r, W, H, gw);
        std::vector<uint8_t> cw = bg.bgra;
        cpu_alpha(cw, W, N.bgra, 30, 20, 15, 3, 5, 17, 13);
        int dw = diff_bytes(cw, gw);
        std::printf("copy_vs_alpha_negative diff=%d expected_nonzero=%d\n", dw, (int)(dw != 0));
        if (!okw || dw == 0) failures++;
    }

    // Mismatched copy after valid copy: whole batch must reject, no draw.
    {
        PitchedBitmap pn(N, 128, true);
        TsukiTitleGpuFrame::FrameItem good = copy_item(pn, 20, 15, 3, 5, 17, 13);
        TsukiTitleGpuFrame::FrameItem bad = good;
        bad.dest_w = 16; // mismatch with clip_w
        std::vector<TsukiTitleGpuFrame::FrameItem> items{good, bad};
        TsukiTitleGpuFrame::FrameInput in;
        in.items = items.data(); in.count = items.size();
        in.opacity_table = TVPOpacityOnOpacityTable; in.negative_table = TVPNegativeMulTable;
        std::string err;
        int draw0 = r.stats.draws;
        bool ok = assembler.Render(r, W, H, in, false, &err);
        std::printf("copy_reject_mismatch accepted=%d draws_delta=%d\n",
                    (int)ok, r.stats.draws - draw0);
        if (ok || r.stats.draws != draw0) failures++;
    }

    std::printf("final table_uploads=%d table_bytes=%d copy_draws=%d gl_errors=%d\n",
                r.stats.alpha_table_uploads, r.stats.alpha_table_upload_bytes,
                r.stats.copy_draws, r.stats.gl_errors);
    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}
