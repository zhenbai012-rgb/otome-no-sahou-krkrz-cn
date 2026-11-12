# -*- coding: utf-8 -*-
"""
一键启动游戏（自动把窗口撑到原版 1280x720 客户区）。

Kirikiri Z 的窗口尺寸由外部环境决定，Config.tjs 里的 scWidth/scHeight
只决定内部画布；默认窗口是 1024x576，会把 1280x720 的右下角裁掉。
本脚本在窗口出现后用 Win32 把外框设成 1294x758（客户区正好 1280x720）。

    python pipeline/run_game.py                 # 启动并等游戏结束
    python pipeline/run_game.py --click 40     # 自动翻 40 页（用于验证后续画面）
    python pipeline/run_game.py --click 40 --shot logs/later.png

也可用同目录的「启动游戏.bat」双击运行。
"""
import ctypes, ctypes.wintypes as w
import subprocess, sys, time
from pathlib import Path

# 先声明本进程 DPI 感知，再启动引擎 —— 子进程会继承这个声明。
# 不声明的话，125% 缩放的桌面上引擎被虚拟化成 1600x900，
# 画布 1280x720 被拉伸 1.25 倍显示：画面发虚，而且 Layer.cursorX
# 报的是 1600 空间里的坐标，和 1280 的层坐标对不上，按钮/选项点不中。
try:
    ctypes.windll.shcore.SetProcessDpiAwareness(2)   # PER_MONITOR_AWARE
except Exception:
    try:
        ctypes.windll.user32.SetProcessDPIAware()
    except Exception:
        pass

ROOT = Path(__file__).resolve().parent.parent
RUN = ROOT / "runtime" / "run"
EXE = RUN / "tvpwin32.exe"
FRAME_W, FRAME_H = 1294, 758      # 实测边框补偿 +14 / +38

GWL_STYLE = -16
WS_THICKFRAME = 0x00040000
WS_MINIMIZEBOX = 0x00020000
WS_MAXIMIZEBOX = 0x00010000
SWP_NOZORDER = 0x0004
SWP_FRAMECHANGED = 0x0020
SW_RESTORE = 9


def fit_window(hwnd):
    """固定窗口样式，并把客户区精确撑到 1280x720。

    Kirikiri 默认窗口 1024x576 会裁掉画布右下角；允许调整/最大化又会让
    外框尺寸与 1280x720 画布不一致（出现黑边或拉伸）。这里去掉可调整边框
    与最小化/最大化按钮，用 AdjustWindowRectEx 反算外框，并按实测客户区
    差值收敛，保证「窗口内容区 == 游戏画布」。
    """
    style = u.GetWindowLongW(hwnd, GWL_STYLE)
    style &= ~(WS_THICKFRAME | WS_MINIMIZEBOX | WS_MAXIMIZEBOX)
    u.SetWindowLongW(hwnd, GWL_STYLE, style)
    u.ShowWindow(hwnd, SW_RESTORE)

    rect = w.RECT(0, 0, 1280, 720)
    u.AdjustWindowRectEx(ctypes.byref(rect), style, False, 0)
    fw, fh = rect.right - rect.left, rect.bottom - rect.top
    sw, sh = u.GetSystemMetrics(0), u.GetSystemMetrics(1)
    x, y = max(0, (sw - fw) // 2), max(0, (sh - fh) // 2)

    r = w.RECT()
    tries = 0
    for tries in range(1, 13):
        u.SetWindowPos(hwnd, 0, x, y, fw, fh, SWP_NOZORDER | SWP_FRAMECHANGED)
        time.sleep(0.35)
        u.GetClientRect(hwnd, ctypes.byref(r))
        cw, ch = r.right - r.left, r.bottom - r.top
        if cw == 1280 and ch == 720:
            break
        fw += 1280 - cw
        fh += 720 - ch
    return r, tries


u = ctypes.windll.user32
EnumProc = ctypes.WINFUNCTYPE(ctypes.c_bool, w.HWND, w.LPARAM)
WM_LBUTTONDOWN, WM_LBUTTONUP = 0x0201, 0x0202
MK_LBUTTON = 0x0001


def find_hwnd():
    res = []
    def cb(hwnd, lparam):
        if not u.IsWindowVisible(hwnd):
            return True
        n = u.GetWindowTextLengthW(hwnd)
        if n:
            b = ctypes.create_unicode_buffer(n + 1)
            u.GetWindowTextW(hwnd, b, n + 1)
            if "月に寄りそう" in b.value or "吉里吉里" in b.value:
                res.append(hwnd)
        return True
    u.EnumWindows(EnumProc(cb), 0)
    return res[0] if res else None


def click(hwnd, times, gap=0.28):
    rect = w.RECT()
    u.GetClientRect(hwnd, ctypes.byref(rect))
    x, y = (rect.right - rect.left) // 2, (rect.bottom - rect.top) // 2
    lp = (y << 16) | (x & 0xFFFF)
    for _ in range(times):
        u.PostMessageW(hwnd, WM_LBUTTONDOWN, MK_LBUTTON, lp)
        u.PostMessageW(hwnd, WM_LBUTTONUP, 0, lp)
        time.sleep(gap)


def main():
    if not EXE.exists():
        print(f"缺少引擎 {EXE}，先跑 pipeline/fetch_runtime.py")
        return 2
    clicks = 0
    shot = None
    if "--click" in sys.argv:
        clicks = int(sys.argv[sys.argv.index("--click") + 1])
    if "--shot" in sys.argv:
        shot = Path(sys.argv[sys.argv.index("--shot") + 1])

    proc = subprocess.Popen([str(EXE)], cwd=str(RUN))
    hwnd = None
    for _ in range(40):
        hwnd = find_hwnd()
        if hwnd:
            break
        time.sleep(0.25)
    if not hwnd:
        print("窗口未出现")
        proc.terminate()
        return 1

    r, tries = fit_window(hwnd)
    time.sleep(2.0)   # 等引擎完成初始化与首帧渲染
    print(f"窗口客户区：{r.right - r.left} x {r.bottom - r.top} (重试 {tries} 次)")

    if clicks:
        print(f"自动翻页 {clicks} 次 ...")
        click(hwnd, clicks)
        time.sleep(1.0)

    if shot:
        sys.path.insert(0, str(ROOT / "pipeline"))
        import capture_window
        got = capture_window.find_game_hwnd()
        if got:
            im, ok, size = capture_window.capture(got[0], 2)
            shot.parent.mkdir(parents=True, exist_ok=True)
            im.convert("RGB").save(shot)
            print(f"截图：{shot}  {size}")

    if "--no-wait" not in sys.argv:
        print("游戏运行中，关闭窗口即结束。")
        proc.wait()
    return 0


if __name__ == "__main__":
    sys.exit(main())
