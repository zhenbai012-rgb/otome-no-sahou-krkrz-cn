# -*- coding: utf-8 -*-
"""直接抓取 krkrz 窗口内容（PrintWindow，不依赖前台/置顶）。"""
import ctypes, ctypes.wintypes as w
import sys, time
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "logs" / "ui_window.png"

user32 = ctypes.windll.user32
gdi32 = ctypes.windll.gdi32
EnumWindowsProc = ctypes.WINFUNCTYPE(ctypes.c_bool, w.HWND, w.LPARAM)


def find_game_hwnd():
    found = []
    def cb(hwnd, lparam):
        if not user32.IsWindowVisible(hwnd):
            return True
        n = user32.GetWindowTextLengthW(hwnd)
        if n == 0:
            return True
        buf = ctypes.create_unicode_buffer(n + 1)
        user32.GetWindowTextW(hwnd, buf, n + 1)
        if "月に寄りそう" in buf.value or "吉里吉里" in buf.value:
            found.append((hwnd, buf.value))
        return True
    user32.EnumWindows(EnumWindowsProc(cb), 0)
    return found[0] if found else None


class BITMAPINFOHEADER(ctypes.Structure):
    _fields_ = [("biSize", w.DWORD), ("biWidth", w.LONG), ("biHeight", w.LONG),
                ("biPlanes", w.WORD), ("biBitCount", w.WORD),
                ("biCompression", w.DWORD), ("biSizeImage", w.DWORD),
                ("biXPelsPerMeter", w.LONG), ("biYPelsPerMeter", w.LONG),
                ("biClrUsed", w.DWORD), ("biClrImportant", w.DWORD)]


def capture(hwnd, flag=2):
    rect = w.RECT()
    user32.GetWindowRect(hwnd, ctypes.byref(rect))
    width, height = rect.right - rect.left, rect.bottom - rect.top
    if width <= 0 or height <= 0:
        return None

    hdc = user32.GetDC(hwnd)
    memdc = gdi32.CreateCompatibleDC(hdc)
    bmp = gdi32.CreateCompatibleBitmap(hdc, width, height)
    gdi32.SelectObject(memdc, bmp)

    ok = user32.PrintWindow(hwnd, memdc, flag)

    bi = BITMAPINFOHEADER()
    bi.biSize = ctypes.sizeof(BITMAPINFOHEADER)
    bi.biWidth, bi.biHeight = width, -height      # 负数 = top-down
    bi.biPlanes, bi.biBitCount = 1, 32
    bi.biCompression = 0
    buf = ctypes.create_string_buffer(width * height * 4)
    gdi32.GetDIBits(memdc, bmp, 0, height, buf, ctypes.byref(bi), 0)

    im = Image.frombuffer("RGBA", (width, height), buf, "raw", "BGRA", 0, 1)

    gdi32.DeleteObject(bmp)
    gdi32.DeleteDC(memdc)
    user32.ReleaseDC(hwnd, hdc)
    return im, ok, (width, height)


def main():
    got = find_game_hwnd()
    if not got:
        print("未找到游戏窗口，请先启动 tvpwin32.exe")
        return 1
    hwnd, title = got
    print(f"窗口：{title!r} hwnd={hwnd}")
    time.sleep(1.0)

    for flag in (2, 0):
        r = capture(hwnd, flag)
        if not r:
            continue
        im, ok, size = r
        # 判断是否全黑（PrintWindow 对 D3D 常返回黑屏）
        extrema = im.convert("RGB").getextrema()
        print(f"  flag={flag} PrintWindow={ok} size={size} extrema={extrema}")
        if max(c[1] for c in extrema) > 30:
            im.convert("RGB").save(OUT)
            print(f"  已保存 {OUT}")
            return 0
    print("PrintWindow 返回全黑（Direct3D 渲染），改用置顶截屏方案")
    return 2


if __name__ == "__main__":
    sys.exit(main())
