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

class PayloadResolver : public TsukiTitleGpu::RootFrameSourceResolver
{
public:
    const TsukiTitleGpuFrame::BitmapProvider *Resolve(
        const TsukiTitleGpu::RootPrimitive &p) override
    {
        if (p.projected_blt || p.projected_copy)
        {
            const auto *bitmap = static_cast<const PitchedBitmap *>(p.projected_source_snapshot.get());
            return bitmap;
        }
        return nullptr;
    }
};

static void cpu_alpha_blit(std::vector<uint8_t> &dst, int W,
                           const std::vector<uint8_t> &src, int SW,
                           int dx, int dy, int cx, int cy, int cw, int ch)
{
    alpha_blend_func blend;
    for (int y = 0; y < ch; ++y)
        for (int x = 0; x < cw; ++x)
        {
            size_t doff = (static_cast<size_t>(dy + y) * W + dx + x) * 4;
            size_t soff = (static_cast<size_t>(cy + y) * SW + cx + x) * 4;
            tjs_uint32 d, s;
            std::memcpy(&d, &dst[doff], 4);
            std::memcpy(&s, &src[soff], 4);
            d = blend(d, s, s >> 24);
            std::memcpy(&dst[doff], &d, 4);
        }
}

static TsukiTitleGpu::RootPrimitive MakeFillSeg(const void *target, int dest_x, int dest_y,
                                                int lx, int ly, int w, int h, uint32_t color)
{
    auto p = MakeFill(target, dest_x, dest_y, w, h, color);
    p.target_type = 1;
    p.logical_x = lx; p.logical_y = ly; p.logical_w = w; p.logical_h = h;
    return p;
}

static TsukiTitleGpu::RootPrimitive MakeBltSeg(const void *target, const void *identity,
                                               std::shared_ptr<void> snap, int dest_x, int dest_y,
                                               int lx, int ly, int w, int h, int sx, int sy)
{
    auto p = MakeBlt(target, identity, std::move(snap), dest_x, dest_y, w, h, sx, sy, 255);
    p.type = 2; p.target_type = 1;
    p.logical_x = lx; p.logical_y = ly; p.logical_w = w; p.logical_h = h;
    return p;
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
    auto cpu_meta = std::make_shared<int>(7);

    WNDCLASSA wc = {}; wc.style = CS_OWNDC; wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr); wc.lpszClassName = "R022S22MappedSegment";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R022S22MappedSegment", "r022s22", WS_POPUP, 0, 0, 64, 64,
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

    const void *target = reinterpret_cast<const void *>(0x2200);
    TsukiTitleGpu::RootTargetSegmentTracker segments;
    segments.Begin(7);
    TsukiTitleGpu::ProjectedCopyCandidate candidate;
    candidate.node_identity = &node;
    candidate.source_snapshot = original_holder;
    candidate.generation = 7;
    for (int i = 0; i < 8; ++i) candidate.quad[i] = kQuad[i];
    candidate.src_x = 0; candidate.src_y = 0; candidate.src_w = 79; candidate.src_h = 66;
    candidate.raw_w = NW; candidate.raw_h = NH;

    // Segment 1: buffer clip (0,0,120,8), logical y=0.
    if (!segments.Push(target, W, H, 0, 0, 120, 8, 0, 0, 120, 8, 1)) return 3;
    TsukiTitleGpu::RootTargetSegment s1 = *segments.Current();
    TsukiTitleGpu::RootCaptureLedger l1; l1.Begin(7);
    auto f1 = MakeFillSeg(target, 0, 0, 0, 0, 120, 8, 0x00112233u);
    auto b1 = MakeBltSeg(target, &node, cpu_meta, 18, 0, 18, 0, 37, 8, 6, 5);
    bool a1f = TsukiTitleGpu::AttachTargetSegment(f1, &s1, target, 7);
    bool a1b = TsukiTitleGpu::AttachTargetSegment(b1, &s1, target, 7);
    bool p1 = TsukiTitleGpu::AttachProjectedBltPayload(b1, {candidate}, 7);
    l1.Add(f1); l1.Add(b1);
    segments.Pop();

    // Segment 2: same target/clip origin, different logical y=8.
    if (!segments.Push(target, W, H, 0, 0, 120, 8, 0, 8, 120, 8, 1)) return 3;
    TsukiTitleGpu::RootTargetSegment s2 = *segments.Current();
    TsukiTitleGpu::RootCaptureLedger l2; l2.Begin(7);
    auto f2 = MakeFillSeg(target, 0, 0, 0, 8, 120, 8, 0x00445566u);
    auto b2 = MakeBltSeg(target, &node, cpu_meta, 18, 0, 18, 8, 37, 8, 6, 5);
    bool a2f = TsukiTitleGpu::AttachTargetSegment(f2, &s2, target, 7);
    bool a2b = TsukiTitleGpu::AttachTargetSegment(b2, &s2, target, 7);
    bool p2 = TsukiTitleGpu::AttachProjectedBltPayload(b2, {candidate}, 7);
    l2.Add(f2); l2.Add(b2);
    segments.Pop();

    // Segment 3: non-zero buffer clip (10,2,100,8), logical (10,30,100,8).
    if (!segments.Push(target, W, H, 10, 2, 100, 8, 10, 30, 100, 8, 1)) return 3;
    TsukiTitleGpu::RootTargetSegment s3 = *segments.Current();
    TsukiTitleGpu::RootCaptureLedger l3; l3.Begin(7);
    auto f3 = MakeFillSeg(target, 10, 2, 10, 30, 100, 8, 0x00778899u);
    bool a3f = TsukiTitleGpu::AttachTargetSegment(f3, &s3, target, 7);
    l3.Add(f3);
    segments.Pop();

    std::printf("attach seg1=%d/%d/%d seg2=%d/%d/%d seg3=%d\n",
                (int)a1f, (int)a1b, (int)p1, (int)a2f, (int)a2b, (int)p2, (int)a3f);
    if (!a1f || !a1b || !p1 || !a2f || !a2b || !p2 || !a3f) return 4;

    // External owner released before GPU consumption; payloads own the original.
    candidate.source_snapshot.reset();
    original_holder.reset();

    if (!UploadSurface(r, W, H, bg.bgra)) return 3;
    PayloadResolver resolver;
    std::string err;
    int up0 = r.stats.uploads, ub0 = r.stats.upload_bytes, draw0 = r.stats.draws;
    int fill0 = r.stats.fill_draws, raw0 = r.stats.raw_draws, tb0 = r.stats.alpha_table_uploads;
    int rb0 = r.stats.raw_readbacks;
    bool ok1 = TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(
        r, l1, s1, 7, W, H, resolver, TVPOpacityOnOpacityTable, TVPNegativeMulTable, &err);
    bool ok2 = TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(
        r, l2, s2, 7, W, H, resolver, TVPOpacityOnOpacityTable, TVPNegativeMulTable, &err);
    bool ok3 = TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(
        r, l3, s3, 7, W, H, resolver, TVPOpacityOnOpacityTable, TVPNegativeMulTable, &err);
    std::vector<uint8_t> gpu;
    bool ok = ok1 && ok2 && ok3 && ReadSurface(r, W, H, gpu);
    std::vector<uint8_t> cpu = bg.bgra;
    cpu_fill_s17(cpu, W, 0, 0, 120, 8, 0x00112233u);
    cpu_alpha_blit(cpu, W, node.bgra, node.w, 18, 0, 6, 5, 37, 8);
    cpu_fill_s17(cpu, W, 0, 8, 120, 8, 0x00445566u);
    cpu_alpha_blit(cpu, W, node.bgra, node.w, 18, 8, 6, 5, 37, 8);
    cpu_fill_s17(cpu, W, 10, 30, 100, 8, 0x00778899u);
    int diff = diff_bytes(cpu, gpu);
    WriteRaw(outdir + "mapped_segment_gpu.rgba", gpu);
    WriteRaw(outdir + "mapped_segment_cpu.rgba", cpu);
    std::printf("mapped ok=%d diff=%d uploads=%d bytes=%d raw=%d draws=%d fill=%d table=%d readbacks=%d gl=%d err=%s\n",
                (int)ok, diff, r.stats.uploads - up0, r.stats.upload_bytes - ub0,
                r.stats.raw_draws - raw0, r.stats.draws - draw0, r.stats.fill_draws - fill0,
                r.stats.alpha_table_uploads - tb0, r.stats.raw_readbacks - rb0,
                r.stats.gl_errors, err.c_str());
    int failures = (!ok || diff) ? 1 : 0;

    // Old no-mapping consumer finite regression.
    {
        if (!UploadSurface(r, W, H, bg.bgra)) return 3;
        TsukiTitleGpu::RootCaptureLedger old; old.Begin(7);
        old.Add(MakeFill(target, 0, 0, 120, 8, 0x00AABBCCu));
        std::string e;
        bool ook = TsukiTitleGpu::RootFrameConsumer::Render(
            r, old, target, W, H, resolver, TVPOpacityOnOpacityTable, TVPNegativeMulTable, &e);
        std::vector<uint8_t> g; if (ook) ook = ReadSurface(r, W, H, g);
        std::vector<uint8_t> c = bg.bgra; cpu_fill_s17(c, W, 0, 0, 120, 8, 0x00AABBCCu);
        int od = diff_bytes(c, g);
        std::printf("old_consumer_ok=%d diff=%d\n", (int)ook, od);
        if (!ook || od) failures++;
    }

    // Key negative cases: all must fail before draw/upload.
    {
        auto rejects = [&](const TsukiTitleGpu::RootCaptureLedger &l,
                           const TsukiTitleGpu::RootTargetSegment &s, uint64_t gen) {
            int d0 = r.stats.draws, u0 = r.stats.uploads, f0 = r.stats.fill_draws;
            std::string e;
            bool ok = TsukiTitleGpu::RootFrameConsumer::RenderMappedSegment(
                r, l, s, gen, W, H, resolver, TVPOpacityOnOpacityTable, TVPNegativeMulTable, &e);
            return !ok && r.stats.draws == d0 && r.stats.uploads == u0 && r.stats.fill_draws == f0;
        };
        bool wrong_gen = rejects(l1, s1, 6);
        TsukiTitleGpu::RootCaptureLedger mixed; mixed.Begin(7);
        mixed.Add(f1); mixed.Add(f2);
        bool mixed_seg = rejects(mixed, s1, 7);
        TsukiTitleGpu::RootCaptureLedger badtrans; badtrans.Begin(7);
        auto bt = b1; bt.logical_x += 1; badtrans.Add(bt);
        bool wrong_trans = rejects(badtrans, s1, 7);
        TsukiTitleGpu::RootTargetSegment bounds = s3;
        bounds.logical_x = 100; bounds.logical_w = 30;
        TsukiTitleGpu::RootCaptureLedger outl; outl.Begin(7);
        auto ob = MakeFillSeg(target, 10, 2, 100, 30, 30, 8, 0x00CCDDEEu);
        TsukiTitleGpu::AttachTargetSegment(ob, &bounds, target, 7); outl.Add(ob);
        bool out_surface = rejects(outl, bounds, 7);
        TsukiTitleGpu::RootCaptureLedger valid_bad; valid_bad.Begin(7);
        valid_bad.Add(f1); valid_bad.Add(bt);
        bool valid_then_bad = rejects(valid_bad, s1, 7);
        std::printf("mapped_reject gen=%d mixed=%d translation=%d surface=%d valid_bad=%d\n",
                    (int)wrong_gen, (int)mixed_seg, (int)wrong_trans, (int)out_surface,
                    (int)valid_then_bad);
        if (!wrong_gen || !mixed_seg || !wrong_trans || !out_surface || !valid_then_bad) failures++;
    }

    std::printf("final uploads=%d bytes=%d draw=%d fill=%d table=%d gl=%d failures=%d\n",
                r.stats.uploads, r.stats.upload_bytes, r.stats.draws, r.stats.fill_draws,
                r.stats.alpha_table_uploads, r.stats.gl_errors, failures);
    r.Release();
    wglMakeCurrent(nullptr, nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd, hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}
