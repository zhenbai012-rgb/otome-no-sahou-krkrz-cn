# -*- coding: utf-8 -*-
"""探测存档槽位框内部的分区：找透明/纯色矩形的边界。

    python tools/sl_frame_probe.py build/sl/save_data__1.png
"""
import sys

from PIL import Image


def runs(flags):
    """把 True/False 序列压成 [(值, 起, 止)] 段。"""
    out, s = [], 0
    for i in range(1, len(flags) + 1):
        if i == len(flags) or flags[i] != flags[s]:
            out.append((flags[s], s, i - 1))
            s = i
    return out


def main():
    p = sys.argv[1]
    im = Image.open(p).convert("RGBA")
    W, H = im.size
    px = im.load()
    print("%s %dx%d" % (p, W, H))

    # 每行/列的不透明像素数
    row_op = [sum(1 for x in range(W) if px[x, y][3] > 8) for y in range(H)]
    col_op = [sum(1 for y in range(H) if px[x, y][3] > 8) for x in range(W)]
    print("行不透明段:")
    for v, a, b in runs([c > W * 0.9 for c in row_op]):
        print("   %s y=%d..%d" % ("满" if v else "空", a, b))
    print("列不透明段:")
    for v, a, b in runs([c > H * 0.9 for c in col_op]):
        print("   %s x=%d..%d" % ("满" if v else "空", a, b))

    # 中心扫一条线看颜色变化
    y = H // 2
    print("中线 y=%d 颜色段:" % y)
    prev = None
    for v, a, b in runs([px[x, y] for x in range(W)]):
        pass
    cur, s = None, 0
    for x in range(W + 1):
        c = px[x, y] if x < W else None
        if c != cur:
            if cur is not None and x - s > 3:
                print("   x=%3d..%3d %s" % (s, x - 1, cur))
            cur, s = c, x
    return 0


if __name__ == "__main__":
    sys.exit(main())
