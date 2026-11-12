# -*- coding: utf-8 -*-
"""解析 DPNG(.b) 容器头，列出内嵌图像与其元数据。

DPNG 结构（本项目已确认）：文件头之后，每张内嵌 PNG 前有 28 字节元数据
(x, y, w, h, len, flag, 0)，均小端 int32。
"""
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PNG_MAGIC = b"\x89PNG\r\n\x1a\n"


def walk(path):
    raw = open(path, "rb").read()
    print("%s  %d bytes  head=%r" % (os.path.basename(path), len(raw), raw[:4]))
    i = 0
    n = 0
    while True:
        j = raw.find(PNG_MAGIC, i)
        if j < 0:
            break
        meta = raw[max(0, j - 28):j]
        if len(meta) == 28:
            x, y, w, h, ln, flag, zero = struct.unpack("<7i", meta)
            print("  #%d off=%d  x=%d y=%d w=%d h=%d len=%d flag=%d"
                  % (n, j, x, y, w, h, ln, flag))
        else:
            print("  #%d off=%d  (no meta)" % (n, j))
        n += 1
        i = j + 8
    print("  内嵌 PNG 数量 =", n)


for rel in sys.argv[1:]:
    p = rel if os.path.isabs(rel) else os.path.join(ROOT, rel)
    walk(p)
