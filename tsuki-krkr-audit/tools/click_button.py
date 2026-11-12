# -*- coding: utf-8 -*-
"""对着运行中的游戏窗口点某个系统按钮，并截图。

用法: python tools/click_button.py <序号 0..8> [截图路径]
序号与 SysButtons.LIST 顺序一致：
  0 QSave  1 QLoad  2 Back  3 Save  4 Load  5 Config  6 Skip  7 Auto  8 Log
"""
import ctypes
import ctypes.wintypes as w
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "pipeline"))

import capture_window  # noqa: E402

u = ctypes.windll.user32
WM_LBUTTONDOWN, WM_LBUTTONUP, MK_LBUTTON = 0x0201, 0x0202, 0x0001

LEFT, TOP, STEP, W, H = 236, 664, 90, 88, 27
CANVAS_W, CANVAS_H = 1280, 720


def main():
    idx = int(sys.argv[1]) if len(sys.argv) > 1 else 8
    shot = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / "logs" / "btn_%d.png" % idx
    got = capture_window.find_game_hwnd()
    if not got:
        print("未找到游戏窗口")
        return 1
    hwnd = got[0]
    r = w.RECT()
    u.GetClientRect(hwnd, ctypes.byref(r))
    cw, ch = r.right - r.left, r.bottom - r.top
    print("客户区 %dx%d" % (cw, ch))

    cx = LEFT + idx * STEP + W // 2
    cy = TOP + H // 2
    x = int(round(cx * cw / CANVAS_W))
    y = int(round(cy * ch / CANVAS_H))
    print("画布(%d,%d) -> 客户区(%d,%d)" % (cx, cy, x, y))

    lp = (y << 16) | (x & 0xFFFF)
    u.PostMessageW(hwnd, WM_LBUTTONDOWN, MK_LBUTTON, lp)
    time.sleep(0.12)
    u.PostMessageW(hwnd, WM_LBUTTONUP, 0, lp)
    time.sleep(1.2)

    res = capture_window.capture(hwnd, 2)
    if res:
        im, ok, size = res
        shot.parent.mkdir(parents=True, exist_ok=True)
        im.convert("RGB").save(shot)
        print("截图:", shot, size, "PrintWindow=", ok)
    return 0


if __name__ == "__main__":
    sys.exit(main())
