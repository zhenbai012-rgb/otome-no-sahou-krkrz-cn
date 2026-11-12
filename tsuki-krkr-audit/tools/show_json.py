# -*- coding: utf-8 -*-
"""打印最近一次运行的控制台异常上下文（自动处理 Shift-JIS/UTF-16 日志）。"""
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def show_result(name):
    p = os.path.join(ROOT, name)
    if not os.path.exists(p):
        print("缺文件", name)
        return
    d = json.load(open(p, encoding="utf-8"))
    for k, v in d.items():
        if isinstance(v, (list, dict)) and len(json.dumps(v, ensure_ascii=False)) > 160:
            print("%-16s <len %d>" % (k, len(v)))
        else:
            print("%-16s %s" % (k, json.dumps(v, ensure_ascii=False)))


for a in sys.argv[1:]:
    print("=" * 30, a)
    show_result(a)
