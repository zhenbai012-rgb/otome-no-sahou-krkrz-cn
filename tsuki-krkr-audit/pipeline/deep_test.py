# -*- coding: utf-8 -*-
"""深度实机验证：连点 N 次翻页，捕获完整日志并统计异常。

与 smoke_test.py（启动后跑满 25 秒，只验证首帧）互补：
deep_test 会一路推进到中段，能暴露只有翻页才触发的资源加载、
标签解析、剧本跳转异常。

    python pipeline/deep_test.py --click 110
    python pipeline/deep_test.py --click 110 --shot logs/deep.png

结果写到 deep_result.json，异常数为 0 时退出码 0。
注意：Kirikiri 的 console.log 是 UTF-16-LE 且在进程退出后才完整落盘，
所以这里必须用 stdout 捕获 + 主动 kill，不能只读 console.log。
"""
import ctypes, ctypes.wintypes, json, subprocess, sys, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUN = ROOT / "runtime" / "run"
EXE = RUN / "tvpwin32.exe"
CAP = RUN / "deep_cap.txt"
LOG = RUN / "savedata" / "krkr.console.log"
OUT = ROOT / "deep_result.json"

sys.path.insert(0, str(ROOT / "pipeline"))
import run_game, smoke_test

ERROR_KEYS = ("exception", "エラーが発生", "が見つかりません",
              "は存在しません", "Not a PNG", "不能打开文件")


def is_error(line):
    low = line.lower()
    return any(k in low or k in line for k in ERROR_KEYS)


def main():
    clicks = 110
    if "--click" in sys.argv:
        clicks = int(sys.argv[sys.argv.index("--click") + 1])
    shot = None
    if "--shot" in sys.argv:
        shot = Path(sys.argv[sys.argv.index("--shot") + 1])
    if not EXE.exists():
        print("缺少引擎:", EXE)
        return 2

    for q in (CAP, LOG):
        if q.exists():
            q.unlink()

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

    # Kirikiri 启动会重设窗口尺寸，需重试撑到 1280x720 客户区
    u = ctypes.windll.user32
    r = ctypes.wintypes.RECT()
    for _ in range(12):
        u.SetWindowPos(hwnd, 0, 0, 0, 1294, 758, 0x0002 | 0x0040)
        time.sleep(0.35)
        u.GetClientRect(hwnd, ctypes.byref(r))
        if r.right - r.left == 1280 and r.bottom - r.top == 720:
            break
    time.sleep(2.0)
    print("窗口客户区 %dx%d，连点 %d 次" % (
        r.right - r.left, r.bottom - r.top, clicks))
    run_game.click(hwnd, clicks)
    time.sleep(1.0)

    if shot:
        import capture_window
        got = capture_window.find_game_hwnd()
        if got:
            im, ok, size = capture_window.capture(got[0], 2)
            shot.parent.mkdir(parents=True, exist_ok=True)
            im.convert("RGB").save(shot)
            print("截图:", shot)

    proc.kill(); proc.wait(); fh.close()

    cap = CAP.read_bytes().decode("cp932", errors="replace")
    lines = [l.strip() for l in cap.splitlines() if l.strip()]
    lines += smoke_test.decode_console(LOG)
    errs = [l for l in lines if is_error(l)]
    tags = [l for l in lines if ".ks : " in l]
    res = {
        "clicks": clicks,
        "log_lines": len(lines),
        "exceptions_count": len(errs),
        "exceptions": errs[:20],
        "last_tag": tags[-1] if tags else None,
        "client_size": [r.right - r.left, r.bottom - r.top],
        "ok": len(errs) == 0,
    }
    OUT.write_text(json.dumps(res, ensure_ascii=False, indent=1), encoding="utf-8")
    print("深度验证：%d 次翻页 | 日志 %d 行 | 异常 %d | %s" % (
        clicks, len(lines), len(errs), "PASS" if res["ok"] else "FAIL"))
    for l in errs[:5]:
        print("   ", l[:150])
    print("最后执行:", res["last_tag"])
    return 0 if res["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
