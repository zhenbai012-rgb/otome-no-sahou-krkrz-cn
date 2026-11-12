# -*- coding: utf-8 -*-
"""系统按钮条实机验证：逐个点按钮、逐个截图、捕获控制台异常。

    python pipeline/sysbtn_test.py 0          # 只点 QSave
    python pipeline/sysbtn_test.py 0 1 8      # 依次点多个

序号：0 QSave 1 QLoad 2 Back 3 Save 4 Load 5 Config 6 Skip 7 Auto 8 Log
截图写到 logs/btn_<序号>.png；结果写 sysbtn_result.json。
"""
import ctypes
import ctypes.wintypes as w
import json
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUN = ROOT / "runtime" / "run"
EXE = RUN / "tvpwin32.exe"
CAP = RUN / "btn_cap.txt"
OUT = ROOT / "sysbtn_result.json"

sys.path.insert(0, str(ROOT / "pipeline"))
import capture_window  # noqa: E402
import run_game  # noqa: E402

LEFT, TOP, STEP, BW, BH = 236, 664, 90, 88, 27
WM_LBUTTONDOWN, WM_LBUTTONUP, MK_LBUTTON = 0x0201, 0x0202, 0x0001

ERROR_KEYS = ("exception", "エラーが発生", "Not a PNG", "不能打开文件",
              "未找到", "は存在しません")


def click_canvas(hwnd, cx, cy):
    """用真实鼠标事件点客户区坐标。

    PostMessage 合成的点击只会走到 primaryLayer（KAG 的层命中测试依赖真实
    光标位置），测按钮必须用 SetCursorPos + mouse_event。
    """
    r = w.RECT()
    ctypes.windll.user32.GetClientRect(hwnd, ctypes.byref(r))
    cw, ch = r.right - r.left, r.bottom - r.top
    x = int(round(cx * cw / 1280.0))
    y = int(round(cy * ch / 720.0))
    u = ctypes.windll.user32
    u.SetForegroundWindow(hwnd)
    time.sleep(0.25)
    pt = w.POINT(x, y)
    u.ClientToScreen(hwnd, ctypes.byref(pt))
    u.SetCursorPos(pt.x, pt.y)
    time.sleep(0.18)
    u.mouse_event(0x0002, 0, 0, 0, 0)      # MOUSEEVENTF_LEFTDOWN
    time.sleep(0.08)
    u.mouse_event(0x0004, 0, 0, 0, 0)      # MOUSEEVENTF_LEFTUP
    return x, y


def main():
    # 参数：0..8 点对应按钮；c 点画面中央；x,y 点任意画布坐标
    idxs = []
    for a in sys.argv[1:]:
        if a == "c":
            idxs.append(-1)
        elif "," in a:
            idxs.append(("xy",) + tuple(int(v) for v in a.split(",")))
        elif a.lstrip("-").isdigit():
            idxs.append(int(a))
    if not idxs:
        idxs = [0]
    if CAP.exists():
        CAP.unlink()
    fh = open(CAP, "wb")
    proc = subprocess.Popen([str(EXE)], cwd=str(RUN),
                            stdout=fh, stderr=subprocess.STDOUT)
    hwnd = None
    for _ in range(40):
        hwnd = run_game.find_hwnd()
        if hwnd:
            break
        time.sleep(0.25)
    if not hwnd:
        proc.kill(); proc.wait(); fh.close()
        print("窗口未出现")
        return 2
    r, _ = run_game.fit_window(hwnd)
    time.sleep(2.2)
    print("客户区 %dx%d" % (r.right - r.left, r.bottom - r.top))

    shots = []
    for idx in idxs:
        if isinstance(idx, tuple):
            cx, cy = idx[1], idx[2]
            tag = "%d_%d" % (cx, cy)
        elif idx < 0:
            cx, cy = 640, 360          # -1 = 点画面中央（验证点击通路本身）
            tag = "center"
        else:
            cx = LEFT + idx * STEP + BW // 2
            cy = TOP + BH // 2
            tag = str(idx)
        if idx != -1:
            got = capture_window.find_game_hwnd()
            if got:
                im, ok, size = capture_window.capture(got[0], 2)
                p = ROOT / "logs" / ("pre_%s.png" % tag)
                p.parent.mkdir(parents=True, exist_ok=True)
                im.convert("RGB").save(p)
        x, y = click_canvas(hwnd, cx, cy)
        print("点 %s 画布(%d,%d) -> (%d,%d)" % (tag, cx, cy, x, y))
        time.sleep(1.3)
        got = capture_window.find_game_hwnd()
        if got:
            im, ok, size = capture_window.capture(got[0], 2)
            p = ROOT / "logs" / ("btn_%s.png" % tag)
            p.parent.mkdir(parents=True, exist_ok=True)
            im.convert("RGB").save(p)
            shots.append(str(p))

    proc.kill(); proc.wait(); fh.close()

    text = CAP.read_bytes().decode("cp932", errors="replace")
    lines = [l.strip() for l in text.splitlines() if l.strip()]
    errs = [l for l in lines if any(k in l for k in ERROR_KEYS)]
    res = {"buttons": idxs, "log_lines": len(lines),
           "exceptions_count": len(errs), "exceptions": errs[:20],
           "shots": shots, "ok": len(errs) == 0}
    OUT.write_text(json.dumps(res, ensure_ascii=False, indent=1), encoding="utf-8")
    print("日志 %d 行 | 异常 %d | %s" % (len(lines), len(errs),
                                       "PASS" if res["ok"] else "FAIL"))
    for e in errs[:6]:
        print("   ", e[:160])
    return 0 if res["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
