# -*- coding: utf-8 -*-
"""对比点击前后的截图，判断存档画面到底盖住了什么。

    python tools/sl_shot_diff.py logs/pre_3.png logs/btn_3.png
"""
import sys

from PIL import Image


def box_stats(im, box):
    c = im.crop(box).convert("RGB")
    px = list(c.getdata())
    mx = max(max(p) for p in px)
    avg = tuple(sum(p[i] for p in px) // len(px) for i in range(3))
    return mx, avg


def main():
    a = Image.open(sys.argv[1]).convert("RGB")
    b = Image.open(sys.argv[2]).convert("RGB")
    print("A", a.size, "B", b.size)
    W, H = a.size
    boxes = {
        "正文文字区(左上下)": (int(W * .12), int(H * .08), int(W * .70), int(H * .20)),
        "左上角装饰": (0, 0, int(W * .10), int(H * .12)),
        "按钮条(下中)": (int(W * .22), int(H * .85), int(W * .80), int(H * .95)),
        "画面正中": (int(W * .40), int(H * .40), int(W * .60), int(H * .60)),
    }
    for k, bx in boxes.items():
        print("%-18s A max=%-3d avg=%-16s | B max=%-3d avg=%s"
              % (k, *box_stats(a, bx), *box_stats(b, bx)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
