# -*- coding: utf-8 -*-
"""按需求打印提取目录里的文本文件（尝试多种日文/中文编码）。"""
import sys
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

for rel in sys.argv[1:]:
    p = rel if os.path.isabs(rel) else os.path.join(ROOT, rel)
    print("=" * 20, rel)
    raw = open(p, "rb").read()
    for enc in ("utf-8", "cp932", "gb18030"):
        try:
            txt = raw.decode(enc)
            print("[%s] %d bytes" % (enc, len(raw)))
            print(txt)
            break
        except Exception:
            continue
