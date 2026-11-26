// R021 desktop WGL verification harness.
//
// Compiles the production GLSL and the production per-op compositor from
// tsuki_title_gpu_gl.h unchanged (only the #version header differs) and feeds
// them the real title leaf set captured from the Windows KAG engine.  The CPU
// reference is the real engine snapshot of the same frozen pose.  This is a
// desktop GL 3.3 necessary-condition test, not Android GLES and not a phone
// performance result.
//
// Build (mingw32):
//   g++ -O2 -std=c++17 -DTSUKI_TITLE_GL_DESKTOP -o r021_harness.exe \
//       r021_title_gpu_harness.cpp -lopengl32 -lgdi32 -luser32

#include <windows.h>
#include <GL/gl.h>
#include <GL/glext.h>

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <map>
#include <sstream>
#include <string>
#include <vector>

struct GLProcs
{
    PFNGLCREATESHADERPROC CreateShader;
    PFNGLSHADERSOURCEPROC ShaderSource;
    PFNGLCOMPILESHADERPROC CompileShader;
    PFNGLGETSHADERIVPROC GetShaderiv;
    PFNGLGETSHADERINFOLOGPROC GetShaderInfoLog;
    PFNGLCREATEPROGRAMPROC CreateProgram;
    PFNGLATTACHSHADERPROC AttachShader;
    PFNGLLINKPROGRAMPROC LinkProgram;
    PFNGLDELETESHADERPROC DeleteShader;
    PFNGLDELETEPROGRAMPROC DeleteProgram;
    PFNGLGETPROGRAMIVPROC GetProgramiv;
    PFNGLGETPROGRAMINFOLOGPROC GetProgramInfoLog;
    PFNGLUSEPROGRAMPROC UseProgram;
    PFNGLGETUNIFORMLOCATIONPROC GetUniformLocation;
    PFNGLUNIFORM1IPROC Uniform1i;
    PFNGLUNIFORM4IPROC Uniform4i;
    PFNGLUNIFORM4FPROC Uniform4f;
    PFNGLGENVERTEXARRAYSPROC GenVertexArrays;
    PFNGLBINDVERTEXARRAYPROC BindVertexArray;
    PFNGLGENFRAMEBUFFERSPROC GenFramebuffers;
    PFNGLBINDFRAMEBUFFERPROC BindFramebuffer;
    PFNGLDELETEFRAMEBUFFERSPROC DeleteFramebuffers;
    PFNGLFRAMEBUFFERTEXTURE2DPROC FramebufferTexture2D;
    PFNGLCHECKFRAMEBUFFERSTATUSPROC CheckFramebufferStatus;
    PFNGLBLITFRAMEBUFFERPROC BlitFramebuffer;
    PFNGLACTIVETEXTUREPROC ActiveTexture;
    PFNGLDELETEVERTEXARRAYSPROC DeleteVertexArrays;
};

static GLProcs gp;
static void *GetGL(const char *name)
{
    void *p = reinterpret_cast<void *>(wglGetProcAddress(name));
    if (!p) p = reinterpret_cast<void *>(GetProcAddress(GetModuleHandleA("opengl32.dll"), name));
    if (!p) { std::fprintf(stderr, "missing GL entry %s\n", name); std::exit(2); }
    return p;
}
static void LoadGL()
{
    gp.CreateShader = (PFNGLCREATESHADERPROC)GetGL("glCreateShader");
    gp.ShaderSource = (PFNGLSHADERSOURCEPROC)GetGL("glShaderSource");
    gp.CompileShader = (PFNGLCOMPILESHADERPROC)GetGL("glCompileShader");
    gp.GetShaderiv = (PFNGLGETSHADERIVPROC)GetGL("glGetShaderiv");
    gp.GetShaderInfoLog = (PFNGLGETSHADERINFOLOGPROC)GetGL("glGetShaderInfoLog");
    gp.CreateProgram = (PFNGLCREATEPROGRAMPROC)GetGL("glCreateProgram");
    gp.AttachShader = (PFNGLATTACHSHADERPROC)GetGL("glAttachShader");
    gp.LinkProgram = (PFNGLLINKPROGRAMPROC)GetGL("glLinkProgram");
    gp.DeleteShader = (PFNGLDELETESHADERPROC)GetGL("glDeleteShader");
    gp.DeleteProgram = (PFNGLDELETEPROGRAMPROC)GetGL("glDeleteProgram");
    gp.GetProgramiv = (PFNGLGETPROGRAMIVPROC)GetGL("glGetProgramiv");
    gp.GetProgramInfoLog = (PFNGLGETPROGRAMINFOLOGPROC)GetGL("glGetProgramInfoLog");
    gp.UseProgram = (PFNGLUSEPROGRAMPROC)GetGL("glUseProgram");
    gp.GetUniformLocation = (PFNGLGETUNIFORMLOCATIONPROC)GetGL("glGetUniformLocation");
    gp.Uniform1i = (PFNGLUNIFORM1IPROC)GetGL("glUniform1i");
    gp.Uniform4i = (PFNGLUNIFORM4IPROC)GetGL("glUniform4i");
    gp.Uniform4f = (PFNGLUNIFORM4FPROC)GetGL("glUniform4f");
    gp.GenVertexArrays = (PFNGLGENVERTEXARRAYSPROC)GetGL("glGenVertexArrays");
    gp.BindVertexArray = (PFNGLBINDVERTEXARRAYPROC)GetGL("glBindVertexArray");
    gp.GenFramebuffers = (PFNGLGENFRAMEBUFFERSPROC)GetGL("glGenFramebuffers");
    gp.BindFramebuffer = (PFNGLBINDFRAMEBUFFERPROC)GetGL("glBindFramebuffer");
    gp.DeleteFramebuffers = (PFNGLDELETEFRAMEBUFFERSPROC)GetGL("glDeleteFramebuffers");
    gp.FramebufferTexture2D = (PFNGLFRAMEBUFFERTEXTURE2DPROC)GetGL("glFramebufferTexture2D");
    gp.CheckFramebufferStatus = (PFNGLCHECKFRAMEBUFFERSTATUSPROC)GetGL("glCheckFramebufferStatus");
    gp.BlitFramebuffer = (PFNGLBLITFRAMEBUFFERPROC)GetGL("glBlitFramebuffer");
    gp.ActiveTexture = (PFNGLACTIVETEXTUREPROC)GetGL("glActiveTexture");
    gp.DeleteVertexArrays = (PFNGLDELETEVERTEXARRAYSPROC)GetGL("glDeleteVertexArrays");
}

// Map the GL 2.0+/3.x names used by the shared production body to the WGL table.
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

#include "tsuki_title_gpu.h"
#include "tsuki_title_gpu_gl.h"

struct Image
{
    int w = 0, h = 0;
    std::vector<uint8_t> bgra;
};

static bool LoadBmp32(const std::string &path, Image &img)
{
    std::ifstream f(path, std::ios::binary);
    if (!f) return false;
    std::vector<uint8_t> d((std::istreambuf_iterator<char>(f)), std::istreambuf_iterator<char>());
    if (d.size() < 54 || d[0] != 'B' || d[1] != 'M') return false;
    uint32_t off = *reinterpret_cast<const uint32_t *>(&d[10]);
    int32_t w = *reinterpret_cast<const int32_t *>(&d[18]);
    int32_t h = *reinterpret_cast<const int32_t *>(&d[22]);
    uint16_t bpp = *reinterpret_cast<const uint16_t *>(&d[28]);
    if (bpp != 32 || w <= 0 || h == 0) return false;
    bool topdown = h < 0;
    if (topdown) h = -h;
    const size_t stride = static_cast<size_t>(w) * 4;
    if (off + stride * h > d.size()) return false;
    img.w = w; img.h = h;
    img.bgra.resize(stride * h);
    for (int y = 0; y < h; ++y)
    {
        const size_t src = off + static_cast<size_t>(topdown ? y : (h - 1 - y)) * stride;
        std::memcpy(&img.bgra[static_cast<size_t>(y) * stride], &d[src], stride);
    }
    return true;
}

struct OpLine
{
    std::string type;
    std::string file;
    int v[16] = {0};
};

int main(int argc, char **argv)
{
    std::string ops_path, dir, out_path;
    for (int i = 1; i < argc; ++i)
    {
        if (!std::strcmp(argv[i], "--ops") && i + 1 < argc) ops_path = argv[++i];
        else if (!std::strcmp(argv[i], "--dir") && i + 1 < argc) dir = argv[++i];
        else if (!std::strcmp(argv[i], "--out") && i + 1 < argc) out_path = argv[++i];
    }
    if (ops_path.empty() || dir.empty()) { std::fprintf(stderr, "usage: --ops file --dir capturedir [--out json]\n"); return 2; }
    if (!dir.empty() && dir.back() != '\\' && dir.back() != '/') dir += "/";

    // ---- parse ops grouped by capture label ----
    std::map<std::string, std::vector<OpLine>> groups;
    std::map<std::string, std::string> bases;
    {
        std::ifstream f(ops_path);
        if (!f) { std::fprintf(stderr, "cannot open ops\n"); return 2; }
        std::string line;
        while (std::getline(f, line))
        {
            if (line.rfind("BASE=", 0) == 0) { continue; }
            const size_t eq = line.find('=');
            if (eq == std::string::npos) continue;
            const std::string key = line.substr(0, eq);
            const std::string val = line.substr(eq + 1);
            if (key == "BASE")
            {
                // BASE=t0.bmp ; group by trailing number
                bases[val] = val;
                continue;
            }
            if (key != "OP") continue;
            std::stringstream ss(val);
            std::string item;
            std::vector<std::string> parts;
            while (std::getline(ss, item, ',')) parts.push_back(item);
            if (parts.size() < 3) continue;
            OpLine op;
            op.file = parts[0];
            op.type = parts[1];
            const std::string label = parts[0].substr(0, parts[0].find('_'));
            if (op.type == "LAYER" && parts.size() >= 10)
            {
                for (int k = 0; k < 6; ++k) op.v[k] = std::atoi(parts[2 + k].c_str());
                groups[label].push_back(op);
            }
        }
    }
    // Re-read BASE lines (they were skipped above).
    {
        std::ifstream f(ops_path);
        std::string line;
        while (std::getline(f, line))
        {
            if (line.rfind("BASE=", 0) != 0) continue;
            const std::string val = line.substr(5);
            std::string label = val;
            const size_t dot = label.find('.');
            if (dot != std::string::npos) label = label.substr(0, dot);
            bases[label] = val;
        }
    }
    for (auto &b : bases) std::printf("BASE_LABEL=[%s] file=[%s]\n", b.first.c_str(), b.second.c_str());
    for (auto &g : groups) std::printf("GROUP_LABEL=[%s] ops=%u\n", g.first.c_str(), (unsigned)g.second.size());

    // ---- WGL ----
    WNDCLASSA wc = {};
    wc.style = CS_OWNDC;
    wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr);
    wc.lpszClassName = "R021TitleGpuHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R021TitleGpuHarness", "r021", WS_POPUP, 0, 0, 64, 64,
                                nullptr, nullptr, wc.hInstance, nullptr);
    if (!hwnd) { std::fprintf(stderr, "CreateWindow failed\n"); return 2; }
    HDC hdc = GetDC(hwnd);
    PIXELFORMATDESCRIPTOR pfd = {};
    pfd.nSize = sizeof(pfd); pfd.nVersion = 1;
    pfd.dwFlags = PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER;
    pfd.iPixelType = PFD_TYPE_RGBA; pfd.cColorBits = 32; pfd.cAlphaBits = 8; pfd.cDepthBits = 24;
    const int pf = ChoosePixelFormat(hdc, &pfd);
    if (!pf || !SetPixelFormat(hdc, pf, &pfd)) { std::fprintf(stderr, "pixel format failed\n"); return 2; }
    HGLRC ctx = wglCreateContext(hdc);
    if (!ctx || !wglMakeCurrent(hdc, ctx)) { std::fprintf(stderr, "wgl failed\n"); return 2; }
    LoadGL();
    std::printf("GL_VERSION=%s\nGL_RENDERER=%s\n", (const char *)glGetString(GL_VERSION),
                (const char *)glGetString(GL_RENDERER));

    TsukiTitleGpuGl::Renderer renderer;
    if (!renderer.EnsureResources())
    {
        std::fprintf(stderr, "production shader build failed: %s\n", renderer.last_error.c_str());
        return 3;
    }
    std::printf("programs_built=%d layer=%u petal=%u vao=%u uQuad=%d uOp=%d uSrc=%d uDest=%d\n",
                renderer.stats.programs_built, renderer.DebugProgram(false), renderer.DebugProgram(true),
                renderer.DebugVao(), glGetUniformLocation(renderer.DebugProgram(false), "uQuad"),
                glGetUniformLocation(renderer.DebugProgram(false), "uOp"),
                glGetUniformLocation(renderer.DebugProgram(false), "uSrc"),
                glGetUniformLocation(renderer.DebugProgram(false), "uDest"));

    {
        // Minimal pipeline self-test: one opaque 1x1 white copy at (0,0).
        Image white; white.w = 1; white.h = 1; white.bgra = {255, 255, 255, 255};
        TsukiTitleGpuGl::SourceView sv;
        sv.bits = white.bgra.data(); sv.pitch = 4; sv.x = 0; sv.y = 0; sv.w = 1; sv.h = 1;
        TsukiTitleGpuGl::GlOp op;
        op.src = &sv; op.dest_x = 0; op.dest_y = 0; op.w = 1; op.h = 1;
        op.type = 1; op.opacity = 255; op.clip_w = 1; op.clip_h = 1;
        std::vector<TsukiTitleGpuGl::GlOp> v{op};
        renderer.ResetSession();
        bool ok = renderer.Composite(v, 1280, 720, true);
        GLuint fbo = 0; glGenFramebuffers(1, &fbo);
        glBindFramebuffer(GL_FRAMEBUFFER, fbo);
        glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, renderer.SurfaceTexture(), 0);
        uint8_t px[4] = {0, 0, 0, 0};
        glReadPixels(0, 0, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, px);
        std::printf("SELFTEST ok=%d px=%02x%02x%02x%02x err=%04x\n", (int)ok, px[0], px[1], px[2], px[3],
                    (unsigned)glGetError());
        glBindFramebuffer(GL_FRAMEBUFFER, 0);
        glDeleteFramebuffers(1, &fbo);
    }

    std::ostringstream json;
    json << "{\n  \"gl_version\": \"" << (const char *)glGetString(GL_VERSION) << "\",\n";
    json << "  \"gl_renderer\": \"" << (const char *)glGetString(GL_RENDERER) << "\",\n";
    json << "  \"cases\": [\n";
    bool first_case = true;
    int total_diff = 0;
    for (auto &kv : groups)
    {
        const std::string &label = kv.first;
        auto bit = bases.find(label);
        Image ref;
        if (bit == bases.end() || !LoadBmp32(dir + bit->second, ref))
        {
            std::fprintf(stderr, "%s: missing CPU reference\n", label.c_str());
            continue;
        }
        std::vector<TsukiTitleGpuGl::SourceView> sources;
        std::vector<Image> images;
        std::vector<TsukiTitleGpuGl::GlOp> ops;
        sources.reserve(kv.second.size());
        images.reserve(kv.second.size());
        bool ok = true;
        for (const OpLine &o : kv.second)
        {
            Image img;
            if (!LoadBmp32(dir + o.file, img)) { std::fprintf(stderr, "cannot load %s\n", o.file.c_str()); ok = false; break; }
            images.push_back(std::move(img));
            TsukiTitleGpuGl::SourceView sv;
            sv.bits = images.back().bgra.data();
            sv.pitch = images.back().w * 4;
            sv.x = 0; sv.y = 0; sv.w = images.back().w; sv.h = images.back().h;
            sources.push_back(sv);
            TsukiTitleGpuGl::GlOp op;
            op.petal = false;
            op.src = &sources.back();
            op.dest_x = o.v[0]; op.dest_y = o.v[1];
            op.w = o.v[2]; op.h = o.v[3];
            op.type = o.v[4]; op.opacity = o.v[5];
            op.clip_x = 0; op.clip_y = 0; op.clip_w = o.v[2]; op.clip_h = o.v[3];
            ops.push_back(op);
        }
        if (!ok) continue;
        if (label == "t3500")
        {
            for (size_t k = 1; k <= ops.size(); ++k)
            {
                std::vector<TsukiTitleGpuGl::GlOp> pre(ops.begin(), ops.begin() + k);
                renderer.ResetSession();
                bool okp = renderer.Composite(pre, 1280, 720, true);
                GLuint f3 = 0; glGenFramebuffers(1, &f3);
                glBindFramebuffer(GL_FRAMEBUFFER, f3);
                glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, renderer.SurfaceTexture(), 0);
                uint8_t q3[4] = {0, 0, 0, 0};
                glReadPixels(0, 0, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, q3);
                std::printf("PREFIX %u ok=%d err=%s px=%02x%02x%02x%02x file=%s type=%d opa=%d op=%d,%d,%d,%d src00=%02x%02x%02x%02x\n", (unsigned)k,
                            (int)okp, renderer.last_error.c_str(), q3[0], q3[1], q3[2], q3[3], kv.second[k - 1].file.c_str(),
                            kv.second[k - 1].v[4], kv.second[k - 1].v[5],
                            kv.second[k - 1].v[0], kv.second[k - 1].v[1], kv.second[k - 1].v[2], kv.second[k - 1].v[3],
                            images[k - 1].bgra[0], images[k - 1].bgra[1], images[k - 1].bgra[2], images[k - 1].bgra[3]);
                glBindFramebuffer(GL_FRAMEBUFFER, 0);
                glDeleteFramebuffers(1, &f3);
            }
        }
        if (!kv.second.empty() && ops.size() > 1)
        {
            std::vector<TsukiTitleGpuGl::GlOp> one{ops[1]};
            renderer.ResetSession();
            bool ok2 = renderer.Composite(one, 1280, 720, true);
            GLuint f2 = 0; glGenFramebuffers(1, &f2);
            glBindFramebuffer(GL_FRAMEBUFFER, f2);
            glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, renderer.SurfaceTexture(), 0);
            uint8_t q2[4] = {0, 0, 0, 0};
            glReadPixels(0, 0, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, q2);
            std::printf("DBG %s single_op1 ok=%d px=%02x%02x%02x%02x\n", label.c_str(), (int)ok2, q2[0], q2[1], q2[2], q2[3]);
            glBindFramebuffer(GL_FRAMEBUFFER, 0);
            glDeleteFramebuffers(1, &f2);
        }
        if (!kv.second.empty())
        {
            const Image &im0 = images[0];
            std::printf("DBG %s first_src=%s %dx%d px0=%02x%02x%02x%02x op=(%d,%d,%d,%d,%d,%d)\n",
                        label.c_str(), kv.second[0].file.c_str(), im0.w, im0.h,
                        im0.bgra[0], im0.bgra[1], im0.bgra[2], im0.bgra[3],
                        kv.second[0].v[0], kv.second[0].v[1], kv.second[0].v[2],
                        kv.second[0].v[3], kv.second[0].v[4], kv.second[0].v[5]);
        }
        renderer.ResetSession();
        if (!renderer.Composite(ops, 1280, 720, true))
        {
            std::fprintf(stderr, "%s: composite failed: %s\n", label.c_str(), renderer.last_error.c_str());
            continue;
        }
        std::vector<uint8_t> gpu(static_cast<size_t>(1280) * 720 * 4);
        (void)0;
        glBindFramebuffer(GL_FRAMEBUFFER, 0);
        glBindFramebuffer(GL_READ_FRAMEBUFFER, 0);
        // read from the retained surface FBO
        GLuint fbo = 0;
        glGenFramebuffers(1, &fbo);
        glBindFramebuffer(GL_FRAMEBUFFER, fbo);
        glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, renderer.SurfaceTexture(), 0);
        glPixelStorei(GL_PACK_ALIGNMENT, 4);
        glReadPixels(0, 0, 1280, 720, GL_RGBA, GL_UNSIGNED_BYTE, gpu.data());
        std::printf("DBG %s readback px00=%02x%02x%02x%02x px_center=%02x%02x%02x%02x status=%04x err=%04x tex=%u\n",
                    label.c_str(), gpu[0], gpu[1], gpu[2], gpu[3],
                    gpu[(360 * 1280 + 640) * 4], gpu[(360 * 1280 + 640) * 4 + 1],
                    gpu[(360 * 1280 + 640) * 4 + 2], gpu[(360 * 1280 + 640) * 4 + 3],
                    (unsigned)glCheckFramebufferStatus(GL_FRAMEBUFFER), (unsigned)glGetError(),
                    (unsigned)renderer.SurfaceTexture());
        glBindFramebuffer(GL_FRAMEBUFFER, 0);
        glDeleteFramebuffers(1, &fbo);

        int diff = 0, maxd = 0, first_x = -1, first_y = -1;
        uint8_t first_cpu[4] = {0, 0, 0, 0}, first_gpu[4] = {0, 0, 0, 0};
        for (int y = 0; y < std::min(720, ref.h); ++y)
        {
            for (int x = 0; x < 1280; ++x)
            {
                const uint8_t *c = &ref.bgra[(static_cast<size_t>(y) * ref.w + x) * 4];
                // Surface row 0 is TVP screen y=0; the present shader flips it,
                // but the raw FBO read is bottom-up, so compare flipped.
                const uint8_t *g = &gpu[(static_cast<size_t>(y) * 1280 + x) * 4];
                bool d = false;
                for (int ch = 0; ch < 4; ++ch)
                {
                    const int cd = c[ch] - g[ch];
                    if (cd != 0) { d = true; if (std::abs(cd) > maxd) maxd = std::abs(cd); }
                }
                if (d)
                {
                    if (diff == 0) { first_x = x; first_y = y; std::memcpy(first_cpu, c, 4); std::memcpy(first_gpu, g, 4); }
                    ++diff;
                }
            }
        }
        total_diff += diff;
        json << (first_case ? "" : ",\n") << "    {\"label\":\"" << label << "\",\"ops\":" << ops.size()
             << ",\"diff_pixels\":" << diff << ",\"max_channel\":" << maxd
             << ",\"first_diff\":";
        if (first_x >= 0)
            json << "{\"x\":" << first_x << ",\"y\":" << first_y << ",\"cpu_bgra\":[" << (int)first_cpu[0] << ","
                 << (int)first_cpu[1] << "," << (int)first_cpu[2] << "," << (int)first_cpu[3] << "],\"gpu_bgra\":["
                 << (int)first_gpu[0] << "," << (int)first_gpu[1] << "," << (int)first_gpu[2] << "," << (int)first_gpu[3] << "]}";
        else json << "null";
        json << "}";
        first_case = false;
        std::printf("%s ops=%u diff=%d max=%d first=(%d,%d)\n", label.c_str(), (unsigned)ops.size(), diff, maxd, first_x, first_y);
        // save GPU raw for first diff inspection
        if (out_path.size())
        {
            std::ofstream rf(out_path + "." + label + ".gpu.raw", std::ios::binary);
            rf.write(reinterpret_cast<const char *>(gpu.data()), gpu.size());
        }
    }
    json << "\n  ],\n  \"total_diff_pixels\": " << total_diff << ",\n";
    json << "  \"draws\": " << renderer.stats.draws << ", \"uploads\": " << renderer.stats.uploads
         << ", \"upload_bytes\": " << renderer.stats.upload_bytes << ",\n";
    json << "  \"gl_errors\": " << renderer.stats.gl_errors << "\n}\n";
    std::printf("%s", json.str().c_str());
    if (out_path.size())
    {
        std::ofstream of(out_path);
        of << json.str();
    }
    renderer.Release();
    wglMakeCurrent(nullptr, nullptr);
    wglDeleteContext(ctx);
    ReleaseDC(hwnd, hdc);
    DestroyWindow(hwnd);
    return total_diff == 0 ? 0 : 4;
}