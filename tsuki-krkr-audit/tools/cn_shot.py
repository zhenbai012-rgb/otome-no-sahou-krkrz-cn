# -*- coding: utf-8 -*-
"""启动中文版原游戏并抓图（用于取中文 UI 的真实像素）。

中文补丁只有一个 7.1MB 的 exe，UI 图不落地在 pack 里，所以只能运行它、
把画面截下来当基准。本工具按 PID 精确定位它自己的窗口（标题与 krkrz 不同），
用 PrintWindow 抓取，不依赖窗口是否在前台。

    py -3.14 tools/cn_shot.py logs/cn_title.png
    py -3.14 tools/cn_shot.py logs/cn_cfg.png 640,360 640,360
    py -3.14 tools/cn_shot.py logs/cn_cfg.png --wait 8 640,360

参数里的 640,360 是 1280x720 画布坐标，按顺序点，每次之间间隔 --gap 秒。
"""
import ctypes
import ctypes.wintypes as w
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "pipeline"))

import capture_window  # noqa: E402
import run_game  # noqa: E402

EXE = Path(r"D:\Game\近月少女的礼仪\近月少女的礼仪\近月少女的礼仪_v1.0.exe")

EnumProc = ctypes.WINFUNCTYPE(ctypes.c_bool, w.HWND, w.LPARAM)


def find_by_pid(pid):
    user32 = ctypes.windll.user32
    hits = []

    def cb(hwnd, _):
        if not user32.IsWindowVisible(hwnd):
            return True
        p = w.DWORD()
        user32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
        if p.value != pid:
            return True
        n = user32.GetWindowTextLengthW(hwnd)
        buf = ctypes.create_unicode_buffer(n + 1)
        user32.GetWindowTextW(hwnd, buf, n + 1)
        r = w.RECT()
        user32.GetWindowRect(hwnd, ctypes.byref(r))
        area = (r.right - r.left) * (r.bottom - r.top)
        if area > 100000:
            hits.append((area, hwnd, buf.value))
        return True

    user32.EnumWindows(EnumProc(cb), 0)
    hits.sort(reverse=True)
    return (hits[0][1], hits[0][2]) if hits else (None, None)


def find_dialog():
    """引擎的「起動設定」是独立顶层窗口，和黑色主窗口不是一个句柄。"""
    user32 = ctypes.windll.user32
    hits = []

    def cb(hwnd, _):
        if not user32.IsWindowVisible(hwnd):
            return True
        n = user32.GetWindowTextLengthW(hwnd)
        if n:
            buf = ctypes.create_unicode_buffer(n + 1)
            user32.GetWindowTextW(hwnd, buf, n + 1)
            if "起動設定" in buf.value or "起動" in buf.value:
                hits.append(hwnd)
        return True

    user32.EnumWindows(EnumProc(cb), 0)
    return hits[0] if hits else None


def click(hwnd, cx, cy):
    """画布坐标点击（窗口已由 fit_window 撑到 1280x720 客户区）。"""
    from sysbtn_test import ensure_foreground
    user32 = ctypes.windll.user32
    r = w.RECT()
    user32.GetClientRect(hwnd, ctypes.byref(r))
    cw, ch = r.right - r.left, r.bottom - r.top
    x = int(round(cx * cw / 1280.0))
    y = int(round(cy * ch / 720.0))
    fg = ensure_foreground(hwnd)
    if not fg:
        print("  [warn] 未拿到前台，点击可能被激活吞掉")
    time.sleep(0.3)
    pt = w.POINT(x, y)
    user32.ClientToScreen(hwnd, ctypes.byref(pt))
    # 先挪到旁边再进目标点：光标本来就在原地时 SetCursorPos 不产生移动事件，
    # 引擎的 hover 状态是旧的，点击会被判成「不在按钮上」。
    user32.SetCursorPos(pt.x - 6, pt.y - 5)
    time.sleep(0.25)
    user32.SetCursorPos(pt.x, pt.y)
    time.sleep(0.5)
    # 只有确认拿到前台才点一下；没拿到就点两下，第一下用于激活
    for _ in range(1 if fg else 2):
        user32.mouse_event(0x0002, 0, 0, 0, 0)
        time.sleep(0.08)
        user32.mouse_event(0x0004, 0, 0, 0, 0)
        time.sleep(0.4)
    return x, y


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        print("用法: cn_shot.py <out.png> [--wait N] [--gap S] [x,y ...]")
        return 2
    out = Path(args[0])
    wait = 6.0
    gap = 1.2
    if "--wait" in sys.argv:
        wait = float(sys.argv[sys.argv.index("--wait") + 1])
    if "--gap" in sys.argv:
        gap = float(sys.argv[sys.argv.index("--gap") + 1])

    proc = subprocess.Popen([str(EXE)], cwd=str(EXE.parent))
    hwnd = None
    for _ in range(60):
        hwnd, title = find_by_pid(proc.pid)
        if hwnd:
            break
        time.sleep(0.5)
    if not hwnd:
        print("窗口未出现")
        proc.kill()
        return 2
    print("窗口:", hex(hwnd), title)
    try:
        run_game.fit_window(hwnd)
    except Exception as e:
        print("  fit_window 失败（忽略）:", e)
    time.sleep(wait)

    actions = []
    for a in args[1:]:
        if "," in a:
            actions.append(("click", tuple(int(v) for v in a.split(","))))
        elif a in ("enter", "space", "esc", "down", "right"):
            actions.append(("key", a))

    VK = {"enter": 0x0D, "space": 0x20, "esc": 0x1B, "down": 0x28, "right": 0x27}

    for kind, val in actions:
        if kind == "click":
            x, y = click(hwnd, val[0], val[1])
            print("点画布(%d,%d) -> (%d,%d)" % (val[0], val[1], x, y))
        else:
            from sysbtn_test import ensure_foreground
            dlg = find_dialog()
            if dlg:
                print("  找到启动设定对话框", hex(dlg))
                ensure_foreground(dlg)
            else:
                ensure_foreground(hwnd)
            u = ctypes.windll.user32
            u.keybd_event(VK[val], 0, 0, 0)
            time.sleep(0.06)
            u.keybd_event(VK[val], 0, 2, 0)
            print("按键", val)
        time.sleep(gap)
    im, ok, size = capture_window.capture(hwnd, 2)
    # QLIE 走 Direct3D，PrintWindow 抓到的是黑屏（真机验证过两次全黑），
    # 所以再用桌面抓屏取窗口客户区；两者取亮的那张。
    try:
        from PIL import ImageGrab
        user32 = ctypes.windll.user32
        user32.SetForegroundWindow(hwnd)
        time.sleep(0.4)
        r = w.RECT()
        user32.GetClientRect(hwnd, ctypes.byref(r))
        pt = w.POINT(0, 0)
        user32.ClientToScreen(hwnd, ctypes.byref(pt))
        box = (pt.x, pt.y, pt.x + r.right, pt.y + r.bottom)
        im2 = ImageGrab.grab(bbox=box)
        if im2.size[0] > 100:
            im = im2
            ok = "grab"
    except Exception as e:
        print("  ImageGrab 失败:", e)
    out.parent.mkdir(parents=True, exist_ok=True)
    im.convert("RGB").save(out)
    print("截图:", out, im.size, "ok=", ok)
    proc.kill()
    proc.wait()
    return 0


if __name__ == "__main__":
    sys.exit(main())
