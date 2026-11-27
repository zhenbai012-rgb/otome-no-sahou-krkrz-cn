// R022 G1 op-level verifier: runs the production per-op GL compositor
// (tsuki_title_gpu_gl.h, unchanged) on real engine source textures and compares
// against the real engine CPU oracle saved by the TJS fixture.
// Build (mingw32):
//   g++ -O2 -std=c++17 -DTSUKI_TITLE_GL_DESKTOP -o r022_op_harness.exe \
//       r022_op_harness.cpp -ID:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual \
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

#include "tsuki_title_gpu.h"
#include "tsuki_title_gpu_gl.h"

struct Image { int w=0,h=0; std::vector<uint8_t> bgra; };
static bool LoadBmp32(const std::string &path, Image &img)
{
    std::ifstream f(path, std::ios::binary);
    if (!f) return false;
    std::vector<uint8_t> d((std::istreambuf_iterator<char>(f)), std::istreambuf_iterator<char>());
    if (d.size() < 54 || d[0]!='B' || d[1]!='M') return false;
    uint32_t off=*reinterpret_cast<const uint32_t*>(&d[10]);
    int32_t w=*reinterpret_cast<const int32_t*>(&d[18]), h=*reinterpret_cast<const int32_t*>(&d[22]);
    uint16_t bpp=*reinterpret_cast<const uint16_t*>(&d[28]);
    if (bpp!=32 || w<=0 || h==0) return false;
    bool td=h<0; if(td) h=-h;
    size_t stride=(size_t)w*4;
    if (off+stride*(size_t)h>d.size()) return false;
    img.w=w; img.h=h; img.bgra.resize(stride*(size_t)h);
    for (int y=0;y<h;++y)
        std::memcpy(&img.bgra[(size_t)y*stride], &d[off+(size_t)(td?y:(h-1-y))*stride], stride);
    return true;
}

static const int W=200, H=160;

int main(int argc, char **argv)
{
    std::string dir = "D:/Projects/tsuki-otome/.local/r022-oracle/cap/";
    std::string outdir = "D:/Projects/tsuki-otome/.local/r022-oracle/gpu/";
    for (int i=1;i<argc;++i)
    {
        if (!std::strcmp(argv[i],"--dir") && i+1<argc) dir=argv[++i];
        else if (!std::strcmp(argv[i],"--out") && i+1<argc) outdir=argv[++i];
    }
    if (!dir.empty() && dir.back()!='/' && dir.back()!='\\') dir += "/";
    if (!outdir.empty() && outdir.back()!='/' && outdir.back()!='\\') outdir += "/";
    Image src;
    if (!LoadBmp32(dir+"petalsrc0.bmp", src)) { std::fprintf(stderr,"no source bmp\n"); return 2; }
    std::printf("SRC %dx%d\n", src.w, src.h);
    double offx = 0.0, offy = 0.0;
    if (const char *e = std::getenv("R022_OFF_X")) offx = std::atof(e);
    if (const char *e = std::getenv("R022_OFF_Y")) offy = std::atof(e);

    WNDCLASSA wc={}; wc.style=CS_OWNDC; wc.lpfnWndProc=DefWindowProcA;
    wc.hInstance=GetModuleHandleA(nullptr); wc.lpszClassName="R022OpHarness";
    RegisterClassA(&wc);
    HWND hwnd=CreateWindowExA(0,"R022OpHarness","r022",WS_POPUP,0,0,64,64,nullptr,nullptr,wc.hInstance,nullptr);
    if (!hwnd) { std::fprintf(stderr,"window failed\n"); return 2; }
    HDC hdc=GetDC(hwnd);
    PIXELFORMATDESCRIPTOR pfd={}; pfd.nSize=sizeof(pfd); pfd.nVersion=1;
    pfd.dwFlags=PFD_DRAW_TO_WINDOW|PFD_SUPPORT_OPENGL|PFD_DOUBLEBUFFER;
    pfd.iPixelType=PFD_TYPE_RGBA; pfd.cColorBits=32; pfd.cAlphaBits=8; pfd.cDepthBits=24;
    int pf=ChoosePixelFormat(hdc,&pfd);
    if (!pf || !SetPixelFormat(hdc,pf,&pfd)) { std::fprintf(stderr,"pf failed\n"); return 2; }
    HGLRC ctx=wglCreateContext(hdc);
    if (!ctx || !wglMakeCurrent(hdc,ctx)) { std::fprintf(stderr,"wgl failed\n"); return 2; }
    LoadGL();

    TsukiTitleGpuGl::Renderer r;
    if (!r.EnsureResources()) { std::fprintf(stderr,"shader build failed: %s\n", r.last_error.c_str()); return 3; }
    std::printf("GL %s | %s | programs=%d\n", (const char*)glGetString(GL_VERSION),
                (const char*)glGetString(GL_RENDERER), r.stats.programs_built);

    struct Case { const char *name; bool petal; int type, opacity; int dx,dy,dw,dh; double m[6]; };
    // c4: TJS affineCopy(0.8,0.2,-0.15,0.9,40,30) into a 120x110 node, then alpha composite at (30,20).
    Case cases[] = {
        {"c1_copy",    false, 1, 255, 30,20, 79,66, {1,0,0,1,0,0}},
        {"c2_alpha255",false, 2, 255, 30,20, 79,66, {1,0,0,1,0,0}},
        {"c3_alpha128",false, 2, 128, 30,20, 79,66, {1,0,0,1,0,0}},
        {"c4_affine",  true,  2, 255, 30,20,120,110, {0.8,0.2,-0.15,0.9,40+offx,30+offy}},
        {"c5_add",     false, 3, 255, 30,20, 79,66, {1,0,0,1,0,0}},
        {"c6_mul",     false, 5, 255, 30,20, 79,66, {1,0,0,1,0,0}},
        {"c7_screen",  false,11, 255, 30,20, 79,66, {1,0,0,1,0,0}},
    };
    TsukiTitleGpuGl::SourceView sv;
    sv.bits=src.bgra.data(); sv.pitch=src.w*4; sv.x=0; sv.y=0; sv.w=src.w; sv.h=src.h;
    // CPU oracle destination starts as fillRect(0,0,W,H,0xff203040).
    Image fill; fill.w=W; fill.h=H; fill.bgra.resize((size_t)W*H*4);
    for (int i=0;i<W*H;++i){ fill.bgra[(size_t)i*4+0]=64; fill.bgra[(size_t)i*4+1]=48; fill.bgra[(size_t)i*4+2]=32; fill.bgra[(size_t)i*4+3]=255; }
    TsukiTitleGpuGl::SourceView fill_sv; fill_sv.bits=fill.bgra.data(); fill_sv.pitch=W*4; fill_sv.x=0; fill_sv.y=0; fill_sv.w=W; fill_sv.h=H;
    int failures=0;
    for (const Case &c : cases)
    {
        TsukiTitleGpuGl::GlOp op;
        op.petal=c.petal; op.src=&sv;
        op.dest_x=c.dx; op.dest_y=c.dy; op.w=c.dw; op.h=c.dh;
        op.type=c.type; op.opacity=c.opacity;
        op.clip_x=0; op.clip_y=0; op.clip_w=src.w; op.clip_h=src.h;
        std::vector<TsukiTitleGpuGl::AffineRow> rows;
        int32_t sxstep=0, systep=0;
        if (c.petal)
        {
            if (!TsukiTitleGpu::BuildAffinePlan(c.dw,c.dh,0,0,src.w,src.h,
                 c.m[0],c.m[1],c.m[2],c.m[3],c.m[4],c.m[5],rows,sxstep,systep))
            { std::printf("%s PLAN_FAIL\n", c.name); failures++; continue; }
            op.rows=&rows;
        }
        TsukiTitleGpuGl::GlOp fill_op; fill_op.petal=false; fill_op.src=&fill_sv; fill_op.dest_x=0; fill_op.dest_y=0; fill_op.w=W; fill_op.h=H; fill_op.type=1; fill_op.opacity=255; fill_op.clip_x=0; fill_op.clip_y=0; fill_op.clip_w=W; fill_op.clip_h=H;
        std::vector<TsukiTitleGpuGl::GlOp> ops{fill_op, op};
        r.ResetSession();
        bool ok=r.Composite(ops,W,H,true);
        uint8_t *raw=(uint8_t*)std::malloc((size_t)W*H*4);
        GLuint fbo=0; glGenFramebuffers(1,&fbo);
        glBindFramebuffer(GL_FRAMEBUFFER,fbo);
        glFramebufferTexture2D(GL_FRAMEBUFFER,GL_COLOR_ATTACHMENT0,GL_TEXTURE_2D,r.SurfaceTexture(),0);
        glReadPixels(0,0,W,H,GL_RGBA,GL_UNSIGNED_BYTE,raw);
        std::string p=outdir+c.name+".rgba";
        FILE *fp=std::fopen(p.c_str(),"wb");
        // Force alpha 255: the CPU oracle is an opaque layer whose BMP export is opaque.
        for (int i=0;i<W*H;++i) raw[(size_t)i*4+3]=255;
        if (fp) { std::fwrite(raw,1,(size_t)W*H*4,fp); std::fclose(fp); }
        std::free(raw);
        glBindFramebuffer(GL_FRAMEBUFFER,0);
        glDeleteFramebuffers(1,&fbo);
        std::printf("%s ok=%d draws=%d err=%d\n", c.name,(int)ok,r.stats.draws,r.stats.gl_errors);
        if (!ok) failures++;
    }
    r.Release();
    wglMakeCurrent(nullptr,nullptr); wglDeleteContext(ctx); ReleaseDC(hwnd,hdc); DestroyWindow(hwnd);
    return failures ? 4 : 0;
}

