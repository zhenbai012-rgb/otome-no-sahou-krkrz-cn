// R021 shared GL body for the title P_Sakura direct-GPU path.
//
// This file contains the production GLSL and the production per-op compositor.
// It is compiled verbatim into the Android GLES backend (SDLOGLDrawDevice.cpp)
// and into the desktop WGL verification harness; only the GLSL #version header
// and the way the GL entry points are resolved differ (the harness #defines
// the GL 2.0+ names to its WGL procedure table before including this header).
//
// Format contract (single, consistent set):
//   * surface / scratch / source textures are GL_RGBA8 (normalised) so that
//     the same surface texture can be presented with linear filtering;
//   * every fetch converts to integer with round(v*255), all blend arithmetic
//     is the exact TVP uint32 arithmetic, and the write converts back with
//     u/255.0, which the fixed-function unorm8 conversion stores bit-exactly;
//   * the affine plan is an integer GL_RGBA32UI texture (usampler2D).
// No glFinish / glReadPixels is used by the normal frame path.
#pragma once

#include "tsuki_title_gpu.h"

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <cstring>
#include <string>
#include <vector>

namespace TsukiTitleGpuGl
{
using TsukiTitleGpu::AffineRow;

static const char *kGlesHeader = "#version 300 es\n";
static const char *kDesktopHeader = "#version 330 core\n";

static const char *kVertexBody = R"GLSL(
precision highp float;
uniform vec4 uQuad; // left, screen-bottom, right, screen-top in NDC
void main(){
  int id = gl_VertexID;
  bool right = (id == 1 || id == 2 || id == 4);
  bool top   = (id == 2 || id == 4 || id == 5);
  float x = right ? uQuad.z : uQuad.x;
  float y = top   ? uQuad.w : uQuad.y;
  gl_Position = vec4(x, y, 0.0, 1.0);
}
)GLSL";

static const char *kPresentVertexBody = R"GLSL(
precision highp float;
uniform vec4 uRect; // left, screen-bottom, right, screen-top in NDC
out vec2 vTex;
void main(){
  int id = gl_VertexID;
  bool right = (id == 1 || id == 2 || id == 4);
  bool top   = (id == 2 || id == 4 || id == 5);
  float x = right ? uRect.z : uRect.x;
  float y = top   ? uRect.w : uRect.y;
  // The surface stores TVP screen y as the texture row (row 0 = screen top),
  // so the top edge samples v=0 and presentation is upright.
  vTex = vec2(right ? 1.0 : 0.0, top ? 0.0 : 1.0);
  gl_Position = vec4(x, y, 0.0, 1.0);
}
)GLSL";

// Exact copy of tvpgl.h TVPBlendARGB and gl/blend_functor_c.h alpha_blend_func
// / additive / multiplicative / screen kernels.  Channels are BGRA, 0..255.
static const char *kBlendCommon = R"GLSL(
precision highp int;
precision highp float;
uvec4 fetchU(sampler2D t, ivec2 p){ return uvec4(floor(texelFetch(t, p, 0) * 255.0 + 0.5)); }
uint packBGRA(uvec4 t){ return t.x | (t.y << 8) | (t.z << 16) | (t.w << 24); }
uvec4 unpackBGRA(uint c){ return uvec4(c & 0xffu, (c >> 8) & 0xffu, (c >> 16) & 0xffu, (c >> 24) & 0xffu); }
// tvpgl.h TVPBlendARGB (unsigned wrapping arithmetic, exactly as the C code).
uint blendARGB(uint b, uint a, uint ratio){
  uint b2 = b & 0x00ff00ffu;
  uint t = (b2 + (((a & 0x00ff00ffu) - b2) * ratio >> 8)) & 0x00ff00ffu;
  uint hi = (b & 0xff00ff00u) >> 8;
  hi = (hi + ((((a & 0xff00ff00u) >> 8) - hi) * ratio >> 8)) << 8;
  return t + (hi & 0xff00ff00u);
}
// blend_functor_c.h alpha_blend_func (existing, matches oracle for a < 255).
uint alphaBlend(uint d, uint s, uint a){
  uint lo = d & 0x00ff00ffu;
  lo = (lo + (((s & 0x00ff00ffu) - lo) * a >> 8)) & 0x00ff00ffu;
  uint hi = d & 0x0000ff00u;
  hi = (hi + (((s & 0x0000ff00u) - hi) * a >> 8)) & 0x0000ff00u;
  return lo | hi;
}
// const_alpha_blend_functor (bmCopy with opacity, RGB only).
uint constBlend(uint d, uint s, uint o){
  uint lo = d & 0x00ff00ffu;
  lo = (lo + (((s & 0x00ff00ffu) - lo) * o >> 8)) & 0x00ff00ffu;
  uint hi = d & 0x0000ff00u;
  hi = (hi + (((s & 0x0000ff00u) - hi) * o >> 8)) & 0x0000ff00u;
  return lo | hi;
}
// add_blend_functor saturated add.
uint satAdd(uint d, uint s){
  uint tmp = ((d & s) + (((d ^ s) >> 1) & 0x7f7f7f7fu)) & 0x80808080u;
  tmp = (tmp << 1) - (tmp >> 7);
  return (d + s - tmp) | tmp;
}
// mul_blend_functor (all 32 bits).
uint mulRaw(uint d, uint s){
  uint tmp = (d & 0xffu) * (s & 0xffu) & 0xff00u;
  tmp |= ((d & 0xff00u) >> 8) * (s & 0xff00u) & 0xff0000u;
  tmp |= ((d & 0xff0000u) >> 16) * (s & 0xff0000u) & 0xff000000u;
  return tmp >> 8;
}
// screen_blend_functor (all 32 bits).
uint screenRaw(uint d, uint s){
  uint dd = ~d;
  uint ss = ~s;
  uint tmp = (dd & 0xffu) * (ss & 0xffu) & 0xff00u;
  tmp |= ((dd & 0xff00u) >> 8) * (ss & 0xff00u) & 0xff0000u;
  tmp |= ((dd & 0xff0000u) >> 16) * (ss & 0xff0000u) & 0xff000000u;
  return ~(tmp >> 8);
}
// _o variants scale the whole source by the constant opacity first.
uint scaleOpa(uint s, uint o){
  return (((s & 0x00ff00u) * o >> 8) & 0x00ff00u) + (((s & 0xff00ffu) * o >> 8) & 0xff00ffu);
}
uint keepDestAlpha(uint d, uint rgb){ return (rgb & 0x00ffffffu) | (d & 0xff000000u); }
// R022-S04: the two CPU tables are supplied by the engine (copied through
// SetAlphaTables) and uploaded once as a 256x256 RG8UI texture:
//   texel (x=destAlpha, y=sourceAlpha) = (TVPOpacityOnOpacityTable,
//                                          TVPNegativeMulTable)
// Type 12 is the exact TVPAlphaBlend_d / dest_alpha_op path:
//   sopa = table.x, destalpha = table.y
//   alpha_blend_func(d,s,sopa) + (destalpha << 24)
// No host-specific integer formula or eleven-pair exception list remains.
uniform usampler2D uAlphaTable;
uniform int uOpaqueTarget; // S19 bmAlpha opaque-target branch
uint alphaOnAlpha(uint d, uint s, uint opa){
  if(opa == 0u) return d; // original bitmap Blt early guard
  uint sa = s >> 24, da = d >> 24;
  // 255 keeps the _d table key; 1..254 is the core _do path
  // (((sa*opa)>>8) source alpha) against the same actual table.
  uint tsa = opa == 255u ? sa : ((sa * opa) >> 8);
  uvec4 tab = texelFetch(uAlphaTable, ivec2(da, tsa), 0);
  return (alphaBlend(d, s, tab.x) & 0x00ffffffu) | (tab.y << 24);
}
uint applyBlend(uint d, uint s, uint a, int type, uint opa){
  if(opa == 0u) return d; // bitmap Blt's early guard applies to every mode
  if(type == 12){
    return alphaOnAlpha(d, s, opa);
  }
  if(type == 1)
  {
    if(uOpaqueTarget != 0) return opa == 255u ? s : constBlend(d, s, opa);
    if(opa == 255u) return keepDestAlpha(d, s);
    return keepDestAlpha(d, constBlend(d, s, opa));
  }
  if(type == 2)
  {
    uint aa = a;
    if(opa != 255u) aa = (aa * opa) >> 8;
    if(uOpaqueTarget != 0) {
      // Current Android NEON copy_func and C alpha_blend_functor have no
      // alpha0/255 copy shortcuts; all inputs use the /256 RGB kernel,
      // with result alpha zero (hda=false).
      return alphaBlend(d, s, aa) & 0x00ffffffu;
    }
    if(aa == 0u) return d;
    if(aa == 255u) return keepDestAlpha(d, s);
    return keepDestAlpha(d, alphaBlend(d, s, aa));
  }
  if(type == 3) return satAdd(d, opa == 255u ? s : scaleOpa(s, opa));
  if(type == 5) return mulRaw(d, opa == 255u ? s : ~scaleOpa(~s, opa));
  if(type == 11) return screenRaw(d, opa == 255u ? s : scaleOpa(s, opa));
  return d;
}
)GLSL";

// The layer program is compiled with kBlendCommon prepended.
static const char *kLayerBody = R"GLSL(
uniform sampler2D uDest;
uniform sampler2D uSrc;
uniform ivec4 uOp;    // dest x,y,w,h in surface space
uniform ivec4 uClip;  // source local clip 0,0,w,h
uniform ivec4 uSrcOff; // projected raw-texture local clip origin; 0 for normal ops
uniform int uType;
uniform int uOpacity;
uniform int uCopy; // explicit full-RGBA copy; ignores dest/alpha table/opacity
uniform int uFill;   // source-less full-RGBA Fill
uniform int uFillColor; // native TVP 32-bit BGRA bit pattern
out vec4 oColor;
void main(){
  int x = int(gl_FragCoord.x);
  int y = int(gl_FragCoord.y);
  if(x < uOp.x || x >= uOp.x + uOp.z || y < uOp.y || y >= uOp.y + uOp.w) discard;
  if(uFill != 0) {
    oColor = vec4(unpackBGRA(uint(uFillColor))) / 255.0;
    return;
  }
  ivec2 sp = ivec2(x - uOp.x, y - uOp.y) + uSrcOff.xy;
  if(sp.x < uClip.x || sp.x >= uClip.x + uClip.z || sp.y < uClip.y || sp.y >= uClip.y + uClip.w) discard;
  uint s = packBGRA(fetchU(uSrc, sp));
  if(uCopy != 0) oColor = vec4(unpackBGRA(s)) / 255.0;
  else {
    uint d = packBGRA(fetchU(uDest, ivec2(x, y)));
    oColor = vec4(unpackBGRA(applyBlend(d, s, s >> 24, uType, uint(uOpacity)))) / 255.0;
  }
}
)GLSL";

// The petal program is compiled with kBlendCommon prepended.  The plan row is
// two RGBA32UI texels: [x0,x1,sx0,sy0] and [sxs,sys,0,0].
static const char *kPetalBody = R"GLSL(
uniform sampler2D uDest;
uniform sampler2D uSrc;
uniform usampler2D uPlan;
uniform ivec4 uOp;
uniform ivec4 uClip;  // source local clip 0,0,w,h
uniform int uType;
uniform int uOpacity;
out vec4 oColor;
void main(){
  int x = int(gl_FragCoord.x);
  int y = int(gl_FragCoord.y);
  if(x < uOp.x || x >= uOp.x + uOp.z || y < uOp.y || y >= uOp.y + uOp.w) discard;
  int lx = x - uOp.x, ly = y - uOp.y;
  uvec4 r0 = texelFetch(uPlan, ivec2(0, ly), 0);
  uvec4 r1 = texelFetch(uPlan, ivec2(1, ly), 0);
  int x0 = int(r0.x), x1 = int(r0.y);
  if(lx < x0 || lx >= x1) discard;
  uint t = uint(lx - x0);
  uint spx = r0.z + t * r1.x;
  uint spy = r0.w + t * r1.y;
  int tx = int(spx) >> 16;
  int ty = int(spy) >> 16;
  uint bx = (spx & 0xffffu) >> 8; bx += bx >> 7;
  uint by = (spy & 0xffffu) >> 8; by += by >> 7;
  int cx0 = clamp(tx, uClip.x, uClip.x + uClip.z - 1);
  int cy0 = clamp(ty, uClip.y, uClip.y + uClip.w - 1);
  int cx1 = clamp(tx + 1, uClip.x, uClip.x + uClip.z - 1);
  int cy1 = clamp(ty + 1, uClip.y, uClip.y + uClip.w - 1);
  uint c00 = packBGRA(fetchU(uSrc, ivec2(cx0, cy0)));
  uint c01 = packBGRA(fetchU(uSrc, ivec2(cx1, cy0)));
  uint c10 = packBGRA(fetchU(uSrc, ivec2(cx0, cy1)));
  uint c11 = packBGRA(fetchU(uSrc, ivec2(cx1, cy1)));
  uint col = blendARGB(blendARGB(c00, c01, bx), blendARGB(c10, c11, bx), by);
  uint d = packBGRA(fetchU(uDest, ivec2(x, y)));
  oColor = vec4(unpackBGRA(applyBlend(d, col, col >> 24, uType, uint(uOpacity)))) / 255.0;
}
)GLSL";

// R022-S02: raw raster of one original QLIE projected quad (two affine-UV
// triangles, same 7-bit bilinear sampler as common/visual/tsuki_qlie_quad.h).
// It is deliberately NOT a homography and it does not blend/composite: each
// pass covers one original triangle and overwrites the retained target in the
// original triangle order.  A full-target quad is used so coverage is decided
// by the same barycentric test as TsukiQlieQuad instead of hardware triangle
// edge rules.  Target row 0 is CPU top row, matching glReadPixels row order for
// the independent readback; normal use keeps the texture and does not read it.
static const char *kRawQuadBody = R"GLSL(
uniform sampler2D uSrc;
uniform ivec4 uSrcSize; // .xy used; .zw reserved (keeps the GL2-compatible setter set)
uniform vec4 uP01;      // triangle A.xy, B.xy in target pixels
uniform vec4 uP2;       // triangle C.xy in .xy
uniform vec4 uUV01;     // source UV at A.xy, B.xy
uniform vec4 uUV2;      // source UV at C.xy in .xy
out vec4 oColor;

float rawRound(float v){ return v >= 0.0 ? floor(v + 0.5) : ceil(v - 0.5); }
uvec4 rawPixel(ivec2 p){
  if(p.x < 0 || p.y < 0 || p.x >= uSrcSize.x || p.y >= uSrcSize.y) return uvec4(0);
  return fetchU(uSrc, p);
}
uint rawSample(vec2 s){
  float rx = rawRound(s.x), ry = rawRound(s.y);
  if(abs(s.x - rx) < 1e-8) s.x = rx;
  if(abs(s.y - ry) < 1e-8) s.y = ry;
  int ix = int(floor(s.x)), iy = int(floor(s.y));
  int fx = clamp(int((s.x - float(ix)) * 128.0), 0, 127);
  int fy = clamp(int((s.y - float(iy)) * 128.0), 0, 127);
  uint q00 = packBGRA(rawPixel(ivec2(ix, iy)));
  uint q01 = packBGRA(rawPixel(ivec2(ix + 1, iy)));
  uint q10 = packBGRA(rawPixel(ivec2(ix, iy + 1)));
  uint q11 = packBGRA(rawPixel(ivec2(ix + 1, iy + 1)));
  uint res = 0u;
  for(int sh = 0; sh < 32; sh += 8){
    uint top = ((((q00 >> sh) & 0xffu) * uint(128 - fx) + ((q01 >> sh) & 0xffu) * uint(fx)) >> 7);
    uint bot = ((((q10 >> sh) & 0xffu) * uint(128 - fx) + ((q11 >> sh) & 0xffu) * uint(fx)) >> 7);
    res |= ((top * uint(128 - fy) + bot * uint(fy)) >> 7) << sh;
  }
  return res;
}
void main(){
  vec2 p = gl_FragCoord.xy;
  vec2 A = uP01.xy, B = uP01.zw, C = uP2.xy;
  float det = (B.x - A.x) * (C.y - A.y) - (B.y - A.y) * (C.x - A.x);
  if(abs(det) < 1e-9) discard;
  float bdx = (C.y - A.y) / det, bdy = -(C.x - A.x) / det;
  float cdx = -(B.y - A.y) / det, cdy = (B.x - A.x) / det;
  float b = (p.x - A.x) * bdx + (p.y - A.y) * bdy;
  float c = (p.x - A.x) * cdx + (p.y - A.y) * cdy;
  float a = 1.0 - b - c;
  if(a < -1e-9 || b < -1e-9 || c < -1e-9) discard;
  vec2 uv = a * uUV01.xy + b * uUV01.zw + c * uUV2.xy;
  uint col = rawSample(uv - vec2(0.5));
  oColor = vec4(unpackBGRA(col)) / 255.0;
}
)GLSL";

static const char *kPresentBody = R"GLSL(
precision highp float;
uniform sampler2D uTex;
in vec2 vTex;
out vec4 oColor;
void main(){ vec4 t = texture(uTex, vTex); oColor = vec4(t.b, t.g, t.r, 1.0); }
)GLSL";

// Same fetch, but keeps the surface alpha so the retained title layer tree can
// be composited *over* a video frame as a straight-alpha overlay.
static const char *kPresentAlphaBody = R"GLSL(
precision highp float;
uniform sampler2D uTex;
in vec2 vTex;
out vec4 oColor;
void main(){ vec4 t = texture(uTex, vTex); oColor = vec4(t.b, t.g, t.r, t.a); }
)GLSL";

// A source region to upload.  x/y is the top-left inside the source bitmap.
struct SourceView
{
    const uint8_t *bits = nullptr;
    int pitch = 0;
    int x = 0, y = 0, w = 0, h = 0;
};

struct GlOp
{
    bool petal = false;
    // R022-S03: explicit projected op.  The node is rasterized by the shared
    // raw-quad program into RawQuadTexture and then consumed by this same
    // compositor without a readback or CPU node upload.  quad is four target
    // pixel corners; src_c* is the original source rectangle; raw_w/raw_h is
    // the full node texture size.  w/h is the drawn local-clip size and must
    // equal clip_w/clip_h (this step exercises translation + local clip, no
    // scaling); src_off_x/y is the raw-texture local clip origin.
    bool projected = false;
    bool copy = false; // explicit full-RGBA CopyRect primitive
    bool fill = false; // source-less full-RGBA Fill primitive
    bool opaque_target = false; // bmAlpha to an explicit opaque target
    uint32_t fill_color = 0;
    const double *quad = nullptr;
    int raw_w = 0, raw_h = 0;
    double src_cx = 0, src_cy = 0, src_cw = 0, src_ch = 0;
    int src_off_x = 0, src_off_y = 0; // projected raw-texture local clip origin
    const SourceView *src = nullptr;
    int dest_x = 0, dest_y = 0, w = 0, h = 0;
    int type = 2, opacity = 255;
    const std::vector<AffineRow> *rows = nullptr;
    int clip_x = 0, clip_y = 0, clip_w = 0, clip_h = 0;
};

// R022-S06 production shared conversion helper.  Both the real SDL device and
// the desktop WGL test call this exact function.  Only the already-verified
// alpha target/draw path is accepted: submitted type ltAlpha (2), opacity 255,
// destination/clip same size, and a local clip inside the raw node.  Real
// ltAddAlpha number 12 is deliberately not accepted here and is never passed
// through as internal type 12.
inline bool BuildProjectedGlOp(const SourceView &src, int raw_w, int raw_h,
                               const double *quad,
                               double src_x, double src_y, double src_w, double src_h,
                               int dest_x, int dest_y, int dest_w, int dest_h,
                               int clip_x, int clip_y, int clip_w, int clip_h,
                               int submitted_type, int opacity, GlOp &out)
{
    if (!quad || !src.bits || src.w <= 0 || src.h <= 0) return false;
    if (raw_w <= 0 || raw_h <= 0 || dest_w <= 0 || dest_h <= 0) return false;
    if (dest_w != clip_w || dest_h != clip_h) return false;
    if (submitted_type != 2 || opacity != 255) return false;
    if (clip_x < 0 || clip_y < 0 || clip_x + clip_w > raw_w || clip_y + clip_h > raw_h)
        return false;
    if (src_x < 0.0 || src_y < 0.0 || src_w <= 0.0 || src_h <= 0.0 ||
        src_x + src_w > src.w + 1.0e-9 || src_y + src_h > src.h + 1.0e-9)
        return false;
    if (dest_x < 0 || dest_y < 0) return false;
    for (int i = 0; i < 8; ++i)
        if (!std::isfinite(quad[i])) return false;
    out = GlOp{};
    out.projected = true;
    out.quad = quad;
    out.raw_w = raw_w;
    out.raw_h = raw_h;
    out.src_cx = src_x; out.src_cy = src_y; out.src_cw = src_w; out.src_ch = src_h;
    out.src_off_x = clip_x; out.src_off_y = clip_y;
    out.src = &src;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = dest_w; out.h = dest_h;
    out.type = 12; // internal alphaOnAlpha, mapped only from verified ltAlpha target path
    out.opacity = 255;
    // Keep the actual local clip origin/window; the shader checks
    // local+src_off against this same window (S03 contract).
    out.clip_x = clip_x; out.clip_y = clip_y;
    out.clip_w = clip_w; out.clip_h = clip_h;
    return true;
}

// R022-S08 ordinary Layer route: only an actual ltAlpha submitted draw to an
// alpha-using target.  The caller supplies the real TVPIsTypeUsingAlpha result
// and the actual opacity (0..255).  Internal type 12 is selected only here;
// the caller never writes it from a raw TJS number.  The source view is the
// already-clipped source region.
// R022-S11 explicit projected full-RGBA CopyRect.  The projected source is
// rasterized by the existing raw two-triangle program, then copied as whole
// BGRA bytes (source alpha included); no destination alpha/table/blend.
inline bool BuildProjectedCopyGlOp(const SourceView &src, int raw_w, int raw_h,
                                   const double *quad,
                                   double src_x, double src_y, double src_w, double src_h,
                                   int dest_x, int dest_y, int dest_w, int dest_h,
                                   int clip_x, int clip_y, int clip_w, int clip_h,
                                   GlOp &out)
{
    if (!quad || !src.bits || src.w <= 0 || src.h <= 0) return false;
    if (raw_w <= 0 || raw_h <= 0 || dest_w <= 0 || dest_h <= 0) return false;
    if (dest_w != clip_w || dest_h != clip_h) return false;
    if (clip_x < 0 || clip_y < 0 || static_cast<int64_t>(clip_x) + clip_w > raw_w || static_cast<int64_t>(clip_y) + clip_h > raw_h)
        return false;
    if (!std::isfinite(src_x) || !std::isfinite(src_y) ||
        !std::isfinite(src_w) || !std::isfinite(src_h) ||
        src_x < 0.0 || src_y < 0.0 || src_w <= 0.0 || src_h <= 0.0 ||
        src_x + src_w > src.w + 1.0e-9 || src_y + src_h > src.h + 1.0e-9)
        return false;
    if (dest_x < 0 || dest_y < 0) return false;
    for (int i = 0; i < 8; ++i)
        if (!std::isfinite(quad[i])) return false;
    out = GlOp{};
    out.projected = true;
    out.copy = true;
    out.quad = quad;
    out.raw_w = raw_w; out.raw_h = raw_h;
    out.src_cx = src_x; out.src_cy = src_y; out.src_cw = src_w; out.src_ch = src_h;
    out.src_off_x = clip_x; out.src_off_y = clip_y;
    out.src = &src;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = dest_w; out.h = dest_h;
    out.type = 1; out.opacity = 255;
    out.clip_x = clip_x; out.clip_y = clip_y; out.clip_w = clip_w; out.clip_h = clip_h;
    return true;
}

// R022-S20 projected raw texture consumed by the S19 opaque-target bmAlpha.
inline bool BuildProjectedOpaqueGlOp(const SourceView &src, int raw_w, int raw_h,
                                     const double *quad,
                                     double src_x, double src_y, double src_w, double src_h,
                                     int dest_x, int dest_y, int dest_w, int dest_h,
                                     int clip_x, int clip_y, int clip_w, int clip_h,
                                     int submitted_type, int target_type, int opacity,
                                     GlOp &out)
{
    if (!quad || !src.bits || src.w <= 0 || src.h <= 0) return false;
    if (submitted_type != 2 || target_type != 1 || opacity < 0 || opacity > 255) return false;
    if (raw_w <= 0 || raw_h <= 0 || dest_w <= 0 || dest_h <= 0) return false;
    if (dest_w != clip_w || dest_h != clip_h) return false;
    if (clip_x < 0 || clip_y < 0 ||
        static_cast<int64_t>(clip_x) + clip_w > raw_w ||
        static_cast<int64_t>(clip_y) + clip_h > raw_h)
        return false;
    if (!std::isfinite(src_x) || !std::isfinite(src_y) ||
        !std::isfinite(src_w) || !std::isfinite(src_h) ||
        src_x < 0.0 || src_y < 0.0 || src_w <= 0.0 || src_h <= 0.0 ||
        src_x + src_w > src.w + 1.0e-9 || src_y + src_h > src.h + 1.0e-9)
        return false;
    if (dest_x < 0 || dest_y < 0) return false;
    for (int i = 0; i < 8; ++i)
        if (!std::isfinite(quad[i])) return false;
    out = GlOp{};
    out.projected = true;
    out.copy = false;
    out.quad = quad;
    out.raw_w = raw_w; out.raw_h = raw_h;
    out.src_cx = src_x; out.src_cy = src_y; out.src_cw = src_w; out.src_ch = src_h;
    out.src_off_x = clip_x; out.src_off_y = clip_y;
    out.src = &src;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = dest_w; out.h = dest_h;
    out.type = 2; out.opacity = opacity;
    out.opaque_target = true;
    out.clip_x = clip_x; out.clip_y = clip_y; out.clip_w = clip_w; out.clip_h = clip_h;
    return true;
}

inline bool BuildOrdinaryAlphaGlOp(const SourceView &src,
                                   int dest_x, int dest_y, int w, int h,
                                   int submitted_type, bool target_uses_alpha,
                                   int opacity, GlOp &out)
{
    if (!src.bits || src.w <= 0 || src.h <= 0) return false;
    if (submitted_type != 2 || !target_uses_alpha) return false;
    if (opacity < 0 || opacity > 255) return false;
    if (w != src.w || h != src.h) return false;
    out = GlOp{};
    out.src = &src;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = w; out.h = h;
    out.clip_x = 0; out.clip_y = 0; out.clip_w = w; out.clip_h = h;
    out.type = 12;
    out.opacity = opacity;
    return true;
}

// Ordinary core operations on an opaque target, preserving their exact mode
// and opacity. This is not alphaOnAlpha/type12 or the HDA path.
inline bool BuildOrdinaryAlphaOpaqueGlOp(const SourceView &src,
                                         int dest_x, int dest_y, int w, int h,
                                         int submitted_type, int target_type,
                                         int opacity, GlOp &out)
{
    if (!src.bits || src.w <= 0 || src.h <= 0) return false;
    if (target_type != 1 || opacity < 0 || opacity > 255) return false;
    if (submitted_type != 1 && submitted_type != 2 && submitted_type != 3 &&
        submitted_type != 5 && submitted_type != 11) return false;
    if (w != src.w || h != src.h) return false;
    out = GlOp{};
    out.src = &src;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = w; out.h = h;
    out.clip_x = 0; out.clip_y = 0; out.clip_w = w; out.clip_h = h;
    out.type = submitted_type;
    out.opaque_target = true;
    out.opacity = opacity;
    return true;
}

// R022-S11 explicit ordinary full-RGBA CopyRect for an already-cropped view.
inline bool BuildOrdinaryCopyGlOp(const SourceView &src, int dest_x, int dest_y,
                                  int w, int h, GlOp &out)
{
    if (!src.bits || src.w <= 0 || src.h <= 0 || w != src.w || h != src.h ||
        dest_x < 0 || dest_y < 0)
        return false;
    out = GlOp{};
    out.copy = true;
    out.src = &src;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = w; out.h = h;
    out.clip_x = 0; out.clip_y = 0; out.clip_w = w; out.clip_h = h;
    out.type = 1; out.opacity = 255;
    return true;
}

// R022-S15 source-less full-RGBA Fill.
inline bool BuildFillGlOp(int dest_x, int dest_y, int w, int h,
                          uint32_t color, GlOp &out)
{
    if (dest_x < 0 || dest_y < 0 || w <= 0 || h <= 0) return false;
    out = GlOp{};
    out.fill = true;
    out.fill_color = color;
    out.dest_x = dest_x; out.dest_y = dest_y;
    out.w = w; out.h = h;
    out.clip_x = 0; out.clip_y = 0; out.clip_w = w; out.clip_h = h;
    out.type = 1; out.opacity = 255;
    return true;
}

struct GlStats
{
    int draws = 0, gl_errors = 0, surface_recreates = 0, uploads = 0, upload_bytes = 0;
    int programs_built = 0;
    int raw_draws = 0, raw_readbacks = 0;
    int alpha_table_uploads = 0;
    int alpha_table_upload_bytes = 0;
    int repack_uploads = 0;
    int repack_bytes = 0;
    int copy_draws = 0;
    int fill_draws = 0;
};

class Renderer
{
public:
    GlStats stats;
    std::string last_error;
    bool SessionValid = false;

    bool EnsureResources()
    {
        if (LayerProgram && PetalProgram && PresentProgram && PresentAlphaProgram) return true;
        LayerProgram = BuildProgram(kLayerBody);
        PetalProgram = BuildProgram(kPetalBody);
        PresentProgram = BuildProgramPair(kPresentVertexBody, kPresentBody);
        PresentAlphaProgram = BuildProgramPair(kPresentVertexBody, kPresentAlphaBody);
        if (!LayerProgram || !PetalProgram || !PresentProgram || !PresentAlphaProgram) return false;
        glGenTextures(1, &SurfaceTex);
        glGenTextures(1, &ScratchTex);
        glGenTextures(1, &SrcTex);
        glGenTextures(1, &PlanTex);
        glGenFramebuffers(1, &FboSurface);
        glGenFramebuffers(1, &FboScratch);
        if (!SurfaceTex || !ScratchTex || !SrcTex || !PlanTex || !FboSurface || !FboScratch)
        {
            last_error = "glGen* returned 0";
            return false;
        }
        glGenVertexArrays(1, &Vao);
        stats.programs_built++;
        return true;
    }

    // R022-S04 production table supply entry.  The caller passes the two tables
// generated by the current engine's TVPInitTVPGL (each 65,536 bytes); this
// method only copies them and marks the GPU table dirty.  It never calls
// TVPInitTVPGL and never mutates the CPU tables.  A later Composite uploads
// the 256x256 RG8UI table once per GL resource generation.
    bool SetAlphaTables(const uint8_t *opacityOnOpacity, const uint8_t *negativeMul)
    {
        if (!opacityOnOpacity || !negativeMul) return false;
        AlphaTableRG.resize(256u * 256u * 2u);
        for (uint32_t sa = 0; sa < 256u; ++sa)
            for (uint32_t da = 0; da < 256u; ++da)
            {
                size_t src = static_cast<size_t>(sa) * 256u + da;
                size_t dst = src * 2u;
                AlphaTableRG[dst] = opacityOnOpacity[src];
                AlphaTableRG[dst + 1] = negativeMul[src];
            }
        AlphaTablesSet = true;
        AlphaTableDirty = true;
        return true;
    }
    bool HasAlphaTables() const { return AlphaTablesSet; }

    bool EnsureSurface(int w, int h)
    {
        if (!EnsureResources()) return false;
        if (FboSurface && CurW == w && CurH == h) return true;
        CurW = w; CurH = h;
        glBindTexture(GL_TEXTURE_2D, SurfaceTex);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8, w, h, 0, GL_RGBA, GL_UNSIGNED_BYTE, nullptr);
        glBindFramebuffer(GL_FRAMEBUFFER, FboSurface);
        glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, SurfaceTex, 0);
        if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE)
        {
            last_error = "surface FBO incomplete";
            return false;
        }
        glBindTexture(GL_TEXTURE_2D, ScratchTex);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8, w, h, 0, GL_RGBA, GL_UNSIGNED_BYTE, nullptr);
        glBindFramebuffer(GL_FRAMEBUFFER, FboScratch);
        glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, ScratchTex, 0);
        if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE)
        {
            last_error = "scratch FBO incomplete";
            return false;
        }
        glBindFramebuffer(GL_FRAMEBUFFER, 0);
        SrcW = SrcH = -1;
        SessionValid = false;
        stats.surface_recreates++;
        return true;
    }

    void ResetSession() { SessionValid = false; }
    GLuint SurfaceTexture() const { return SurfaceTex; }
    GLuint DebugProgram(bool petal) const { return petal ? PetalProgram : LayerProgram; }
    GLuint DebugVao() const { return Vao; }
    int Width() const { return CurW; }
    int Height() const { return CurH; }

    // Composite one frame of ordered ops.  clear_first resets the retained
    // surface (first frame of a session or after a failed frame); otherwise
    // only the submitted dirty ops are updated, which is the production
    // dirty-region model (the surface is retained across frames).
    bool Composite(const std::vector<GlOp> &ops, int w, int h, bool clear_first)
    {
        if (w <= 0 || h <= 0) { last_error = "bad surface"; return false; }

        GLint fbo_read = 0, fbo_draw = 0, viewport[4] = {0, 0, 0, 0}, scissor[4] = {0, 0, 0, 0};
        GLint program = 0, vao = 0, active_tex = GL_TEXTURE0;
        GLint tex0 = 0, tex1 = 0, tex2 = 0, tex3 = 0;
        GLint unpack_row = 0, unpack_px = 0, unpack_rows = 0, unpack_align = 4;
        GLboolean scissor_on = GL_FALSE, blend = GL_FALSE, depth = GL_FALSE, cull = GL_FALSE;
        GLboolean color_mask[4] = {GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE};
        GLfloat clear_color[4] = {0, 0, 0, 0};
        glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, &fbo_read);
        glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, &fbo_draw);
        glGetIntegerv(GL_VIEWPORT, viewport);
        glGetIntegerv(GL_SCISSOR_BOX, scissor);
        scissor_on = glIsEnabled(GL_SCISSOR_TEST);
        blend = glIsEnabled(GL_BLEND);
        depth = glIsEnabled(GL_DEPTH_TEST);
        cull = glIsEnabled(GL_CULL_FACE);
        glGetIntegerv(GL_CURRENT_PROGRAM, &program);
        glGetIntegerv(GL_VERTEX_ARRAY_BINDING, &vao);
        glGetIntegerv(GL_ACTIVE_TEXTURE, &active_tex);
        glGetBooleanv(GL_COLOR_WRITEMASK, color_mask);
        glGetFloatv(GL_COLOR_CLEAR_VALUE, clear_color);
        glActiveTexture(GL_TEXTURE0); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex0);
        glActiveTexture(GL_TEXTURE1); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex1);
        glActiveTexture(GL_TEXTURE2); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex2);
        glActiveTexture(GL_TEXTURE3); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex3);
        glGetIntegerv(GL_UNPACK_ROW_LENGTH, &unpack_row);
        glGetIntegerv(GL_UNPACK_SKIP_PIXELS, &unpack_px);
        glGetIntegerv(GL_UNPACK_SKIP_ROWS, &unpack_rows);
        glGetIntegerv(GL_UNPACK_ALIGNMENT, &unpack_align);

        bool need_alpha = false, need_fill = false;
        for (size_t i = 0; i < ops.size(); ++i)
        {
            if (ops[i].type == 12) need_alpha = true;
            if (ops[i].fill) need_fill = true;
        }
        // Resource setup also changes GL bindings; capture state before it.
        bool ok = EnsureSurface(w, h);
        if (need_alpha)
        {
            if (!EnsureAlphaTable()) { last_error = "alpha tables unavailable"; ok = false; }
        }
        else if (!EnsureAlphaFallback())
        {
            last_error = "alpha fallback unavailable"; ok = false;
        }
        if (ok && need_fill && !EnsureAlphaFallback())
        {
            last_error = "fill sampler fallback unavailable"; ok = false;
        }
        if (ok)
        {
        glBindFramebuffer(GL_FRAMEBUFFER, FboSurface);
        glViewport(0, 0, w, h);
        glDisable(GL_SCISSOR_TEST);
        glDisable(GL_BLEND);
        glDisable(GL_DEPTH_TEST);
        glDisable(GL_CULL_FACE);
        glColorMask(GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
        glBindVertexArray(Vao);
        if (clear_first)
        {
            glClearColor(0.0f, 0.0f, 0.0f, 0.0f);
            glClear(GL_COLOR_BUFFER_BIT);
            SessionValid = true;
        }

        for (size_t i = 0; i < ops.size() && ok; ++i)
        {
            const GlOp &op = ops[i];
            if (op.type == 12 && op.projected && op.opacity != 255)
            { last_error = "unsupported projected alphaOnAlpha opacity"; ok = false; break; }
            if (op.type == 12 && !op.projected && (op.opacity < 0 || op.opacity > 255))
            { last_error = "invalid alphaOnAlpha opacity"; ok = false; break; }
            if ((!op.src && !op.fill) || op.w <= 0 || op.h <= 0)
            { last_error = "bad op"; ok = false; break; }
            if (op.fill && (op.src || op.projected || op.copy || op.petal))
            { last_error = "bad fill op"; ok = false; break; }
            if (op.dest_x < 0 || op.dest_y < 0 || op.dest_x + op.w > w || op.dest_y + op.h > h)
            { last_error = "op out of surface"; ok = false; break; }
            if (op.projected)
            {
                if (!op.quad || op.raw_w <= 0 || op.raw_h <= 0 || op.clip_w <= 0 || op.clip_h <= 0 ||
                    op.w != op.clip_w || op.h != op.clip_h)
                { last_error = "bad projected op"; ok = false; break; }
                // Raster into RawQuadTexture first.  This call only uploads the
                // original source; it does not read back and does not upload a
                // CPU-rendered node.  It restores the caller's FBO/viewport, so
                // the retained surface stays bound for the dirty-rect copy below.
                if (!RasterRawQuad(*op.src, op.raw_w, op.raw_h, op.quad,
                                   op.src_cx, op.src_cy, op.src_cw, op.src_ch))
                { ok = false; break; }
            }

            if (!op.fill)
            {
                // The op reads the destination, so copy the dirty rect to scratch
                // first (a texture cannot be sampled while attached for writing).
                glDisable(GL_SCISSOR_TEST); // dirty copy must not inherit the previous op scissor
                glBindFramebuffer(GL_READ_FRAMEBUFFER, FboSurface);
                glBindFramebuffer(GL_DRAW_FRAMEBUFFER, FboScratch);
                glBlitFramebuffer(op.dest_x, op.dest_y, op.dest_x + op.w, op.dest_y + op.h,
                                  op.dest_x, op.dest_y, op.dest_x + op.w, op.dest_y + op.h,
                                  GL_COLOR_BUFFER_BIT, GL_NEAREST);
                glBindFramebuffer(GL_FRAMEBUFFER, FboSurface);

                glActiveTexture(GL_TEXTURE0);
                if (op.projected)
                {
                    // The raw texture is consumed directly; do not upload the node
                    // (and do not bind SrcTex, which holds the original source).
                    glBindTexture(GL_TEXTURE_2D, RawTex);
                }
                else
                {
                    glBindTexture(GL_TEXTURE_2D, SrcTex);
                    if (!Upload(*op.src))
                    { last_error = "source upload"; ok = false; break; }
                }
            }
            else
            {
                // Source-less Fill: no scratch read or source upload.  Bind the
                // existing normalized RGBA8 scratch to the unused float sampler;
                // the RG8UI alpha table belongs only to the unsigned sampler.
                glActiveTexture(GL_TEXTURE0);
                glBindTexture(GL_TEXTURE_2D, ScratchTex);
            }

            // Independent integer-alpha sampler unit.  Normal ops bind the 1x1
            // fallback so the usampler2D never shares unit 0/1 with uSrc/uDest.
            glActiveTexture(GL_TEXTURE3);
            glBindTexture(GL_TEXTURE_2D, op.type == 12 ? AlphaTableTex : AlphaFallbackTex);
            glActiveTexture(GL_TEXTURE0);

            if (op.petal)
            {
                if (!op.rows || static_cast<int>(op.rows->size()) < op.h)
                { last_error = "petal plan missing"; ok = false; break; }
                std::vector<uint32_t> plan(static_cast<size_t>(op.h) * 8, 0);
                for (int row = 0; row < op.h; ++row)
                {
                    const AffineRow &r = (*op.rows)[static_cast<size_t>(row)];
                    uint32_t *p = &plan[static_cast<size_t>(row) * 8];
                    p[0] = static_cast<uint32_t>(r.x0);
                    p[1] = static_cast<uint32_t>(r.x1);
                    p[2] = static_cast<uint32_t>(r.sx0);
                    p[3] = static_cast<uint32_t>(r.sy0);
                    p[4] = static_cast<uint32_t>(r.sxs);
                    p[5] = static_cast<uint32_t>(r.sys);
                }
                glActiveTexture(GL_TEXTURE2);
                glBindTexture(GL_TEXTURE_2D, PlanTex);
                glPixelStorei(GL_UNPACK_ALIGNMENT, 4);
                glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
                glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA32UI, 2, op.h, 0,
                             GL_RGBA_INTEGER, GL_UNSIGNED_INT, plan.data());
                glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
                glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
                glActiveTexture(GL_TEXTURE0);
            }

            glActiveTexture(GL_TEXTURE1);
            glBindTexture(GL_TEXTURE_2D, ScratchTex);
            glActiveTexture(GL_TEXTURE0);
            GLuint prog = op.petal ? PetalProgram : LayerProgram;
            glUseProgram(prog);
            glUniform1i(glGetUniformLocation(prog, "uDest"), 1);
            glUniform1i(glGetUniformLocation(prog, "uSrc"), 0);
            glUniform1i(glGetUniformLocation(prog, "uAlphaTable"), 3);
            if (op.petal) glUniform1i(glGetUniformLocation(prog, "uPlan"), 2);
            glUniform4i(glGetUniformLocation(prog, "uOp"), op.dest_x, op.dest_y, op.w, op.h);
            glUniform4i(glGetUniformLocation(prog, "uClip"), op.clip_x, op.clip_y, op.clip_w, op.clip_h);
            if (!op.petal)
                glUniform4i(glGetUniformLocation(prog, "uSrcOff"),
                            op.projected ? op.src_off_x : 0, op.projected ? op.src_off_y : 0, 0, 0);
            glUniform1i(glGetUniformLocation(prog, "uType"), op.type);
            glUniform1i(glGetUniformLocation(prog, "uOpacity"), op.opacity);
            if (!op.petal)
            {
                glUniform1i(glGetUniformLocation(prog, "uCopy"), op.copy ? 1 : 0);
                glUniform1i(glGetUniformLocation(prog, "uFill"), op.fill ? 1 : 0);
                glUniform1i(glGetUniformLocation(prog, "uFillColor"), static_cast<int>(op.fill_color));
                glUniform1i(glGetUniformLocation(prog, "uOpaqueTarget"), op.opaque_target ? 1 : 0);
            }
            glUniform4f(glGetUniformLocation(prog, "uQuad"), -1.0f, -1.0f, 1.0f, 1.0f);
            glEnable(GL_SCISSOR_TEST);
            // The shader maps TVP screen y directly to gl_FragCoord.y, so the
            // scissor uses the same y (no flip).
            glScissor(op.dest_x, op.dest_y, op.w, op.h);
            glDrawArrays(GL_TRIANGLES, 0, 6);
            stats.draws++;
            if (op.copy) stats.copy_draws++;
            if (op.fill) stats.fill_draws++;
            GLenum err = glGetError();
            if (err != GL_NO_ERROR)
            {
                stats.gl_errors++;
                char buf[96];
                std::snprintf(buf, sizeof(buf), "gl error 0x%x at op %u", (unsigned)err, (unsigned)i);
                last_error = buf;
                ok = false;
                break;
            }
        }
        }

        glDisable(GL_SCISSOR_TEST);
        glActiveTexture(GL_TEXTURE0);
        glBindTexture(GL_TEXTURE_2D, 0);
        glUseProgram(0);
        glBindVertexArray(0);

        glBindFramebuffer(GL_READ_FRAMEBUFFER, fbo_read);
        glBindFramebuffer(GL_DRAW_FRAMEBUFFER, fbo_draw);
        glViewport(viewport[0], viewport[1], viewport[2], viewport[3]);
        glScissor(scissor[0], scissor[1], scissor[2], scissor[3]);
        if (scissor_on) glEnable(GL_SCISSOR_TEST); else glDisable(GL_SCISSOR_TEST);
        if (blend) glEnable(GL_BLEND); else glDisable(GL_BLEND);
        if (depth) glEnable(GL_DEPTH_TEST); else glDisable(GL_DEPTH_TEST);
        if (cull) glEnable(GL_CULL_FACE); else glDisable(GL_CULL_FACE);
        glColorMask(color_mask[0], color_mask[1], color_mask[2], color_mask[3]);
        glClearColor(clear_color[0], clear_color[1], clear_color[2], clear_color[3]);
        glUseProgram(program);
        glBindVertexArray(vao);
        glActiveTexture(GL_TEXTURE3); glBindTexture(GL_TEXTURE_2D, tex3);
        glActiveTexture(GL_TEXTURE2); glBindTexture(GL_TEXTURE_2D, tex2);
        glActiveTexture(GL_TEXTURE1); glBindTexture(GL_TEXTURE_2D, tex1);
        glActiveTexture(GL_TEXTURE0); glBindTexture(GL_TEXTURE_2D, tex0);
        glActiveTexture(active_tex);
        glPixelStorei(GL_UNPACK_ROW_LENGTH, unpack_row);
        glPixelStorei(GL_UNPACK_SKIP_PIXELS, unpack_px);
        glPixelStorei(GL_UNPACK_SKIP_ROWS, unpack_rows);
        glPixelStorei(GL_UNPACK_ALIGNMENT, unpack_align);
        if (!ok) { SessionValid = false; return false; }
        return true;
    }

    // R022-S02: raster one original QLIE projected quad into the retained raw
    // target.  xy is [A,B,C,D] in target pixels (already relative to the node
    // origin); (cx,cy,cw,ch) is the source rectangle.  Two passes reproduce the
    // original two affine-UV triangles and their overwrite order.  No blend,
    // no opacity and no present are applied here.
    bool RasterRawQuad(const SourceView &src, int w, int h, const double *xy,
                       double cx, double cy, double cw, double ch)
    {
        if (w <= 0 || h <= 0 || w > 1280 || h > 720 || !xy)
        { last_error = "bad raw target"; return false; }

        GLint fbo_read = 0, fbo_draw = 0, viewport[4] = {0, 0, 0, 0}, program = 0, vao = 0;
        GLint active_tex = GL_TEXTURE0, tex0 = 0, tex3 = 0;
        GLint unpack_row = 0, unpack_px = 0, unpack_rows = 0, unpack_align = 4;
        GLboolean scissor_on = glIsEnabled(GL_SCISSOR_TEST), blend = glIsEnabled(GL_BLEND);
        GLboolean depth = glIsEnabled(GL_DEPTH_TEST), cull = glIsEnabled(GL_CULL_FACE);
        GLboolean dither = glIsEnabled(GL_DITHER);
        GLboolean color_mask[4] = {GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE};
        GLfloat clear_color[4] = {0, 0, 0, 0};
        glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, &fbo_read);
        glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, &fbo_draw);
        glGetIntegerv(GL_VIEWPORT, viewport);
        glGetIntegerv(GL_CURRENT_PROGRAM, &program);
        glGetIntegerv(GL_VERTEX_ARRAY_BINDING, &vao);
        glGetIntegerv(GL_ACTIVE_TEXTURE, &active_tex);
        glGetBooleanv(GL_COLOR_WRITEMASK, color_mask);
        glGetFloatv(GL_COLOR_CLEAR_VALUE, clear_color);
        glActiveTexture(GL_TEXTURE0); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex0);
        glActiveTexture(GL_TEXTURE3); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex3);
        glGetIntegerv(GL_UNPACK_ROW_LENGTH, &unpack_row);
        glGetIntegerv(GL_UNPACK_SKIP_PIXELS, &unpack_px);
        glGetIntegerv(GL_UNPACK_SKIP_ROWS, &unpack_rows);
        glGetIntegerv(GL_UNPACK_ALIGNMENT, &unpack_align);

        bool ok = EnsureRawResources(w, h) && EnsureAlphaFallback();
        if (ok)
        {
            glActiveTexture(GL_TEXTURE3);
            glBindTexture(GL_TEXTURE_2D, AlphaFallbackTex);
            glActiveTexture(GL_TEXTURE0);
            glBindFramebuffer(GL_FRAMEBUFFER, FboRaw);
            glViewport(0, 0, w, h);
            glDisable(GL_SCISSOR_TEST);
            glDisable(GL_BLEND);
            glDisable(GL_DEPTH_TEST);
            glDisable(GL_CULL_FACE);
            glDisable(GL_DITHER);
            glColorMask(GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
            glClearColor(0.0f, 0.0f, 0.0f, 0.0f);
            glClear(GL_COLOR_BUFFER_BIT);

            glActiveTexture(GL_TEXTURE0);
            glBindTexture(GL_TEXTURE_2D, SrcTex);
            if (!Upload(src)) { last_error = "raw source upload"; ok = false; }

            if (ok)
            {
                glBindVertexArray(Vao);
                glUseProgram(RawQuadProgram);
                glUniform1i(glGetUniformLocation(RawQuadProgram, "uSrc"), 0);
                glUniform1i(glGetUniformLocation(RawQuadProgram, "uAlphaTable"), 3);
                glUniform4i(glGetUniformLocation(RawQuadProgram, "uSrcSize"), src.w, src.h, 0, 0);
                glUniform4f(glGetUniformLocation(RawQuadProgram, "uQuad"), -1.0f, -1.0f, 1.0f, 1.0f);
                for (int tri = 0; tri < 2 && ok; ++tri)
                {
                    int ia = 0, ib = tri ? 2 : 1, ic = tri ? 3 : 2;
                    glUniform4f(glGetUniformLocation(RawQuadProgram, "uP01"),
                                static_cast<float>(xy[ia * 2]), static_cast<float>(xy[ia * 2 + 1]),
                                static_cast<float>(xy[ib * 2]), static_cast<float>(xy[ib * 2 + 1]));
                    glUniform4f(glGetUniformLocation(RawQuadProgram, "uP2"),
                                static_cast<float>(xy[ic * 2]), static_cast<float>(xy[ic * 2 + 1]), 0.0f, 0.0f);
                    const double bux = cx + cw;
                    const double buy = tri ? cy + ch : cy;
                    const double cux = tri ? cx : cx + cw;
                    const double cuy = cy + ch;
                    glUniform4f(glGetUniformLocation(RawQuadProgram, "uUV01"),
                                static_cast<float>(cx), static_cast<float>(cy),
                                static_cast<float>(bux), static_cast<float>(buy));
                    glUniform4f(glGetUniformLocation(RawQuadProgram, "uUV2"),
                                static_cast<float>(cux), static_cast<float>(cuy), 0.0f, 0.0f);
                    glDrawArrays(GL_TRIANGLES, 0, 6);
                    stats.raw_draws++;
                    GLenum err = glGetError();
                    if (err != GL_NO_ERROR)
                    {
                        stats.gl_errors++;
                        char buf[96];
                        std::snprintf(buf, sizeof(buf), "raw gl error 0x%x at triangle %d", (unsigned)err, tri);
                        last_error = buf;
                        ok = false;
                    }
                }
            }
        }

        glDisable(GL_SCISSOR_TEST);
        glBindVertexArray(0);
        glUseProgram(0);
        glBindFramebuffer(GL_READ_FRAMEBUFFER, fbo_read);
        glBindFramebuffer(GL_DRAW_FRAMEBUFFER, fbo_draw);
        glViewport(viewport[0], viewport[1], viewport[2], viewport[3]);
        if (scissor_on) glEnable(GL_SCISSOR_TEST); else glDisable(GL_SCISSOR_TEST);
        if (blend) glEnable(GL_BLEND); else glDisable(GL_BLEND);
        if (depth) glEnable(GL_DEPTH_TEST); else glDisable(GL_DEPTH_TEST);
        if (cull) glEnable(GL_CULL_FACE); else glDisable(GL_CULL_FACE);
        if (dither) glEnable(GL_DITHER); else glDisable(GL_DITHER);
        glColorMask(color_mask[0], color_mask[1], color_mask[2], color_mask[3]);
        glClearColor(clear_color[0], clear_color[1], clear_color[2], clear_color[3]);
        glUseProgram(program);
        glBindVertexArray(vao);
        glActiveTexture(GL_TEXTURE3); glBindTexture(GL_TEXTURE_2D, tex3);
        glActiveTexture(GL_TEXTURE0); glBindTexture(GL_TEXTURE_2D, tex0);
        glActiveTexture(active_tex);
        glPixelStorei(GL_UNPACK_ROW_LENGTH, unpack_row);
        glPixelStorei(GL_UNPACK_SKIP_PIXELS, unpack_px);
        glPixelStorei(GL_UNPACK_SKIP_ROWS, unpack_rows);
        glPixelStorei(GL_UNPACK_ALIGNMENT, unpack_align);
        return ok;
    }

    // Independent correctness readback.  The target texture row 0 is CPU top
    // row (the raw pass maps gl_FragCoord directly), so glReadPixels row 0 is
    // CPU row 0.  Normal rendering never calls this.
    bool ReadRawQuad(uint8_t *dst, int pitch, int w, int h)
    {
        if (!dst || w <= 0 || h <= 0 || w != RawW || h != RawH) { last_error = "raw readback size"; return false; }
        GLint fbo_read = 0, fbo_draw = 0, pack_align = 4;
        glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, &fbo_read);
        glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, &fbo_draw);
        glGetIntegerv(GL_PACK_ALIGNMENT, &pack_align);
        glBindFramebuffer(GL_READ_FRAMEBUFFER, FboRaw);
        glPixelStorei(GL_PACK_ALIGNMENT, 4);
        bool ok = true;
        if (pitch == w * 4)
        {
            glReadPixels(0, 0, w, h, GL_RGBA, GL_UNSIGNED_BYTE, dst);
        }
        else
        {
            std::vector<uint8_t> tmp(static_cast<size_t>(w) * h * 4);
            glReadPixels(0, 0, w, h, GL_RGBA, GL_UNSIGNED_BYTE, tmp.data());
            for (int y = 0; y < h; ++y)
                std::memcpy(dst + static_cast<size_t>(y) * pitch,
                            tmp.data() + static_cast<size_t>(y) * w * 4, static_cast<size_t>(w) * 4);
        }
        if (glGetError() != GL_NO_ERROR) { stats.gl_errors++; last_error = "raw readback"; ok = false; }
        glPixelStorei(GL_PACK_ALIGNMENT, pack_align);
        glBindFramebuffer(GL_READ_FRAMEBUFFER, fbo_read);
        glBindFramebuffer(GL_DRAW_FRAMEBUFFER, fbo_draw);
        stats.raw_readbacks++;
        return ok;
    }

    GLuint RawQuadTexture() const { return RawTex; }

    // Present the retained surface.  position is the original TVP
    // [left-top, left-bottom, right-top, right-bottom] NDC array.
    void Present(const float *position, int surface_w, int surface_h, bool blend_over = false)
    {
        GLuint present_program = blend_over ? PresentAlphaProgram : PresentProgram;
        if (!SessionValid || !present_program || !SurfaceTex || !Vao) return;
        if (!EnsureAlphaFallback()) return;
        GLint fbo_read = 0, fbo_draw = 0, viewport[4] = {0, 0, 0, 0}, program = 0, vao = 0;
        GLint active_tex = GL_TEXTURE0, tex0 = 0, tex3 = 0;
        GLboolean blend = glIsEnabled(GL_BLEND), depth = glIsEnabled(GL_DEPTH_TEST);
        GLboolean cull = glIsEnabled(GL_CULL_FACE), scissor_on = glIsEnabled(GL_SCISSOR_TEST);
        GLboolean color_mask[4] = {GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE};
        GLfloat clear_color[4] = {0, 0, 0, 0};
        glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, &fbo_read);
        glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, &fbo_draw);
        glGetIntegerv(GL_VIEWPORT, viewport);
        glGetIntegerv(GL_CURRENT_PROGRAM, &program);
        glGetIntegerv(GL_VERTEX_ARRAY_BINDING, &vao);
        glGetIntegerv(GL_ACTIVE_TEXTURE, &active_tex);
        glGetBooleanv(GL_COLOR_WRITEMASK, color_mask);
        glGetFloatv(GL_COLOR_CLEAR_VALUE, clear_color);
        glActiveTexture(GL_TEXTURE0); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex0);
        glActiveTexture(GL_TEXTURE3); glGetIntegerv(GL_TEXTURE_BINDING_2D, &tex3);

        glBindFramebuffer(GL_FRAMEBUFFER, 0);
        glViewport(0, 0, surface_w, surface_h);
        glDisable(GL_SCISSOR_TEST);
        if (blend_over) {
            glEnable(GL_BLEND);
            glBlendFuncSeparate(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA, GL_ONE, GL_ONE_MINUS_SRC_ALPHA);
        } else {
            glDisable(GL_BLEND);
        }
        glDisable(GL_DEPTH_TEST);
        glDisable(GL_CULL_FACE);
        glColorMask(GL_TRUE, GL_TRUE, GL_TRUE, GL_TRUE);
        glUseProgram(present_program);
        glActiveTexture(GL_TEXTURE0);
        glBindTexture(GL_TEXTURE_2D, SurfaceTex);
        glActiveTexture(GL_TEXTURE3);
        glBindTexture(GL_TEXTURE_2D, AlphaFallbackTex);
        glActiveTexture(GL_TEXTURE0);
        glUniform1i(glGetUniformLocation(present_program, "uTex"), 0);
        glUniform1i(glGetUniformLocation(present_program, "uAlphaTable"), 3);
        float left = position ? position[0] : -1.0f;
        float right = position ? position[4] : 1.0f;
        float bottom = position ? position[1] : -1.0f;
        float top = position ? position[3] : 1.0f;
        glUniform4f(glGetUniformLocation(present_program, "uRect"), left, bottom, right, top);
        glBindVertexArray(Vao);
        glDrawArrays(GL_TRIANGLES, 0, 6);

        glBindVertexArray(vao);
        glUseProgram(program);
        glActiveTexture(GL_TEXTURE3);
        glBindTexture(GL_TEXTURE_2D, tex3);
        glActiveTexture(GL_TEXTURE0);
        glBindTexture(GL_TEXTURE_2D, tex0);
        glActiveTexture(active_tex);
        glBindFramebuffer(GL_READ_FRAMEBUFFER, fbo_read);
        glBindFramebuffer(GL_DRAW_FRAMEBUFFER, fbo_draw);
        glViewport(viewport[0], viewport[1], viewport[2], viewport[3]);
        if (scissor_on) glEnable(GL_SCISSOR_TEST); else glDisable(GL_SCISSOR_TEST);
        if (blend) glEnable(GL_BLEND); else glDisable(GL_BLEND);
        if (depth) glEnable(GL_DEPTH_TEST); else glDisable(GL_DEPTH_TEST);
        if (cull) glEnable(GL_CULL_FACE); else glDisable(GL_CULL_FACE);
        glColorMask(color_mask[0], color_mask[1], color_mask[2], color_mask[3]);
        glClearColor(clear_color[0], clear_color[1], clear_color[2], clear_color[3]);
    }

    void Release()
    {
        if (SurfaceTex) glDeleteTextures(1, &SurfaceTex);
        if (ScratchTex) glDeleteTextures(1, &ScratchTex);
        if (SrcTex) glDeleteTextures(1, &SrcTex);
        if (PlanTex) glDeleteTextures(1, &PlanTex);
        if (RawTex) glDeleteTextures(1, &RawTex);
        if (AlphaTableTex) glDeleteTextures(1, &AlphaTableTex);
        if (AlphaFallbackTex) glDeleteTextures(1, &AlphaFallbackTex);
        if (FboSurface) glDeleteFramebuffers(1, &FboSurface);
        if (FboScratch) glDeleteFramebuffers(1, &FboScratch);
        if (FboRaw) glDeleteFramebuffers(1, &FboRaw);
        if (Vao) glDeleteVertexArrays(1, &Vao);
        if (LayerProgram) glDeleteProgram(LayerProgram);
        if (PetalProgram) glDeleteProgram(PetalProgram);
        if (PresentProgram) glDeleteProgram(PresentProgram);
        if (PresentAlphaProgram) glDeleteProgram(PresentAlphaProgram);
        SurfaceTex = ScratchTex = SrcTex = PlanTex = 0;
        FboSurface = FboScratch = 0; Vao = 0;
        LayerProgram = PetalProgram = PresentProgram = PresentAlphaProgram = 0;
        RawQuadProgram = 0; RawTex = 0; FboRaw = 0; RawW = RawH = 0;
        AlphaTableTex = AlphaFallbackTex = 0; AlphaTableDirty = true;
        CurW = CurH = 0; SessionValid = false;
    }

private:
    GLuint SurfaceTex = 0, ScratchTex = 0, SrcTex = 0, PlanTex = 0;
    GLuint FboSurface = 0, FboScratch = 0, Vao = 0;
    GLuint LayerProgram = 0, PetalProgram = 0, PresentProgram = 0, PresentAlphaProgram = 0;
    GLuint RawQuadProgram = 0, RawTex = 0, FboRaw = 0;
    GLuint AlphaTableTex = 0, AlphaFallbackTex = 0;
    std::vector<uint8_t> AlphaTableRG;
    bool AlphaTablesSet = false, AlphaTableDirty = true;
    int CurW = 0, CurH = 0, RawW = 0, RawH = 0;
    int SrcW = -1, SrcH = -1;

    bool EnsureAlphaFallback()
    {
        if (!EnsureResources()) return false;
        if (AlphaFallbackTex) return true;
        static const uint8_t zero[2] = {0, 0};
        GLint active = GL_TEXTURE0, align = 4, prev3 = 0;
        GLint unpack_row = 0, unpack_px = 0, unpack_rows = 0;
        glGetIntegerv(GL_ACTIVE_TEXTURE, &active);
        glGetIntegerv(GL_UNPACK_ALIGNMENT, &align);
        glGetIntegerv(GL_UNPACK_ROW_LENGTH, &unpack_row);
        glGetIntegerv(GL_UNPACK_SKIP_PIXELS, &unpack_px);
        glGetIntegerv(GL_UNPACK_SKIP_ROWS, &unpack_rows);
        glActiveTexture(GL_TEXTURE3);
        glGetIntegerv(GL_TEXTURE_BINDING_2D, &prev3);
        glGenTextures(1, &AlphaFallbackTex);
        if (!AlphaFallbackTex) { last_error = "alpha fallback glGen failed"; glActiveTexture(active); return false; }
        glBindTexture(GL_TEXTURE_2D, AlphaFallbackTex);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
        glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
        glPixelStorei(GL_UNPACK_SKIP_PIXELS, 0);
        glPixelStorei(GL_UNPACK_SKIP_ROWS, 0);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RG8UI, 1, 1, 0, GL_RG_INTEGER, GL_UNSIGNED_BYTE, zero);
        GLenum upload_err = glGetError();
        if (upload_err != GL_NO_ERROR)
        {
            glDeleteTextures(1, &AlphaFallbackTex);
            AlphaFallbackTex = 0;
            stats.gl_errors++;
            last_error = "alpha fallback upload failed";
        }
        glPixelStorei(GL_UNPACK_ALIGNMENT, align);
        glPixelStorei(GL_UNPACK_ROW_LENGTH, unpack_row);
        glPixelStorei(GL_UNPACK_SKIP_PIXELS, unpack_px);
        glPixelStorei(GL_UNPACK_SKIP_ROWS, unpack_rows);
        glBindTexture(GL_TEXTURE_2D, prev3);
        glActiveTexture(active);
        return upload_err == GL_NO_ERROR;
    }

    bool EnsureAlphaTable()
    {
        if (!AlphaTablesSet) { last_error = "alpha tables not supplied"; return false; }
        if (!EnsureAlphaFallback()) return false;
        GLint active = GL_TEXTURE0;
        GLint unpack_align = 4, unpack_row = 0, unpack_px = 0, unpack_rows = 0;
        glGetIntegerv(GL_ACTIVE_TEXTURE, &active);
        glGetIntegerv(GL_UNPACK_ALIGNMENT, &unpack_align);
        glGetIntegerv(GL_UNPACK_ROW_LENGTH, &unpack_row);
        glGetIntegerv(GL_UNPACK_SKIP_PIXELS, &unpack_px);
        glGetIntegerv(GL_UNPACK_SKIP_ROWS, &unpack_rows);
        glActiveTexture(GL_TEXTURE3);
        if (!AlphaTableTex)
        {
            glGenTextures(1, &AlphaTableTex);
            if (!AlphaTableTex) { last_error = "alpha table glGen failed"; glActiveTexture(active); return false; }
            AlphaTableDirty = true;
        }
        glBindTexture(GL_TEXTURE_2D, AlphaTableTex);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        bool ok = true;
        if (AlphaTableDirty)
        {
            glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
            glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
            glPixelStorei(GL_UNPACK_SKIP_PIXELS, 0);
            glPixelStorei(GL_UNPACK_SKIP_ROWS, 0);
            glTexImage2D(GL_TEXTURE_2D, 0, GL_RG8UI, 256, 256, 0,
                         GL_RG_INTEGER, GL_UNSIGNED_BYTE, AlphaTableRG.data());
            GLenum upload_err = glGetError();
            if (upload_err == GL_NO_ERROR)
            {
                stats.alpha_table_uploads++;
                stats.alpha_table_upload_bytes += static_cast<int>(AlphaTableRG.size());
                AlphaTableDirty = false;
            }
            else
            {
                stats.gl_errors++;
                last_error = "alpha table upload failed";
                ok = false;
            }
        }
        glPixelStorei(GL_UNPACK_ALIGNMENT, unpack_align);
        glPixelStorei(GL_UNPACK_ROW_LENGTH, unpack_row);
        glPixelStorei(GL_UNPACK_SKIP_PIXELS, unpack_px);
        glPixelStorei(GL_UNPACK_SKIP_ROWS, unpack_rows);
        glActiveTexture(active);
        return ok && glGetError() == GL_NO_ERROR;
    }

    bool EnsureRawResources(int w, int h)
    {
        if (!EnsureResources()) return false;
        if (!RawQuadProgram)
        {
            RawQuadProgram = BuildProgram(kRawQuadBody);
            if (!RawQuadProgram) { last_error = "raw program build"; return false; }
            stats.programs_built++;
        }
        if (!RawTex) glGenTextures(1, &RawTex);
        if (!FboRaw) glGenFramebuffers(1, &FboRaw);
        if (!RawTex || !FboRaw) { last_error = "raw glGen* returned 0"; return false; }
        if (RawW != w || RawH != h)
        {
            glBindTexture(GL_TEXTURE_2D, RawTex);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
            glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8, w, h, 0, GL_RGBA, GL_UNSIGNED_BYTE, nullptr);
            glBindFramebuffer(GL_FRAMEBUFFER, FboRaw);
            glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, RawTex, 0);
            if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE)
            { last_error = "raw FBO incomplete"; return false; }
            glBindFramebuffer(GL_FRAMEBUFFER, 0);
            RawW = w; RawH = h;
        }
        return true;
    }

    static GLuint Compile(const char *header, const char *body, GLenum type)
    {
        std::string src = std::string(header) + body;
        GLuint sh = glCreateShader(type);
        if (!sh) return 0;
        const char *p = src.c_str();
        glShaderSource(sh, 1, &p, nullptr);
        glCompileShader(sh);
        GLint ok = 0;
        glGetShaderiv(sh, GL_COMPILE_STATUS, &ok);
        if (!ok)
        {
            // Preserve the driver's diagnostics for the caller's log.
            char log[4096] = {0};
            GLsizei len = 0;
            glGetShaderInfoLog(sh, sizeof(log) - 1, &len, log);
            std::fprintf(stderr, "TsukiTitleGpu shader compile failed:\n%s\n", log);
            glDeleteShader(sh);
            return 0;
        }
        return sh;
    }

    static const char *Header()
    {
#if defined(TSUKI_TITLE_GL_DESKTOP)
        return kDesktopHeader;
#else
        return kGlesHeader;
#endif
    }

    GLuint BuildProgramPair(const char *vs_body, const char *fs_body)
    {
        GLuint v = Compile(Header(), vs_body, GL_VERTEX_SHADER);
        std::string common = std::string(kBlendCommon) + fs_body;
        GLuint f = Compile(Header(), common.c_str(), GL_FRAGMENT_SHADER);
        if (!v || !f) { if (v) glDeleteShader(v); if (f) glDeleteShader(f); return 0; }
        GLuint prog = glCreateProgram();
        glAttachShader(prog, v);
        glAttachShader(prog, f);
        glLinkProgram(prog);
        glDeleteShader(v);
        glDeleteShader(f);
        GLint ok = 0;
        glGetProgramiv(prog, GL_LINK_STATUS, &ok);
        if (!ok)
        {
            char log[4096] = {0};
            GLsizei len = 0;
            glGetProgramInfoLog(prog, sizeof(log) - 1, &len, log);
            std::fprintf(stderr, "TsukiTitleGpu program link failed:\n%s\n", log);
            glDeleteProgram(prog);
            return 0;
        }
        return prog;
    }

    GLuint BuildProgram(const char *fs_body)
    {
        return BuildProgramPair(kVertexBody, fs_body);
    }

    bool Upload(const SourceView &s)
    {
        if (!s.bits || s.w <= 0 || s.h <= 0 || s.pitch == 0 || (s.pitch % 4) != 0) return false;
        const int64_t abs_pitch = s.pitch < 0 ? -static_cast<int64_t>(s.pitch)
                                              : static_cast<int64_t>(s.pitch);
        const int64_t row_bytes = static_cast<int64_t>(s.w) * 4;
        if (abs_pitch < row_bytes) return false;
        // texelFetch indexes the uploaded rows directly: uploaded row 0 is the
        // first logical source row (TVP top-down), so no vertical flip is applied.
        glPixelStorei(GL_UNPACK_ALIGNMENT, 4);
        glPixelStorei(GL_UNPACK_ROW_LENGTH, s.pitch > 0 ? s.pitch / 4 : 0);
        glPixelStorei(GL_UNPACK_SKIP_PIXELS, 0);
        glPixelStorei(GL_UNPACK_SKIP_ROWS, 0);
        const uint8_t *base = s.bits + static_cast<std::ptrdiff_t>(s.y) * s.pitch +
                              static_cast<std::ptrdiff_t>(s.x) * 4;
        std::vector<uint8_t> repack;
        if (s.pitch < 0)
        {
            const uint64_t bytes64 = static_cast<uint64_t>(s.w) * s.h * 4u;
            if (bytes64 > static_cast<uint64_t>(SIZE_MAX)) return false;
            try
            {
                repack.resize(static_cast<size_t>(bytes64));
                for (int row = 0; row < s.h; ++row)
                    std::memcpy(repack.data() + static_cast<size_t>(row) * row_bytes,
                                base + static_cast<std::ptrdiff_t>(row) * s.pitch,
                                static_cast<size_t>(row_bytes));
            }
            catch (...)
            {
                last_error = "negative pitch repack allocation failed";
                return false;
            }
            base = repack.data();
            glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
            stats.repack_uploads++;
            stats.repack_bytes += static_cast<int>(bytes64);
        }
        if (s.w != SrcW || s.h != SrcH)
        {
            glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8, s.w, s.h, 0, GL_RGBA, GL_UNSIGNED_BYTE, base);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
            glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
            SrcW = s.w; SrcH = s.h;
        }
        else
        {
            glTexSubImage2D(GL_TEXTURE_2D, 0, 0, 0, s.w, s.h, GL_RGBA, GL_UNSIGNED_BYTE, base);
        }
        glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
        stats.uploads++;
        stats.upload_bytes += s.w * s.h * 4;
        return glGetError() == GL_NO_ERROR;
    }
};

} // namespace TsukiTitleGpuGl
