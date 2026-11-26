// R017 desktop GL node-atlas harness (test-only).
//
// Compiles the production plan/shader headers into a 32-bit Windows program,
// packs every case into one bounded integer atlas, reads it back once and
// writes the per-case BGRA bytes.  It exercises the same layout/format path as
// the Android backend; it is not an Android GLES or phone result.
//
// Build (mingw32):
//   g++ -O2 -std=c++17 -o r017_atlas_harness.exe r017_atlas_harness.cpp \
//       -lopengl32 -lgdi32 -luser32
//
// Usage:
//   r017_atlas_harness.exe --cases cases.txt --out outdir [--atlas 2048]

#include "tsuki_qlie_atlas_plan.h"
#include "tsuki_qlie_atlas_shader.h"

#include <windows.h>
#include <GL/gl.h>
#include <GL/glext.h>

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>

#ifndef APIENTRY
#define APIENTRY __stdcall
#endif

struct GLProcs
{
    PFNGLCREATESHADERPROC CreateShader = nullptr;
    PFNGLSHADERSOURCEPROC ShaderSource = nullptr;
    PFNGLCOMPILESHADERPROC CompileShader = nullptr;
    PFNGLGETSHADERIVPROC GetShaderiv = nullptr;
    PFNGLCREATEPROGRAMPROC CreateProgram = nullptr;
    PFNGLATTACHSHADERPROC AttachShader = nullptr;
    PFNGLLINKPROGRAMPROC LinkProgram = nullptr;
    PFNGLDELETESHADERPROC DeleteShader = nullptr;
    PFNGLGETPROGRAMIVPROC GetProgramiv = nullptr;
    PFNGLUSEPROGRAMPROC UseProgram = nullptr;
    PFNGLGETUNIFORMLOCATIONPROC GetUniformLocation = nullptr;
    PFNGLUNIFORM1IPROC Uniform1i = nullptr;
    PFNGLUNIFORM2FPROC Uniform2f = nullptr;
    PFNGLUNIFORM4IPROC Uniform4i = nullptr;
    PFNGLGENVERTEXARRAYSPROC GenVertexArrays = nullptr;
    PFNGLBINDVERTEXARRAYPROC BindVertexArray = nullptr;
    PFNGLGENFRAMEBUFFERSPROC GenFramebuffers = nullptr;
    PFNGLBINDFRAMEBUFFERPROC BindFramebuffer = nullptr;
    PFNGLDELETEFRAMEBUFFERSPROC DeleteFramebuffers = nullptr;
    PFNGLFRAMEBUFFERTEXTURE2DPROC FramebufferTexture2D = nullptr;
    PFNGLCHECKFRAMEBUFFERSTATUSPROC CheckFramebufferStatus = nullptr;
    PFNGLCLEARBUFFERUIVPROC ClearBufferuiv = nullptr;
    PFNGLACTIVETEXTUREPROC ActiveTexture = nullptr;

    void *Get(const char *name)
    {
        void *p = reinterpret_cast<void *>(wglGetProcAddress(name));
        if (!p) p = reinterpret_cast<void *>(GetProcAddress(GetModuleHandleA("opengl32.dll"), name));
        if (!p)
        {
            std::fprintf(stderr, "missing GL entry %s\n", name);
            std::exit(2);
        }
        return p;
    }

    void Load()
    {
        CreateShader = (PFNGLCREATESHADERPROC)Get("glCreateShader");
        ShaderSource = (PFNGLSHADERSOURCEPROC)Get("glShaderSource");
        CompileShader = (PFNGLCOMPILESHADERPROC)Get("glCompileShader");
        GetShaderiv = (PFNGLGETSHADERIVPROC)Get("glGetShaderiv");
        CreateProgram = (PFNGLCREATEPROGRAMPROC)Get("glCreateProgram");
        AttachShader = (PFNGLATTACHSHADERPROC)Get("glAttachShader");
        LinkProgram = (PFNGLLINKPROGRAMPROC)Get("glLinkProgram");
        DeleteShader = (PFNGLDELETESHADERPROC)Get("glDeleteShader");
        GetProgramiv = (PFNGLGETPROGRAMIVPROC)Get("glGetProgramiv");
        UseProgram = (PFNGLUSEPROGRAMPROC)Get("glUseProgram");
        GetUniformLocation = (PFNGLGETUNIFORMLOCATIONPROC)Get("glGetUniformLocation");
        Uniform1i = (PFNGLUNIFORM1IPROC)Get("glUniform1i");
        Uniform2f = (PFNGLUNIFORM2FPROC)Get("glUniform2f");
        Uniform4i = (PFNGLUNIFORM4IPROC)Get("glUniform4i");
        GenVertexArrays = (PFNGLGENVERTEXARRAYSPROC)Get("glGenVertexArrays");
        BindVertexArray = (PFNGLBINDVERTEXARRAYPROC)Get("glBindVertexArray");
        GenFramebuffers = (PFNGLGENFRAMEBUFFERSPROC)Get("glGenFramebuffers");
        BindFramebuffer = (PFNGLBINDFRAMEBUFFERPROC)Get("glBindFramebuffer");
        DeleteFramebuffers = (PFNGLDELETEFRAMEBUFFERSPROC)Get("glDeleteFramebuffers");
        FramebufferTexture2D = (PFNGLFRAMEBUFFERTEXTURE2DPROC)Get("glFramebufferTexture2D");
        CheckFramebufferStatus = (PFNGLCHECKFRAMEBUFFERSTATUSPROC)Get("glCheckFramebufferStatus");
        ClearBufferuiv = (PFNGLCLEARBUFFERUIVPROC)Get("glClearBufferuiv");
        ActiveTexture = (PFNGLACTIVETEXTUREPROC)Get("glActiveTexture");
    }
};

static GLProcs gp;

struct Case
{
    std::string name;
    int mode = 0;
    std::string src;
    int dw = 0, dh = 0;
    int rect[4] = {0, 0, 0, 0};
    double mat[6] = {1, 0, 0, 1, 0, 0};
    double xy[8] = {0, 0, 0, 0, 0, 0, 0, 0};
};

static bool ReadFileBytes(const std::string &path, std::vector<uint8_t> &out)
{
    std::ifstream f(path, std::ios::binary);
    if (!f) return false;
    f.seekg(0, std::ios::end);
    const std::streamoff n = f.tellg();
    f.seekg(0, std::ios::beg);
    out.resize(static_cast<size_t>(n));
    f.read(reinterpret_cast<char *>(out.data()), n);
    return f.good() || f.eof();
}

static std::vector<std::string> Split(const std::string &text, char sep)
{
    std::vector<std::string> out;
    std::string cur;
    std::istringstream ss(text);
    while (std::getline(ss, cur, sep)) out.push_back(cur);
    return out;
}

static bool ParseCaseLine(const std::string &line, Case &c)
{
    const std::vector<std::string> p = Split(line, '|');
    if (p.size() != 8) return false;
    c.name = p[0];
    c.mode = std::atoi(p[1].c_str());
    c.src = p[2];
    c.dw = std::atoi(p[3].c_str());
    c.dh = std::atoi(p[4].c_str());
    {
        const std::vector<std::string> v = Split(p[5], ',');
        if (v.size() != 4) return false;
        for (int i = 0; i < 4; ++i) c.rect[i] = std::atoi(v[i].c_str());
    }
    {
        const std::vector<std::string> v = Split(p[6], ',');
        if (v.size() != 6) return false;
        for (int i = 0; i < 6; ++i) c.mat[i] = std::atof(v[i].c_str());
    }
    {
        const std::vector<std::string> v = Split(p[7], ',');
        if (v.size() != 8) return false;
        for (int i = 0; i < 8; ++i) c.xy[i] = std::atof(v[i].c_str());
    }
    return true;
}

static GLuint Compile(GLenum type, const std::string &source)
{
    GLuint sh = gp.CreateShader(type);
    const char *s = source.c_str();
    gp.ShaderSource(sh, 1, &s, nullptr);
    gp.CompileShader(sh);
    GLint ok = 0;
    gp.GetShaderiv(sh, GL_COMPILE_STATUS, &ok);
    if (!ok)
    {
        std::fprintf(stderr, "shader compile failed\n");
        std::exit(3);
    }
    return sh;
}

int main(int argc, char **argv)
{
    std::string cases_path, out_dir;
    int atlas_w = 2048;
    for (int i = 1; i < argc; ++i)
    {
        if (!std::strcmp(argv[i], "--cases") && i + 1 < argc) cases_path = argv[++i];
        else if (!std::strcmp(argv[i], "--out") && i + 1 < argc) out_dir = argv[++i];
        else if (!std::strcmp(argv[i], "--atlas") && i + 1 < argc) atlas_w = std::atoi(argv[++i]);
    }
    if (cases_path.empty() || out_dir.empty())
    {
        std::fprintf(stderr, "usage: --cases cases.txt --out outdir [--atlas N]\n");
        return 2;
    }

    std::ifstream cf(cases_path);
    if (!cf) { std::fprintf(stderr, "cannot open cases\n"); return 2; }
    std::vector<Case> cases;
    std::string line;
    while (std::getline(cf, line))
    {
        if (line.empty() || line[0] == '#') continue;
        Case c;
        if (!ParseCaseLine(line, c)) { std::fprintf(stderr, "bad case line: %s\n", line.c_str()); return 2; }
        cases.push_back(c);
    }
    if (cases.empty()) { std::fprintf(stderr, "no cases\n"); return 2; }

    // ---- win32 + WGL ----
    WNDCLASSA wc = {};
    wc.style = CS_OWNDC;
    wc.lpfnWndProc = DefWindowProcA;
    wc.hInstance = GetModuleHandleA(nullptr);
    wc.lpszClassName = "R017AtlasHarness";
    RegisterClassA(&wc);
    HWND hwnd = CreateWindowExA(0, "R017AtlasHarness", "r017", WS_POPUP, 0, 0, 64, 64, nullptr, nullptr,
                                wc.hInstance, nullptr);
    if (!hwnd) { std::fprintf(stderr, "CreateWindow failed\n"); return 2; }
    HDC hdc = GetDC(hwnd);
    PIXELFORMATDESCRIPTOR pfd = {};
    pfd.nSize = sizeof(pfd);
    pfd.nVersion = 1;
    pfd.dwFlags = PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER;
    pfd.iPixelType = PFD_TYPE_RGBA;
    pfd.cColorBits = 32;
    pfd.cAlphaBits = 8;
    pfd.cDepthBits = 24;
    const int pf = ChoosePixelFormat(hdc, &pfd);
    if (!pf || !SetPixelFormat(hdc, pf, &pfd)) { std::fprintf(stderr, "pixel format failed\n"); return 2; }
    HGLRC ctx = wglCreateContext(hdc);
    if (!ctx || !wglMakeCurrent(hdc, ctx)) { std::fprintf(stderr, "wgl context failed\n"); return 2; }
    gp.Load();

    const std::string vs_source = std::string(kTsukiQlieAtlasDesktopHeader) + kTsukiQlieAtlasVertexBody;
    const std::string fs_source = std::string(kTsukiQlieAtlasDesktopHeader) + kTsukiQlieAtlasFragmentBody;
    GLuint vs = Compile(GL_VERTEX_SHADER, vs_source);
    GLuint fs = Compile(GL_FRAGMENT_SHADER, fs_source);
    GLuint program = gp.CreateProgram();
    gp.AttachShader(program, vs);
    gp.AttachShader(program, fs);
    gp.LinkProgram(program);
    GLint linked = 0;
    gp.GetProgramiv(program, GL_LINK_STATUS, &linked);
    if (!linked) { std::fprintf(stderr, "program link failed\n"); return 3; }
    const GLint u_atlas = gp.GetUniformLocation(program, "uAtlas");
    const GLint u_rect = gp.GetUniformLocation(program, "uRect");
    const GLint u_clip = gp.GetUniformLocation(program, "uClip");
    const GLint u_plan_row = gp.GetUniformLocation(program, "uPlanRow");
    const GLint u_mode = gp.GetUniformLocation(program, "uMode");
    const GLint u_src = gp.GetUniformLocation(program, "uSrc");
    const GLint u_plan = gp.GetUniformLocation(program, "uPlan");

    GLuint vao = 0;
    gp.GenVertexArrays(1, &vao);
    gp.BindVertexArray(vao);

    // ---- pack ----
    std::vector<int> px(cases.size(), -1), py(cases.size(), -1);
    int cur_x = 0, cur_y = 0, shelf = 0;
    for (size_t i = 0; i < cases.size(); ++i)
    {
        const int w = cases[i].dw, h = cases[i].dh;
        if (w <= 0 || h <= 0 || w > atlas_w) { std::fprintf(stderr, "bad dims %s\n", cases[i].name.c_str()); return 2; }
        if (cur_x + w > atlas_w) { cur_x = 0; cur_y += shelf; shelf = 0; }
        px[i] = cur_x; py[i] = cur_y; cur_x += w;
        if (h > shelf) shelf = h;
    }
    const int used_h = cur_y + shelf;
    int atlas_h = 1;
    while (atlas_h < used_h) atlas_h <<= 1;

    // ---- plans ----
    int total_rows = 0;
    for (const Case &c : cases) total_rows += c.dh;
    std::vector<uint32_t> plan(static_cast<size_t>(TsukiQlieAtlas::kPlanTexWidth) * total_rows * 4, 0);
    std::vector<int> plan_row(cases.size(), -1);
    int row_cursor = 0;
    std::vector<TsukiQlieAtlas::AffineRow> affine_rows;
    std::vector<TsukiQlieAtlas::ProjRow> proj_rows;
    for (size_t i = 0; i < cases.size(); ++i)
    {
        const Case &c = cases[i];
        plan_row[i] = row_cursor;
        if (c.mode == 1)
        {
            if (!TsukiQlieAtlas::BuildProjPlan(c.dw, c.dh, c.rect[0], c.rect[1], c.rect[2], c.rect[3],
                                              c.xy, proj_rows))
            { std::fprintf(stderr, "proj plan failed %s\n", c.name.c_str()); return 3; }
            for (int y = 0; y < c.dh; ++y)
            {
                const TsukiQlieAtlas::ProjRow &r = proj_rows[static_cast<size_t>(y)];
                uint32_t *d = plan.data() + (static_cast<size_t>(plan_row[i] + y) * TsukiQlieAtlas::kPlanTexWidth) * 4;
                d[0] = (uint32_t)r.l1; d[1] = (uint32_t)r.r1; d[2] = (uint32_t)r.l2; d[3] = (uint32_t)r.r2;
                d[4] = (uint32_t)((uint64_t)r.u1 >> 32); d[5] = (uint32_t)r.u1;
                d[6] = (uint32_t)((uint64_t)r.v1 >> 32); d[7] = (uint32_t)r.v1;
                d[8] = (uint32_t)((uint64_t)r.du1 >> 32); d[9] = (uint32_t)r.du1;
                d[10] = (uint32_t)((uint64_t)r.dv1 >> 32); d[11] = (uint32_t)r.dv1;
                d[12] = (uint32_t)((uint64_t)r.u2 >> 32); d[13] = (uint32_t)r.u2;
                d[14] = (uint32_t)((uint64_t)r.v2 >> 32); d[15] = (uint32_t)r.v2;
                d[16] = (uint32_t)((uint64_t)r.du2 >> 32); d[17] = (uint32_t)r.du2;
                d[18] = (uint32_t)((uint64_t)r.dv2 >> 32); d[19] = (uint32_t)r.dv2;
            }
        }
        else
        {
            if (!TsukiQlieAtlas::BuildAffinePlan(c.dw, c.dh, c.rect[0], c.rect[1], c.rect[2], c.rect[3],
                                                c.mat[0], c.mat[1], c.mat[2], c.mat[3], c.mat[4], c.mat[5],
                                                affine_rows))
            { std::fprintf(stderr, "affine plan failed %s\n", c.name.c_str()); return 3; }
            for (int y = 0; y < c.dh; ++y)
            {
                const TsukiQlieAtlas::AffineRow &r = affine_rows[static_cast<size_t>(y)];
                uint32_t *d = plan.data() + (static_cast<size_t>(plan_row[i] + y) * TsukiQlieAtlas::kPlanTexWidth) * 4;
                d[0] = (uint32_t)r.x0; d[1] = (uint32_t)r.x1; d[2] = (uint32_t)r.c0; d[3] = (uint32_t)r.c1;
                d[4] = (uint32_t)r.sx0; d[5] = (uint32_t)r.sy0; d[6] = (uint32_t)r.sxs; d[7] = (uint32_t)r.sys;
            }
        }
        row_cursor += c.dh;
    }

    // ---- GL objects ----
    GLuint plan_tex = 0;
    glGenTextures(1, &plan_tex);
    glBindTexture(GL_TEXTURE_2D, plan_tex);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
    glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA32UI, TsukiQlieAtlas::kPlanTexWidth, total_rows, 0,
                 GL_RGBA_INTEGER, GL_UNSIGNED_INT, plan.data());

    GLuint atlas_tex = 0, atlas_fbo = 0;
    glGenTextures(1, &atlas_tex);
    glBindTexture(GL_TEXTURE_2D, atlas_tex);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8UI, atlas_w, atlas_h, 0, GL_RGBA_INTEGER, GL_UNSIGNED_BYTE, nullptr);
    gp.GenFramebuffers(1, &atlas_fbo);
    gp.BindFramebuffer(GL_FRAMEBUFFER, atlas_fbo);
    gp.FramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, atlas_tex, 0);
    if (gp.CheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE)
    { std::fprintf(stderr, "integer FBO incomplete\n"); return 3; }

    // source textures keyed by path
    std::vector<std::string> source_paths;
    std::vector<GLuint> source_tex;
    std::vector<std::vector<uint8_t>> source_raw;
    std::vector<int> source_w, source_h;
    std::vector<int> case_src(cases.size(), -1);
    for (size_t i = 0; i < cases.size(); ++i)
    {
        int found = -1;
        for (size_t s = 0; s < source_paths.size(); ++s)
            if (source_paths[s] == cases[i].src) { found = (int)s; break; }
        if (found < 0)
        {
            std::vector<uint8_t> raw;
            if (!ReadFileBytes(cases[i].src, raw)) { std::fprintf(stderr, "cannot read %s\n", cases[i].src.c_str()); return 2; }
            if (raw.size() < 16 || std::memcmp(raw.data(), "R17RAW1 ", 8) != 0)
            { std::fprintf(stderr, "bad raw header %s\n", cases[i].src.c_str()); return 2; }
            int w = 0, h = 0;
            std::sscanf(reinterpret_cast<const char *>(raw.data() + 8), "%d %d", &w, &h);
            const char *nl = reinterpret_cast<const char *>(std::memchr(raw.data(), '\n', raw.size()));
            const size_t off = nl ? (size_t)(nl - reinterpret_cast<const char *>(raw.data()) + 1) : 0;
            if (off == 0 || raw.size() - off < (size_t)w * h * 4)
            { std::fprintf(stderr, "bad raw payload %s\n", cases[i].src.c_str()); return 2; }
            GLuint tex = 0;
            glGenTextures(1, &tex);
            glBindTexture(GL_TEXTURE_2D, tex);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
            glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
            glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
            glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8UI, w, h, 0, GL_RGBA_INTEGER, GL_UNSIGNED_BYTE,
                         raw.data() + off);
            found = (int)source_paths.size();
            source_paths.push_back(cases[i].src);
            source_tex.push_back(tex);
            source_w.push_back(w);
            source_h.push_back(h);
            std::vector<uint8_t> packed(raw.begin() + off, raw.begin() + off + (size_t)w * h * 4);
            source_raw.push_back(std::move(packed));
        }
        case_src[i] = found;
    }

    // ---- plan reference raster (same plan + CPU sampling) ----
    {
        std::ofstream pd(out_dir + "/plan-dump.txt");
        for (size_t i = 0; i < cases.size(); ++i)
        {
            const Case &c = cases[i];
            if (c.mode == 1) continue;
            std::vector<TsukiQlieAtlas::AffineRow> rows;
            TsukiQlieAtlas::BuildAffinePlan(c.dw, c.dh, c.rect[0], c.rect[1], c.rect[2], c.rect[3],
                                            c.mat[0], c.mat[1], c.mat[2], c.mat[3], c.mat[4], c.mat[5],
                                            rows);
            pd << c.name << " rows=" << c.dh << "\n";
            for (int y = 0; y < std::min(3, c.dh); ++y)
            {
                const auto &r = rows[y];
                pd << " y=" << y << " x0=" << r.x0 << " x1=" << r.x1 << " c0=" << r.c0
                   << " c1=" << r.c1 << " sx0=" << r.sx0 << " sy0=" << r.sy0
                   << " sxs=" << r.sxs << " sys=" << r.sys << "\n";
            }
        }
    }
    for (size_t i = 0; i < cases.size(); ++i)
    {
        const Case &c = cases[i];
        const std::vector<uint8_t> &rawness = source_raw[case_src[i]];
        const uint32_t *src_px = reinterpret_cast<const uint32_t *>(rawness.data());
        std::vector<uint8_t> ref((size_t)c.dw * c.dh * 4);
        if (c.mode == 1)
        {
            std::vector<TsukiQlieAtlas::ProjRow> rows;
            TsukiQlieAtlas::BuildProjPlan(c.dw, c.dh, c.rect[0], c.rect[1], c.rect[2], c.rect[3], c.xy, rows);
            TsukiQlieAtlas::RasterProjCpu(rows.data(), c.dh, src_px, source_w[case_src[i]],
                                          source_w[case_src[i]], source_h[case_src[i]],
                                          ref.data(), c.dw * 4, c.dw);
        }
        else
        {
            std::vector<TsukiQlieAtlas::AffineRow> rows;
            TsukiQlieAtlas::BuildAffinePlan(c.dw, c.dh, c.rect[0], c.rect[1], c.rect[2], c.rect[3],
                                            c.mat[0], c.mat[1], c.mat[2], c.mat[3], c.mat[4], c.mat[5],
                                            rows);
            TsukiQlieAtlas::RasterAffineCpu(rows.data(), c.dh, src_px, source_w[case_src[i]],
                                            c.rect[0], c.rect[1], c.rect[0] + c.rect[2],
                                            c.rect[1] + c.rect[3], ref.data(), c.dw * 4, c.dw);
        }
        std::ofstream rf(out_dir + "/" + c.name + ".plan.raw", std::ios::binary);
        rf.write(reinterpret_cast<const char *>(ref.data()), ref.size());
    }

    // ---- draw ----
    gp.BindFramebuffer(GL_FRAMEBUFFER, atlas_fbo);
    glViewport(0, 0, atlas_w, atlas_h);
    glDisable(GL_BLEND);
    glDisable(GL_DEPTH_TEST);
    glDisable(GL_CULL_FACE);
    glColorMask(GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
    glDisable(GL_SCISSOR_TEST);
    const GLuint zero[4] = {0, 0, 0, 0};
    glClearColor(0, 0, 0, 0);
    glClear(GL_COLOR_BUFFER_BIT);
    (void)zero;

    gp.UseProgram(program);
    gp.ActiveTexture(GL_TEXTURE1);
    glBindTexture(GL_TEXTURE_2D, plan_tex);
    gp.Uniform1i(u_plan, 1);
    gp.ActiveTexture(GL_TEXTURE0);
    gp.Uniform1i(u_src, 0);
    gp.Uniform2f(u_atlas, (float)atlas_w, (float)atlas_h);
    for (size_t i = 0; i < cases.size(); ++i)
    {
        const Case &c = cases[i];
        gp.Uniform4i(u_rect, px[i], py[i], c.dw, c.dh);
        gp.Uniform1i(u_plan_row, plan_row[i]);
        gp.Uniform1i(u_mode, c.mode);
        gp.Uniform4i(u_clip, c.rect[0], c.rect[1], c.rect[0] + c.rect[2], c.rect[1] + c.rect[3]);
        glBindTexture(GL_TEXTURE_2D, source_tex[case_src[i]]);
        glDrawArrays(GL_TRIANGLES, 0, 6);
    }
    glFinish();

    std::vector<uint8_t> readback((size_t)atlas_w * used_h * 4);
    gp.BindFramebuffer(GL_FRAMEBUFFER, atlas_fbo);
    glPixelStorei(GL_PACK_ALIGNMENT, 1);
    glPixelStorei(GL_PACK_ROW_LENGTH, 0);
    glReadPixels(0, atlas_h - used_h, atlas_w, used_h, GL_RGBA_INTEGER, GL_UNSIGNED_BYTE, readback.data());

    // ---- scatter ----
    for (size_t i = 0; i < cases.size(); ++i)
    {
        const Case &c = cases[i];
        std::vector<uint8_t> out((size_t)c.dw * c.dh * 4);
        for (int j = 0; j < c.dh; ++j)
        {
            const int src_row = used_h - 1 - (py[i] + j);
            const uint8_t *s = readback.data() + ((size_t)src_row * atlas_w + px[i]) * 4;
            uint8_t *d = out.data() + (size_t)j * c.dw * 4;
            for (int x = 0; x < c.dw; ++x)
            {
                d[x * 4 + 0] = s[x * 4 + 2];
                d[x * 4 + 1] = s[x * 4 + 1];
                d[x * 4 + 2] = s[x * 4 + 0];
                d[x * 4 + 3] = s[x * 4 + 3];
            }
        }
        const std::string path = out_dir + "/" + c.name + ".raw";
        std::ofstream of(path, std::ios::binary);
        of.write(reinterpret_cast<const char *>(out.data()), out.size());
    }

    std::ostringstream stats;
    stats << "{\n";
    stats << "  \"cases\": " << cases.size() << ",\n";
    stats << "  \"atlas_w\": " << atlas_w << ",\n";
    stats << "  \"atlas_h\": " << atlas_h << ",\n";
    stats << "  \"used_h\": " << used_h << ",\n";
    stats << "  \"draws\": " << cases.size() << ",\n";
    stats << "  \"readback_bytes\": " << (size_t)atlas_w * used_h * 4 << ",\n";
    stats << "  \"plan_upload_bytes\": " << (size_t)TsukiQlieAtlas::kPlanTexWidth * total_rows * 16 << ",\n";
    stats << "  \"sources\": " << source_paths.size() << "\n";
    stats << "}\n";
    std::ofstream sf(out_dir + "/harness-stats.json");
    sf << stats.str();

    std::printf("%s", stats.str().c_str());
    wglMakeCurrent(nullptr, nullptr);
    wglDeleteContext(ctx);
    ReleaseDC(hwnd, hdc);
    DestroyWindow(hwnd);
    return 0;
}