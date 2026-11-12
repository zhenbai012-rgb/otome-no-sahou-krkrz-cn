# -*- coding: utf-8 -*-
"""量一下槽位框：面板填充色、占位文字的包围盒，用于把 mock 文字擦掉。

    python tools/sl_frame_fix.py
"""
import sys
from collections import Counter
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SLB = ROOT / "build" / "sl"


def region_stats(im, box):
    c = Counter(im.crop(box).getdata())
    return c.most_common(4)


def main():
    for name in ("save_data__1.png", "save_data__2.png"):
        im = Image.open(SLB / name).convert("RGBA")
        W, H = im.size
        print("== %s %dx%d" % (name, W, H))
        for label, box in (("左缩略图框", (10, 10, 170, 110)),
                           ("右上半", (185, 8, 428, 55)),
                           ("右下半", (185, 56, 428, 112)),
                           ("整条中线", (185, 56, 428, 64))):
            print("   %-8s %s  %s" % (label, box[2] - box[0],
                                      region_stats(im, box)))
        # 找“亮”像素（占位文字）的包围盒
        px = im.load()
        xs, ys = [], []
        for y in range(H):
            for x in range(180, W):
                r, g, b, a = px[x, y]
                if a > 40 and r > 110 and g > 90:
                    xs.append(x)
                    ys.append(y)
        if xs:
            print("   亮像素包围盒 x=%d..%d y=%d..%d  (n=%d)"
                  % (min(xs), max(xs), min(ys), max(ys), len(xs)))
        # 按行统计亮像素，找出两段文字的行范围
        rows = []
        for y in range(H):
            n = sum(1 for x in range(180, W)
                    if px[x, y][3] > 40 and px[x, y][0] > 110 and px[x, y][1] > 90)
            rows.append(n)
        seg, s = [], 0
        for i in range(1, H + 1):
            if i == H or (rows[i] > 2) != (rows[s] > 2):
                if rows[s] > 2:
                    seg.append((s, i - 1, max(rows[s:i])))
                s = i
        print("   亮像素行段:", seg)
    return 0


if __name__ == "__main__":
    sys.exit(main())
