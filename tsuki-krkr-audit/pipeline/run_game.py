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

ROOT = Path(__file__).resolve().parent.parent
RUN = ROOT / "runtime" / "run"
EXE = RUN / "tvpwin32.exe"
FRAME_W, FRAME_H = 1294, 758      # 实测边框补偿 +14 / +38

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

    # Kirikiri 启动过程中会重设窗口尺寸，需重试直到客户区正好 1280x720
    r = w.RECT()
    for attempt in range(12):
        u.SetWindowPos(hwnd, 0, 0, 0, FRAME_W, FRAME_H, 0x0002 | 0x0040)
        time.sleep(0.35)
        u.GetClientRect(hwnd, ctypes.byref(r))
        if r.right - r.left == 1280 and r.bottom - r.top == 720:
            break
    time.sleep(2.0)   # 等引擎完成初始化与首帧渲染
    print(f"窗口客户区：{r.right - r.left} x {r.bottom - r.top} (重试 {attempt + 1} 次)")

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
