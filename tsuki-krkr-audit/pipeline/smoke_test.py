# -*- coding: utf-8 -*-
"""
一键实机自检：装配 -> 清日志 -> 跑引擎 25 秒 -> 解析 UTF-16 控制台日志。

接手者第一步就跑这个，不需要理解任何细节。

    python pipeline/smoke_test.py            # 人读摘要
    python pipeline/smoke_test.py --json     # 机器可读

退出码：0 = 无异常且推进到正文；1 = 有异常；2 = 环境缺失。
"""
import os, sys, json, subprocess, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUN = ROOT / "runtime" / "run"
EXE = RUN / "tvpwin32.exe"
LOG = RUN / "savedata" / "krkr.console.log"
OUT = ROOT / "smoke_result.json"
DURATION = 25


def decode_console(path):
    if not path.exists():
        return []
    raw = path.read_bytes()
    # krkr.console.log 是 UTF-16-LE（无 BOM 时 cp932 会解成乱码，务必别用）
    try:
        t = raw.decode("utf-16-le")
    except Exception:
        try:
            t = raw.decode("utf-8")
        except Exception:
            t = raw.decode("cp932", errors="replace")
    return [l.strip() for l in t.splitlines() if l.strip()]


def main():
    result = {"ok": False, "exceptions": [], "exceptions_count": 0,
              "last_tags": [], "reached_text": False, "log_lines": 0,
              "duration": DURATION, "error": None}

    if not EXE.exists():
        result["error"] = f"缺少引擎：{EXE}，先跑 pipeline/fetch_runtime.py"
        print(result["error"])
        print(json.dumps(result, ensure_ascii=False, indent=1))
        return 2

    # 装配（会重建剧本、层数配置、资源联接，并清空累积日志）
    st = subprocess.run([sys.executable, str(ROOT / "pipeline" / "stage_run.py")],
                        capture_output=True, text=True, encoding="utf-8", errors="replace")
    if st.returncode != 0:
        result["error"] = "stage_run.py 失败：" + (st.stderr or st.stdout or "")[:400]
        print(result["error"])
        return 2

    if LOG.exists():
        LOG.unlink()
    CAP = RUN / "smoke_run.txt"
    if CAP.exists():
        CAP.unlink()

    try:
        fh = open(CAP, "wb")
        p = subprocess.Popen([str(EXE)], cwd=str(RUN), stdout=fh, stderr=subprocess.STDOUT)
        try:
            p.wait(timeout=DURATION)
            result["note"] = f"引擎自行退出，code={p.returncode}"
        except subprocess.TimeoutExpired:
            p.kill()
            p.wait()
            result["note"] = f"运行满 {DURATION}s 后主动结束（正常，游戏在等点击）"
    except Exception as e:
        result["error"] = f"启动失败：{e}"
        print(result["error"])
        return 2

    try:
        fh.close()
    except Exception:
        pass
    time.sleep(0.5)

    # 优先用 stdout 捕获（cp932），再合并 UTF-16 的 console.log
    cap_lines = []
    if CAP.exists():
        raw = CAP.read_bytes()
        try:
            txt = raw.decode("cp932")
        except Exception:
            txt = raw.decode("utf-8", errors="replace")
        cap_lines = [l.strip() for l in txt.splitlines() if l.strip()]
    lines = cap_lines + decode_console(LOG)
    result["log_lines"] = len(lines)
    result["log_source"] = "stdout(cp932) + console.log(utf-16le)"

    # 异常 / 错误
    for l in lines:
        low = l.lower()
        if "exception" in low or "エラーが発生" in l or "が見つかりません" in l \
                or "は存在しません" in l or "未支持" in l or "変換" in l and "void" in l:
            result["exceptions"].append(l[:200])
    result["exceptions_count"] = len(result["exceptions"])

    # 最后执行的标签
    tags = [l for l in lines if ".ks : " in l]
    result["last_tags"] = [t.split(".ks : ", 1)[-1][:120] for t in tags[-12:]]

    # 是否推进到正文（日志里出现非标签文本或 [p]）
    for l in lines:
        body = l.split(".ks : ", 1)[-1] if ".ks : " in l else ""
        if body == "[p]" or (body and not body.startswith("[") and not body.startswith(";")):
            result["reached_text"] = True
            break

    result["ok"] = result["exceptions_count"] == 0 and result["reached_text"]
    OUT.write_text(json.dumps(result, ensure_ascii=False, indent=1), encoding="utf-8")

    if "--json" in sys.argv:
        print(json.dumps(result, ensure_ascii=False, indent=1))
    else:
        print("=" * 56)
        print(f"异常数      : {result['exceptions_count']}")
        print(f"推进到正文  : {result['reached_text']}")
        print(f"日志行数    : {result['log_lines']}")
        print(f"结论        : {'基线正常' if result['ok'] else '需要处理'}")
        print("-" * 56)
        print("最后执行的标签：")
        for t in result["last_tags"][-6:]:
            print("  ", t)
        if result["exceptions"]:
            print("-" * 56)
            print("异常明细（前 6 条）：")
            for e in result["exceptions"][:6]:
                print("  ", e)
        print("=" * 56)
        print(f"完整结果：{OUT}")

    return 0 if result["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
