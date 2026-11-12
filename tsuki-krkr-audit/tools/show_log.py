# -*- coding: utf-8 -*-
"""打印 krkr 控制台日志（UTF-16LE）中带异常/错误的上下文。"""
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOG = os.path.join(ROOT, "runtime", "run", "savedata", "krkr.console.log")

raw = open(LOG, "rb").read()
text = raw.decode("utf-16-le", errors="replace")
lines = [ln.rstrip() for ln in text.splitlines()]
print("日志行数", len(lines))

keys = ("exception", "Exception", "エラー", "例外", "警告", "warning")
hits = [i for i, ln in enumerate(lines) if any(k in ln for k in keys)]
print("命中", len(hits), "行")
for i in hits[: int(sys.argv[1]) if len(sys.argv) > 1 else 20]:
    print("-" * 50)
    for j in range(max(0, i - 1), min(len(lines), i + 4)):
        print("%4d| %s" % (j + 1, lines[j]))
