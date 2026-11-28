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
#include <unordered_map>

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

#include "tsuki_title_root_consumer.h"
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

static void cpu_fill(std::vector<uint8_t> &dst, int W, int H,
                     int dx, int dy, int w, int h, uint32_t color)
{
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x)
            std::memcpy(&dst[(static_cast<size_t>(dy + y) * W + dx + x) * 4], &color, 4);
}

static TsukiTitleGpuFrame::FrameItem MakeFill(int x, int y, int w, int h, uint32_t color)
{
    TsukiTitleGpuFrame::FrameItem it;
    it.fill = true;
    it.source = nullptr;
    it.dest_x = x; it.dest_y = y; it.dest_w = w; it.dest_h = h;
    it.type = 1; it.opacity = 255; it.target_uses_alpha = false;
    it.fill_color = color;
    return it;
}

static void cpu_fill(std::vector<uint8_t> &dst, int W,
                     int dx, int dy, int w, int h, uint32_t color)
{
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x)
            std::memcpy(&dst[(static_cast<size_t>(dy + y) * W + dx + x) * 4], &color, 4);
}

class HostResolver : public TsukiTitleGpu::RootFrameSourceResolver
{
public:
    std::unordered_map<const void *, const TsukiTitleGpuFrame::BitmapProvider *> Map;
    const TsukiTitleGpuFrame::BitmapProvider *Resolve(
        const TsukiTitleGpu::RootPrimitive &p) override
    {
        auto it = Map.find(p.source_identity);
        return it == Map.end() ? nullptr : it->second;
    }
};

static TsukiTitleGpu::RootPrimitive MakeFill(const void *target, int x, int y, int w, int h, uint32_t color)
{
    TsukiTitleGpu::RootPrimitive p;
    p.kind = TsukiTitleGpu::RootClear;
    p.target_buffer = target;
    p.dest_x = x; p.dest_y = y; p.dest_w = w; p.dest_h = h;
    p.logical_x = x; p.logical_y = y; p.logical_w = w; p.logical_h = h;
    p.fill_color = color;
    return p;
}

static TsukiTitleGpu::RootPrimitive MakeCopy(const void *target, const void *identity,
                                             std::shared_ptr<void> snap, int x, int y, int w, int h,
                                             int sx, int sy)
{
    TsukiTitleGpu::RootPrimitive p;
    p.kind = TsukiTitleGpu::RootCopy;
    p.source_identity = identity;
    p.source_snapshot = std::move(snap);
    p.target_buffer = target;
    p.dest_x = x; p.dest_y = y; p.dest_w = w; p.dest_h = h;
    p.logical_x = x; p.logical_y = y; p.logical_w = w; p.logical_h = h;
    p.src_x = sx; p.src_y = sy; p.src_w = w; p.src_h = h;
    p.type = 2; p.opacity = 255; p.target_type = 2;
    return p;
}

static TsukiTitleGpu::RootPrimitive MakeBlt(const void *target, const void *identity,
                                            std::shared_ptr<void> snap, int x, int y, int w, int h,
                                            int sx, int sy, int opacity)
{
    TsukiTitleGpu::RootPrimitive p = MakeCopy(target, identity, std::move(snap), x, y, w, h, sx, sy);
    p.kind = TsukiTitleGpu::RootBlt;
    p.opacity = opacity;
    return p;
}

static void cpu_fill_s17(std::vector<uint8_t> &dst, int W,
                          int dx, int dy, int w, int h, uint32_t color)
{
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x)
            std::memcpy(&dst[(static_cast<size_t>(dy + y) * W + dx + x) * 4], &color, 4);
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
    auto original_holder = std::make_shared<PitchedBitmap>(src, 320, true);

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S20ProjectedBlt";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S20ProjectedBlt", "r022s20", WS_POPUP, 0, 0, 64, 64,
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
    if (!r.Composite(std::vector<TsukiTitleGpuGl::GlOp>{}, W, H, true)) return 3;
    std::printf("GL %s | %s\n", (const char *)glGetString(GL_VERSION), (const char *)glGetString(GL_RENDERER));

    const void *target = reinterpret_cast<const void *>(0x1000);
    std::shared_ptr<int> cpu_meta = std::make_shared<int>(7);
    HostResolver resolver;
    resolver.Map[&node] = original_holder.get();
    resolver.Map[&*original_holder] = original_holder.get();
    TsukiTitleGpu::ProjectedCopyCandidate candidate;
    candidate.node_identity = &node;
    candidate.source_snapshot = original_holder;
    candidate.generation = 7;
    for (int i = 0; i < 8; ++i) candidate.quad[i] = kQuad[i];
    candidate.src_x = 0; candidate.src_y = 0; candidate.src_w = 79; candidate.src_h = 66;
    candidate.raw_w = NW; candidate.raw_h = NH;

    TsukiTitleGpu::RootPrimitive blt = MakeBlt(target, &node, cpu_meta, 18, 12, 37, 14, 6, 5, 255);
    blt.type = 2; blt.target_type = 1;
    bool attach = TsukiTitleGpu::AttachProjectedBltPayload(blt, {candidate}, 7);
    TsukiTitleGpu::RootCaptureLedger ledger;
    ledger.Begin(7);
    bool add_fill = ledger.Add(MakeFill(target, 8, 7, 29, 19, 0x00123456u));
    bool add_blt = ledger.Add(blt);
    int failures = 0;

    if (!UploadSurface(r, W, H, bg.bgra)) return 3;
    int up0 = r.stats.uploads, ub0 = r.stats.upload_bytes, draw0 = r.stats.draws;
    int fill0 = r.stats.fill_draws, raw0 = r.stats.raw_draws, tb0 = r.stats.alpha_table_uploads;
    int rb0 = r.stats.raw_readbacks;
    std::string err;
    bool ok = TsukiTitleGpu::RootFrameConsumer::Render(
        r, ledger, target, W, H, resolver,
        TVPOpacityOnOpacityTable, TVPNegativeMulTable, &err);
    std::vector<uint8_t> gpu;
    if (ok) ok = ReadSurface(r, W, H, gpu);
    std::vector<uint8_t> cpu = bg.bgra;
    cpu_fill_s17(cpu, W, 8, 7, 29, 19, 0x00123456u);
    alpha_blend_func blend;
    for (int y = 0; y < 14; ++y)
        for (int x = 0; x < 37; ++x)
        {
            size_t doff = ((size_t)(12 + y) * W + 18 + x) * 4;
            size_t soff = ((size_t)(5 + y) * NW + 6 + x) * 4;
            tjs_uint32 d, s;
            std::memcpy(&d, &cpu[doff], 4);
            std::memcpy(&s, &node.bgra[soff], 4);
            d = blend(d, s, s >> 24);
            std::memcpy(&cpu[doff], &d, 4);
        }
    int d = diff_bytes(cpu, gpu);
    WriteRaw(outdir + "projected_blt_gpu.rgba", gpu);
    WriteRaw(outdir + "projected_blt_cpu.rgba", cpu);
    std::printf("projected_blt ok=%d diff=%d attach=%d add=%d/%d uploads=%d bytes=%d raw=%d draws=%d fill=%d table=%d readbacks=%d gl=%d err=%s\n",
                (int)ok, d, (int)attach, (int)add_fill, (int)add_blt,
                r.stats.uploads - up0, r.stats.upload_bytes - ub0,
                r.stats.raw_draws - raw0, r.stats.draws - draw0,
                r.stats.fill_draws - fill0, r.stats.alpha_table_uploads - tb0,
                r.stats.raw_readbacks - rb0, r.stats.gl_errors, err.c_str());
    if (!ok || d || !attach || !add_fill || !add_blt) failures++;

    // Old ordinary RootCopy finite regression.
    {
        if (!UploadSurface(r, W, H, bg.bgra)) return 3;
        TsukiTitleGpu::RootPrimitive copy = MakeCopy(target, &*original_holder, original_holder, 12, 9, 37, 14, 6, 5);
        TsukiTitleGpu::RootCaptureLedger l;
        l.Begin(8);
        bool ac = l.Add(copy);
        std::string e;
        bool okc = TsukiTitleGpu::RootFrameConsumer::Render(
            r, l, target, W, H, resolver, TVPOpacityOnOpacityTable, TVPNegativeMulTable, &e);
        std::vector<uint8_t> g;
        if (okc) okc = ReadSurface(r, W, H, g);
        std::vector<uint8_t> c = bg.bgra;
        cpu_copy(c, W, src.bgra, src.w, 12, 9, 6, 5, 37, 14);
        int dc = diff_bytes(c, g);
        std::printf("copy_regression add=%d ok=%d diff=%d\n", (int)ac, (int)okc, dc);
        if (!ac || !okc || dc) failures++;
    }

    // Negative: tag mix, wrong generation, missing original, opa128, valid+invalid.
    {
        TsukiTitleGpu::RootPrimitive mixed_tag = MakeBlt(target, &node, cpu_meta, 18, 12, 37, 14, 6, 5, 255);
        mixed_tag.type = 2; mixed_tag.target_type = 1;
        mixed_tag.projected_copy = true;
        TsukiTitleGpu::RootCaptureLedger bad;
        bad.Begin(9); bad.Add(mixed_tag);
        bool rej_tag = false;
        {
            std::string e; int d0 = r.stats.draws;
            bool a = TsukiTitleGpu::RootFrameConsumer::Render(r, bad, target, W, H, resolver,
                TVPOpacityOnOpacityTable, TVPNegativeMulTable, &e);
            rej_tag = !a && r.stats.draws == d0;
        }
        TsukiTitleGpu::ProjectedCopyCandidate wrong = candidate; wrong.generation = 6;
        TsukiTitleGpu::RootPrimitive c1 = MakeBlt(target, &node, cpu_meta, 18, 12, 37, 14, 6, 5, 255);
        c1.type = 2; c1.target_type = 1;
        bool rej_gen = !TsukiTitleGpu::AttachProjectedBltPayload(c1, {wrong}, 7);
        TsukiTitleGpu::ProjectedCopyCandidate missing = candidate; missing.source_snapshot.reset();
        TsukiTitleGpu::RootPrimitive c2 = MakeBlt(target, &node, cpu_meta, 18, 12, 37, 14, 6, 5, 255);
        c2.type = 2; c2.target_type = 1;
        bool rej_missing = !TsukiTitleGpu::AttachProjectedBltPayload(c2, {missing}, 7);
        TsukiTitleGpu::RootPrimitive c3 = MakeBlt(target, &node, cpu_meta, 18, 12, 37, 14, 6, 5, 128);
        c3.type = 2; c3.target_type = 1;
        bool rej_opa = !TsukiTitleGpu::AttachProjectedBltPayload(c3, {candidate}, 7);
        std::printf("blt_reject tag=%d generation=%d missing=%d opa128=%d\n",
                    (int)rej_tag, (int)rej_gen, (int)rej_missing, (int)rej_opa);
        if (!rej_tag || !rej_gen || !rej_missing || !rej_opa) failures++;
    }

    // Snapshot ownership: external owner released, payload still valid until ledger clear.
    std::weak_ptr<PitchedBitmap> weak = original_holder;
    bool held = !weak.expired();
    ledger.Clear();
    blt = TsukiTitleGpu::RootPrimitive{};
    candidate.source_snapshot.reset();
    original_holder.reset();
    bool released = weak.expired();
    std::printf("snapshot held=%d released_after_clear=%d\n", (int)held, (int)released);
    if (!held || !released) failures++;

    std::printf("final uploads=%d bytes=%d fill=%d draws=%d table=%d gl=%d failures=%d\n",
                r.stats.uploads, r.stats.upload_bytes, r.stats.fill_draws, r.stats.draws,
                r.stats.alpha_table_uploads, r.stats.gl_errors, failures);
    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}
