#!/usr/bin/env python3
"""R016 desktop-OpenGL sentinel for the QLIE node raster.

This is a host desktop GL 3.3 test of the *shader math* used by the Android
GLES 3.0 path.  It does not prove Android GLES behaviour and it is not a phone
performance result.  It isolates the per-node raster stage: the FBO is cleared
to transparent, blending is disabled, and the readback is compared byte-for-byte
with the CPU reference (TsukiQlieQuad for projected quads, the TVP 8-bit
bilinear formula for affine quads).

Usage:
  py -3.14 -X utf8 pipeline/verify_r016_gpu_sentinel.py --out <report.json>
"""
from __future__ import annotations

import argparse
import ctypes
import ctypes.wintypes as wt
import json
import math
import os
import struct
import sys
from pathlib import Path

from PIL import Image

AUDIT = Path(__file__).resolve().parents[1]
P_SAKURA = AUDIT / "runtime/run/data/image/qabmp/d8526dbd9a4712d2b20e93c32725672837740642f02619f993fd14df09d87ad1.png"
EC02 = AUDIT / "dpng_fixed/data2/画像/bg/ec02.png"

VERT = """#version 330 core
layout(location=0) in vec2 aPos;
layout(location=1) in vec2 aUv;
uniform vec2 uScreen;
out vec2 vUv;
void main(){
  vUv=aUv;
  vec2 p=(aPos/uScreen)*2.0-1.0;
  gl_Position=vec4(p.x,-p.y,0.0,1.0);
}
"""

FRAG = """#version 330 core
uniform usampler2D uTex;
uniform int uProjected;
uniform float uOpacity;
in vec2 vUv;
out vec4 oColor;
uvec4 fetch(ivec2 p){
  ivec2 s=textureSize(uTex,0);
  if(p.x<0||p.y<0||p.x>=s.x||p.y>=s.y)return uvec4(0u);
  return texelFetch(uTex,p,0).bgra;
}
uvec4 mix8(uvec4 a,uvec4 b,int r){
  return uvec4(int(a.r)+((int(b.r)-int(a.r))*r>>8),
               int(a.g)+((int(b.g)-int(a.g))*r>>8),
               int(a.b)+((int(b.b)-int(a.b))*r>>8),
               int(a.a)+((int(b.a)-int(a.a))*r>>8));
}
void main(){
  vec2 uv=vUv;
  uvec4 outv;
  if(uProjected==1){
    uv-=vec2(0.5);
    if(abs(uv.x-round(uv.x))<1e-4)uv.x=round(uv.x);
    if(abs(uv.y-round(uv.y))<1e-4)uv.y=round(uv.y);
    ivec2 i=ivec2(floor(uv));
    int fx=clamp(int((uv.x-float(i.x))*128.0),0,127);
    int fy=clamp(int((uv.y-float(i.y))*128.0),0,127);
    uvec4 p00=fetch(i),p10=fetch(i+ivec2(1,0)),p01=fetch(i+ivec2(0,1)),p11=fetch(i+ivec2(1,1));
    int t0=(int(p00.r)*(128-fx)+int(p10.r)*fx)>>7, b0=(int(p01.r)*(128-fx)+int(p11.r)*fx)>>7;
    int t1=(int(p00.g)*(128-fx)+int(p10.g)*fx)>>7, b1=(int(p01.g)*(128-fx)+int(p11.g)*fx)>>7;
    int t2=(int(p00.b)*(128-fx)+int(p10.b)*fx)>>7, b2=(int(p01.b)*(128-fx)+int(p11.b)*fx)>>7;
    int t3=(int(p00.a)*(128-fx)+int(p10.a)*fx)>>7, b3=(int(p01.a)*(128-fx)+int(p11.a)*fx)>>7;
    outv=uvec4(uint((t0*(128-fy)+b0*fy)>>7),uint((t1*(128-fy)+b1*fy)>>7),
               uint((t2*(128-fy)+b2*fy)>>7),uint((t3*(128-fy)+b3*fy)>>7));
  }else{
    ivec2 i=ivec2(floor(uv));
    vec2 f=uv-floor(uv);
    int fx=int(f.x*256.0); fx+=fx>>7;
    int fy=int(f.y*256.0); fy+=fy>>7;
    uvec4 c00=fetch(i),c10=fetch(i+ivec2(1,0)),c01=fetch(i+ivec2(0,1)),c11=fetch(i+ivec2(1,1));
    outv=mix8(mix8(c00,c10,fx),mix8(c01,c11,fx),fy);
  }
  vec4 c=vec4(outv)/255.0;
  c.a*=uOpacity;
  oColor=c;
}
"""


class GL:
    def __init__(self):
        self.user32 = ctypes.WinDLL("user32", use_last_error=True)
        self.gdi32 = ctypes.WinDLL("gdi32", use_last_error=True)
        self.opengl32 = ctypes.WinDLL("opengl32", use_last_error=True)
        self.kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
        self._create_window()
        self._load()

    def _create_window(self):
        u, g, k = self.user32, self.gdi32, self.kernel32
        WNDPROC = ctypes.WINFUNCTYPE(ctypes.c_long, wt.HWND, ctypes.c_uint, wt.WPARAM, wt.LPARAM)

        class WNDCLASS(ctypes.Structure):
            _fields_ = [("style", ctypes.c_uint), ("lpfnWndProc", WNDPROC),
                        ("cbClsExtra", ctypes.c_int), ("cbWndExtra", ctypes.c_int),
                        ("hInstance", wt.HINSTANCE), ("hIcon", wt.HICON),
                        ("hCursor", wt.HANDLE), ("hbrBackground", wt.HBRUSH),
                        ("lpszMenuName", wt.LPCWSTR), ("lpszClassName", wt.LPCWSTR)]

        class PFD(ctypes.Structure):
            _fields_ = [("nSize", ctypes.c_ushort), ("nVersion", ctypes.c_ushort),
                        ("dwFlags", ctypes.c_ulong), ("iPixelType", ctypes.c_ubyte),
                        ("cColorBits", ctypes.c_ubyte), ("cRedBits", ctypes.c_ubyte),
                        ("cRedShift", ctypes.c_ubyte), ("cGreenBits", ctypes.c_ubyte),
                        ("cGreenShift", ctypes.c_ubyte), ("cBlueBits", ctypes.c_ubyte),
                        ("cBlueShift", ctypes.c_ubyte), ("cAlphaBits", ctypes.c_ubyte),
                        ("cAlphaShift", ctypes.c_ubyte), ("cAccumBits", ctypes.c_ubyte),
                        ("cAccumRedBits", ctypes.c_ubyte), ("cAccumGreenBits", ctypes.c_ubyte),
                        ("cAccumBlueBits", ctypes.c_ubyte), ("cAccumAlphaBits", ctypes.c_ubyte),
                        ("cDepthBits", ctypes.c_ubyte), ("cStencilBits", ctypes.c_ubyte),
                        ("cAuxBuffers", ctypes.c_ubyte), ("iLayerType", ctypes.c_ubyte),
                        ("bReserved", ctypes.c_ubyte), ("dwLayerMask", ctypes.c_ulong),
                        ("dwVisibleMask", ctypes.c_ulong), ("dwDamageMask", ctypes.c_ulong)]

        u.DefWindowProcW.restype = ctypes.c_long
        u.DefWindowProcW.argtypes = [wt.HWND, ctypes.c_uint, wt.WPARAM, wt.LPARAM]
        self._proc = WNDPROC(lambda h, m, w, l: u.DefWindowProcW(h, m, w, l))
        hinst = k.GetModuleHandleW(None)
        wc = WNDCLASS()
        wc.style = 0x20
        wc.lpfnWndProc = self._proc
        wc.hInstance = hinst
        wc.lpszClassName = "TsukiR016GL"
        u.RegisterClassW(ctypes.byref(wc))
        self.hwnd = u.CreateWindowExW(0, "TsukiR016GL", "r016", 0x10CF0000, 20, 20, 64, 64, None, None, hinst, None)
        u.ShowWindow(self.hwnd, 1)
        u.UpdateWindow(self.hwnd)
        u.GetDC.restype = wt.HDC
        u.GetDC.argtypes = [wt.HWND]
        self.hdc = u.GetDC(self.hwnd)
        pfd = PFD()
        pfd.nSize = ctypes.sizeof(pfd)
        pfd.nVersion = 1
        pfd.dwFlags = 4 | 0x20 | 1
        pfd.cColorBits = 32
        pfd.cAlphaBits = 8
        pfd.cDepthBits = 24
        g.ChoosePixelFormat.argtypes = [wt.HDC, ctypes.c_void_p]
        g.ChoosePixelFormat.restype = ctypes.c_int
        g.SetPixelFormat.argtypes = [wt.HDC, ctypes.c_int, ctypes.c_void_p]
        g.SetPixelFormat.restype = ctypes.c_int
        pf = g.ChoosePixelFormat(self.hdc, ctypes.byref(pfd))
        if not pf or not g.SetPixelFormat(self.hdc, pf, ctypes.byref(pfd)):
            raise RuntimeError("SetPixelFormat failed")
        self.opengl32.wglCreateContext.restype = ctypes.c_void_p
        self.opengl32.wglCreateContext.argtypes = [wt.HDC]
        self.ctx = self.opengl32.wglCreateContext(self.hdc)
        if not self.ctx:
            raise RuntimeError("wglCreateContext failed")
        self.opengl32.wglMakeCurrent.restype = ctypes.c_int
        self.opengl32.wglMakeCurrent.argtypes = [wt.HDC, ctypes.c_void_p]
        if not self.opengl32.wglMakeCurrent(self.hdc, self.ctx):
            raise RuntimeError("wglMakeCurrent failed")

    def _load(self):
        o = self.opengl32
        o.wglGetProcAddress.restype = ctypes.c_void_p
        o.wglGetProcAddress.argtypes = [ctypes.c_char_p]

        def fn(name, restype, argtypes):
            addr = o.wglGetProcAddress(name.encode())
            if not addr:
                raise RuntimeError("missing GL function " + name)
            return ctypes.CFUNCTYPE(restype, *argtypes)(addr)

        c = ctypes
        self.glGetString = o.glGetString
        self.glGetString.restype = c.c_char_p
        self.glGetString.argtypes = [c.c_uint]
        self.glGenTextures = o.glGenTextures
        self.glGenTextures.argtypes = [c.c_int, c.POINTER(c.c_uint)]
        self.glBindTexture = o.glBindTexture
        self.glBindTexture.argtypes = [c.c_uint, c.c_uint]
        self.glTexParameteri = o.glTexParameteri
        self.glTexParameteri.argtypes = [c.c_uint, c.c_uint, c.c_int]
        self.glTexImage2D = o.glTexImage2D
        self.glTexImage2D.argtypes = [c.c_uint, c.c_int, c.c_int, c.c_int, c.c_int, c.c_int,
                                      c.c_uint, c.c_uint, c.c_void_p]
        self.glViewport = o.glViewport
        self.glViewport.argtypes = [c.c_int, c.c_int, c.c_int, c.c_int]
        self.glClearColor = o.glClearColor
        self.glClearColor.argtypes = [c.c_float, c.c_float, c.c_float, c.c_float]
        self.glClear = o.glClear
        self.glClear.argtypes = [c.c_uint]
        self.glReadPixels = o.glReadPixels
        self.glReadPixels.argtypes = [c.c_int, c.c_int, c.c_int, c.c_int, c.c_uint, c.c_uint, c.c_void_p]
        self.glDrawArrays = o.glDrawArrays
        self.glDrawArrays.argtypes = [c.c_uint, c.c_int, c.c_int]
        self.glDisable = o.glDisable
        self.glDisable.argtypes = [c.c_uint]
        self.glEnable = o.glEnable
        self.glEnable.argtypes = [c.c_uint]
        self.glFinish = o.glFinish
        self.glPixelStorei = o.glPixelStorei
        self.glPixelStorei.argtypes = [c.c_uint, c.c_int]

        self.glCreateShader = fn("glCreateShader", c.c_uint, [c.c_uint])
        self.glShaderSource = fn("glShaderSource", None, [c.c_uint, c.c_int, c.POINTER(c.c_char_p), c.POINTER(c.c_int)])
        self.glCompileShader = fn("glCompileShader", None, [c.c_uint])
        self.glGetShaderiv = fn("glGetShaderiv", None, [c.c_uint, c.c_uint, c.POINTER(c.c_int)])
        self.glGetShaderInfoLog = fn("glGetShaderInfoLog", None, [c.c_uint, c.c_int, c.POINTER(c.c_int), c.c_char_p])
        self.glCreateProgram = fn("glCreateProgram", c.c_uint, [])
        self.glAttachShader = fn("glAttachShader", None, [c.c_uint, c.c_uint])
        self.glLinkProgram = fn("glLinkProgram", None, [c.c_uint])
        self.glGetProgramiv = fn("glGetProgramiv", None, [c.c_uint, c.c_uint, c.POINTER(c.c_int)])
        self.glUseProgram = fn("glUseProgram", None, [c.c_uint])
        self.glGetUniformLocation = fn("glGetUniformLocation", c.c_int, [c.c_uint, c.c_char_p])
        self.glUniform1i = fn("glUniform1i", None, [c.c_int, c.c_int])
        self.glUniform1f = fn("glUniform1f", None, [c.c_int, c.c_float])
        self.glUniform2f = fn("glUniform2f", None, [c.c_int, c.c_float, c.c_float])
        self.glGenBuffers = fn("glGenBuffers", None, [c.c_int, c.POINTER(c.c_uint)])
        self.glBindBuffer = fn("glBindBuffer", None, [c.c_uint, c.c_uint])
        self.glBufferData = fn("glBufferData", None, [c.c_uint, c.c_ssize_t, c.c_void_p, c.c_uint])
        self.glVertexAttribPointer = fn("glVertexAttribPointer", None, [c.c_uint, c.c_int, c.c_uint, c.c_ubyte, c.c_int, c.c_void_p])
        self.glEnableVertexAttribArray = fn("glEnableVertexAttribArray", None, [c.c_uint])
        self.glGenVertexArrays = fn("glGenVertexArrays", None, [c.c_int, c.POINTER(c.c_uint)])
        self.glBindVertexArray = fn("glBindVertexArray", None, [c.c_uint])
        self.glGenFramebuffers = fn("glGenFramebuffers", None, [c.c_int, c.POINTER(c.c_uint)])
        self.glBindFramebuffer = fn("glBindFramebuffer", None, [c.c_uint, c.c_uint])
        self.glFramebufferTexture2D = fn("glFramebufferTexture2D", None, [c.c_uint, c.c_uint, c.c_uint, c.c_uint, c.c_int])
        self.glCheckFramebufferStatus = fn("glCheckFramebufferStatus", c.c_uint, [c.c_uint])

        self.program = self._program()
        self.vao = c.c_uint(0)
        self.vbo = c.c_uint(0)
        self.glGenVertexArrays(1, ctypes.byref(self.vao))
        self.glGenBuffers(1, ctypes.byref(self.vbo))

    def _compile(self, kind, source):
        sh = self.glCreateShader(kind)
        src = ctypes.c_char_p(source.encode())
        length = ctypes.c_int(len(source))
        self.glShaderSource(sh, 1, ctypes.byref(src), ctypes.byref(length))
        self.glCompileShader(sh)
        ok = ctypes.c_int(0)
        self.glGetShaderiv(sh, 0x8B81, ctypes.byref(ok))
        if not ok.value:
            log = ctypes.create_string_buffer(8192)
            self.glGetShaderInfoLog(sh, 8192, None, log)
            raise RuntimeError("shader compile failed: " + log.value.decode(errors="replace"))
        return sh

    def _program(self):
        vs = self._compile(0x8B31, VERT)
        fs = self._compile(0x8B30, FRAG)
        p = self.glCreateProgram()
        self.glAttachShader(p, vs)
        self.glAttachShader(p, fs)
        self.glLinkProgram(p)
        ok = ctypes.c_int(0)
        self.glGetProgramiv(p, 0x8B82, ctypes.byref(ok))
        if not ok.value:
            raise RuntimeError("program link failed")
        self.u_screen = self.glGetUniformLocation(p, b"uScreen")
        self.u_projected = self.glGetUniformLocation(p, b"uProjected")
        self.u_tex = self.glGetUniformLocation(p, b"uTex")
        self.u_opacity = self.glGetUniformLocation(p, b"uOpacity")
        return p

    def render(self, image, dw, dh, xy, uv, projected):
        rgba = image.tobytes()
        bgra = bytearray(len(rgba))
        bgra[0::4] = rgba[2::4]
        bgra[1::4] = rgba[1::4]
        bgra[2::4] = rgba[0::4]
        bgra[3::4] = rgba[3::4]
        tex = ctypes.c_uint(0)
        fbo = ctypes.c_uint(0)
        col = ctypes.c_uint(0)
        self.glGenTextures(1, ctypes.byref(tex))
        self.glBindTexture(0x0DE1, tex.value)
        self.glTexParameteri(0x0DE1, 0x2801, 0x2600)
        self.glTexParameteri(0x0DE1, 0x2800, 0x2600)
        self.glTexParameteri(0x0DE1, 0x2802, 0x812F)
        self.glTexParameteri(0x0DE1, 0x2803, 0x812F)
        buf = (ctypes.c_char * len(bgra)).from_buffer(bgra)
        self.glTexImage2D(0x0DE1, 0, 0x8D7C, image.width, image.height, 0, 0x8D99, 0x1401, buf)
        self.glGenTextures(1, ctypes.byref(col))
        self.glBindTexture(0x0DE1, col.value)
        self.glTexParameteri(0x0DE1, 0x2801, 0x2600)
        self.glTexParameteri(0x0DE1, 0x2800, 0x2600)
        self.glTexImage2D(0x0DE1, 0, 0x8058, dw, dh, 0, 0x1908, 0x1401, None)
        self.glGenFramebuffers(1, ctypes.byref(fbo))
        self.glBindFramebuffer(0x8D40, fbo.value)
        self.glFramebufferTexture2D(0x8D40, 0x8CE0, 0x0DE1, col.value, 0)
        if self.glCheckFramebufferStatus(0x8D40) != 0x8CD5:
            raise RuntimeError("FBO incomplete")
        self.glViewport(0, 0, dw, dh)
        self.glDisable(0x0BE2)
        self.glDisable(0x0B71)
        self.glClearColor(0.0, 0.0, 0.0, 0.0)
        self.glClear(0x4000)
        self.glUseProgram(self.program)
        self.glUniform2f(self.u_screen, float(dw), float(dh))
        self.glUniform1i(self.u_projected, 1 if projected else 0)
        self.glUniform1f(self.u_opacity, 1.0)
        self.glUniform1i(self.u_tex, 0)
        self.glBindVertexArray(self.vao.value)
        self.glBindBuffer(0x8892, self.vbo.value)
        self.glEnableVertexAttribArray(0)
        self.glEnableVertexAttribArray(1)
        self.glVertexAttribPointer(0, 2, 0x1406, 0, 16, ctypes.c_void_p(0))
        self.glVertexAttribPointer(1, 2, 0x1406, 0, 16, ctypes.c_void_p(8))
        u0, v0, u1, v1 = uv
        uv4 = [(u0, v0), (u1, v0), (u1, v1), (u0, v1)]
        verts = []
        for c in (0, 1, 2, 0, 2, 3):
            verts.extend([xy[c * 2], xy[c * 2 + 1], uv4[c][0], uv4[c][1]])
        data = (ctypes.c_float * len(verts))(*verts)
        self.glBufferData(0x8892, ctypes.sizeof(data), data, 0x88E0)
        self.glBindTexture(0x0DE1, tex.value)
        self.glDrawArrays(0x0004, 0, 6)
        self.glFinish()
        out = (ctypes.c_ubyte * (dw * dh * 4))()
        self.glReadPixels(0, 0, dw, dh, 0x1908, 0x1401, out)
        rows = [bytes(out[i * dw * 4:(i + 1) * dw * 4]) for i in range(dh)]
        rows.reverse()
        return b"".join(rows)


# ---------------------------------------------------------------- CPU models
def blend8(a, b, r):
    # TVPBlendARGB: b + ((a-b)*ratio>>8) per channel, ratio 0..256
    return [max(0, min(255, b[i] + (((a[i] - b[i]) * r) >> 8))) for i in range(4)]


def qlie_sample(px, w, h, x, y):
    if abs(x - round(x)) < 1e-8:
        x = round(x)
    if abs(y - round(y)) < 1e-8:
        y = round(y)
    ix, iy = math.floor(x), math.floor(y)
    fx = max(0, min(127, int((x - ix) * 128)))
    fy = max(0, min(127, int((y - iy) * 128)))
    p = []
    for py in (iy, iy + 1):
        for pxx in (ix, ix + 1):
            if pxx < 0 or py < 0 or pxx >= w or py >= h:
                p.append([0, 0, 0, 0])
            else:
                o = (py * w + pxx) * 4
                p.append(list(px[o:o + 4]))
    out = []
    for c in range(4):
        top = (p[0][c] * (128 - fx) + p[1][c] * fx) >> 7
        bot = (p[2][c] * (128 - fx) + p[3][c] * fx) >> 7
        out.append((top * (128 - fy) + bot * fy) >> 7)
    return out


def qlie_quad(px, sw, sh, cx, cy, cw, ch, dw, dh, xy):
    dst = [[0, 0, 0, 0] for _ in range(dw * dh)]
    uv = [cx, cy, cx + cw, cy, cx + cw, cy + ch, cx, cy + ch]
    for tri in (0, 1):
        ia, ib, ic = 0, (2 if tri else 1), (3 if tri else 2)
        ax, ay = xy[ia * 2], xy[ia * 2 + 1]
        bx, by = xy[ib * 2], xy[ib * 2 + 1]
        cxx, cyy = xy[ic * 2], xy[ic * 2 + 1]
        det = (bx - ax) * (cyy - ay) - (by - ay) * (cxx - ax)
        if abs(det) < 1e-9:
            continue
        left = max(0, math.floor(min(ax, bx, cxx)))
        right = min(dw, math.ceil(max(ax, bx, cxx)))
        top = max(0, math.floor(min(ay, by, cyy)))
        bottom = min(dh, math.ceil(max(ay, by, cyy)))
        bdx, bdy = (cyy - ay) / det, -(cxx - ax) / det
        cdx, cdy = -(by - ay) / det, (bx - ax) / det
        for y in range(top, bottom):
            b = (left + 0.5 - ax) * bdx + (y + 0.5 - ay) * bdy
            c = (left + 0.5 - ax) * cdx + (y + 0.5 - ay) * cdy
            for x in range(left, right):
                a = 1 - b - c
                if a < -1e-9 or b < -1e-9 or c < -1e-9:
                    b += bdx
                    c += cdx
                    continue
                sx = a * uv[ia * 2] + b * uv[ib * 2] + c * uv[ic * 2] - 0.5
                sy = a * uv[ia * 2 + 1] + b * uv[ib * 2 + 1] + c * uv[ic * 2 + 1] - 0.5
                dst[y * dw + x] = qlie_sample(px, sw, sh, sx, sy)
                b += bdx
                c += cdx
    return dst


def affine_quad(px, sw, sh, uv, dw, dh, xy):
    # Inverse-map each destination pixel centre through the parallelogram.
    x0, y0 = xy[0], xy[1]
    x1, y1 = xy[2], xy[3]
    x3, y3 = xy[6], xy[7]
    ax, ay = x1 - x0, y1 - y0
    bx, by = x3 - x0, y3 - y0
    det = ax * by - ay * bx
    dst = [[0, 0, 0, 0] for _ in range(dw * dh)]
    if abs(det) < 1e-12:
        return dst
    u0, v0, u1, v1 = uv
    uvw, uvh = u1 - u0, v1 - v0
    for y in range(dh):
        for x in range(dw):
            dx, dy = x + 0.5 - x0, y + 0.5 - y0
            s = (dx * by - dy * bx) / det
            t = (ax * dy - ay * dx) / det
            if s < 0 or s > 1 or t < 0 or t > 1:
                continue
            u = u0 + s * uvw
            v = v0 + t * uvh
            sx = int(u * 65536)
            sy = int(v * 65536)
            ix, iy = sx >> 16, sy >> 16
            bxv = (sx & 0xFFFF) >> 8
            bxv += bxv >> 7
            byv = (sy & 0xFFFF) >> 8
            byv += byv >> 7
            def at(pX, pY):
                if pX < 0 or pY < 0 or pX >= sw or pY >= sh:
                    return [0, 0, 0, 0]
                o = (pY * sw + pX) * 4
                return list(px[o:o + 4])
            c00, c10 = at(ix, iy), at(ix + 1, iy)
            c01, c11 = at(ix, iy + 1), at(ix + 1, iy + 1)
            top = blend8(c10, c00, bxv)
            bot = blend8(c11, c01, bxv)
            dst[y * dw + x] = blend8(bot, top, byv)
    return dst


def bbox_of(xy):
    left = max(0, math.floor(min(xy[0], xy[2], xy[4], xy[6])))
    top = max(0, math.floor(min(xy[1], xy[3], xy[5], xy[7])))
    right = min(1280, math.ceil(max(xy[0], xy[2], xy[4], xy[6])))
    bottom = min(720, math.ceil(max(xy[1], xy[3], xy[5], xy[7])))
    return left, top, right, bottom


def compare(name, got, ref, dw, dh, extra):
    diff_pixels = 0
    diff_channels = 0
    maxdiff = 0
    first = None
    for i in range(dw * dh):
        a = list(got[i * 4:i * 4 + 4])
        b = ref[i]
        if a != b:
            diff_pixels += 1
            for c in range(4):
                d = abs(a[c] - b[c])
                if d:
                    diff_channels += 1
                    maxdiff = max(maxdiff, d)
            if first is None:
                first = {"pixel": [i % dw, i // dw], "gl_rgba": a, "cpu_rgba": b,
                         "stage": extra.get("stage", "sample")}
    return {"name": name, "width": dw, "height": dh, "pixels": dw * dh,
            "diff_pixels": diff_pixels, "diff_channels": diff_channels,
            "max_channel_diff": maxdiff, "first_diff": first,
            "exact": diff_pixels == 0, **extra}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", default=str(AUDIT / "docs/t3-collab/R016-gpu-sentinel.json"))
    args = parser.parse_args()

    gl = GL()
    print("GL_VERSION", gl.glGetString(0x1F02).decode())
    print("GL_RENDERER", gl.glGetString(0x1F01).decode())

    sakura = Image.open(P_SAKURA).convert("RGBA")
    ec02 = Image.open(EC02).convert("RGBA")
    sakura_px = list(sakura.tobytes())
    ec02_px = list(ec02.tobytes())
    results = []

    # Projected QLIE path, compared against TsukiQlieQuad byte-for-byte.
    projected = [
        ("identity", (0, 0, sakura.width, sakura.height),
         [0, 0, 79, 0, 79, 66, 0, 66]),
        ("fractional_translate", (0, 0, sakura.width, sakura.height),
         [0.5, 0.25, 79.5, 0.25, 79.5, 66.25, 0.5, 66.25]),
        ("scaled_rotate", (0, 0, sakura.width, sakura.height),
         [10.25, 4.5, 70.75, -3.5, 92.5, 70.25, 28.0, 80.0]),
        ("out_of_bounds_uv", (-7, -5, sakura.width, sakura.height),
         [2.0, 2.0, 74.0, 3.0, 76.0, 60.0, 4.0, 62.0]),
        ("thin_near_edge", (0, 0, sakura.width, sakura.height),
         [0.0, 20.0, 78.0, 20.0, 78.0, 21.0, 0.0, 21.0]),
        ("ec02_crop_rotate", (100.0, 80.0, 640.0, 360.0),
         [11.0, 9.0, 520.0, 44.0, 480.0, 300.0, 26.0, 280.0]),
    ]
    for name, rect, xy in projected:
        left, top, right, bottom = bbox_of(xy)
        dw, dh = right - left, bottom - top
        rel = [xy[i] - (left if i % 2 == 0 else top) for i in range(8)]
        src = sakura if "ec02" not in name else ec02
        got = gl.render(src, dw, dh, rel, (rect[0], rect[1], rect[0] + rect[2], rect[1] + rect[3]), True)
        ref = qlie_quad(list(src.tobytes()), src.width, src.height,
                        rect[0], rect[1], rect[2], rect[3], dw, dh, rel)
        results.append(compare("projected/" + name, got, ref, dw, dh,
                               {"stage": "coverage/UV/7bit-sample", "bbox": [left, top, right, bottom],
                                "xy": xy, "rect": rect, "source": "P_Sakura01" if "ec02" not in name else "EC02"}))

    # Affine path, compared against the TVP 8-bit bilinear model.
    affine = [
        ("identity", (0, 0, sakura.width, sakura.height), [0, 0, 79, 0, 79, 66, 0, 66]),
        ("translate", (0, 0, sakura.width, sakura.height), [0.5, 0.25, 79.5, 0.25, 79.5, 66.25, 0.5, 66.25]),
        ("scale", (0, 0, sakura.width, sakura.height), [12.25, 7.5, 71.9, 3.1, 66.0, 63.25, 6.5, 70.0]),
        ("ec02_crop", (100.0, 80.0, 640.0, 360.0), [0.0, 0.0, 640.0, 0.0, 640.0, 360.0, 0.0, 360.0]),
    ]
    for name, rect, xy in affine:
        left, top, right, bottom = bbox_of(xy)
        dw, dh = right - left, bottom - top
        rel = [xy[i] - (left if i % 2 == 0 else top) for i in range(8)]
        src = sakura if "ec02" not in name else ec02
        got = gl.render(src, dw, dh, rel, (rect[0], rect[1], rect[0] + rect[2], rect[1] + rect[3]), False)
        ref = affine_quad(list(src.tobytes()), src.width, src.height,
                          (rect[0], rect[1], rect[0] + rect[2], rect[1] + rect[3]), dw, dh, rel)
        results.append(compare("affine/" + name, got, ref, dw, dh,
                               {"stage": "coverage/8bit-bilinear", "bbox": [left, top, right, bottom],
                                "xy": xy, "rect": rect, "source": "P_Sakura01" if "ec02" not in name else "EC02"}))

    report = {"schema": "R016-gpu-sentinel-1", "platform": "windows-desktop-OpenGL",
              "gl_version": gl.glGetString(0x1F02).decode(),
              "gl_renderer": gl.glGetString(0x1F01).decode(),
              "note": "Desktop GL 3.3 shader test of the node raster only. Not Android GLES and not a phone performance result.",
              "results": results, "exact": all(r["exact"] for r in results)}
    Path(args.out).write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    for r in results:
        print(r["name"], "exact" if r["exact"] else "DIFF", r["diff_pixels"], "/", r["pixels"],
              "max", r["max_channel_diff"], r["first_diff"])
    print("WROTE", args.out)
    return 0 if report["exact"] else 2


if __name__ == "__main__":
    raise SystemExit(main())