# -*- coding: utf-8 -*-
"""扫描 abmp 容器：验证每个 PNG 流是否合法并输出尺寸，可选导出单层 PNG。

用法: python tools/abmp_scan.py <文件> [--dump 输出目录]
"""
import io
import os
import struct
import sys

from PIL import Image

PNG_MAGIC = b"\x89PNG\r\n\x1a\n"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def png_len(data, off):
    """按 PNG 块结构返回该 PNG 流的总长度，遇异常返回 -1。"""
    if data[off:off + 8] != PNG_MAGIC:
        return -1
    p = off + 8
    while p + 8 <= len(data):
        (ln,) = struct.unpack_from(">I", data, p)
        typ = data[p + 4:p + 8]
        p += 12 + ln
        if typ == b"IEND":
            return p - off
        if ln > len(data):
            return -1
    return -1


def main():
    path = sys.argv[1]
    dump = None
    if "--dump" in sys.argv:
        dump = sys.argv[sys.argv.index("--dump") + 1]
        os.makedirs(dump, exist_ok=True)
    data = open(path, "rb").read()
    print(os.path.basename(path), len(data), "bytes", "head", data[:8])
    pos = 0
    n = 0
    while True:
        i = data.find(PNG_MAGIC, pos)
        if i < 0:
            break
        ln = png_len(data, i)
        if ln > 0:
            blob = data[i:i + ln]
            try:
                im = Image.open(io.BytesIO(blob))
                print("  #%d off=%d len=%d  %dx%d %s  meta24=%s"
                      % (n, i, ln, im.width, im.height, im.mode,
                         data[max(0, i - 24):i].hex()))
                if dump:
                    fn = os.path.join(dump, "%s__%d.png"
                                      % (os.path.splitext(os.path.basename(path))[0], n + 1))
                    im.save(fn)
                n += 1
            except Exception as e:
                print("  #%d off=%d 解析失败 %s" % (n, i, e))
        pos = i + 8
    print("  合法 PNG 层数 =", n)


main()
