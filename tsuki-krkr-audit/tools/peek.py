# -*- coding: utf-8 -*-
"""素材体检：打印透明包围盒 / 颜色数 / 采样色，并把图放大另存便于肉眼查看。

用法: python tools/peek.py <图片> [<图片> ...]
放大图写到 tools/_peek/<原名>_x4.png
"""
import os
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "tools", "_peek")


def peek(p):
    im = Image.open(p).convert("RGBA")
    w, h = im.size
    bbox = im.getbbox()
    colors = im.getcolors(maxcolors=1 << 20)
    ncol = len(colors) if colors else ">1M"
    print("-" * 60)
    print(os.path.basename(p), "%dx%d" % (w, h), "非透明包围盒", bbox,
          "颜色数", ncol)
    # 采样：四角 + 中心
    for name, xy in (("LT", (0, 0)), ("RT", (w - 1, 0)),
                     ("LB", (0, h - 1)), ("RB", (w - 1, h - 1)),
                     ("C", (w // 2, h // 2))):
        print("   %s %s" % (name, im.getpixel(xy)))
    if colors:
        top = sorted(colors, reverse=True)[:4]
        print("   主色", [(c, "0x%02X%02X%02X%02X" % rgba) for c, rgba in top])
    os.makedirs(OUT, exist_ok=True)
    scale = max(1, min(8, 900 // max(w, 1), 520 // max(h, 1)))
    im.resize((w * scale, h * scale), Image.NEAREST).save(
        os.path.join(OUT, os.path.splitext(os.path.basename(p))[0] + "_x%d.png" % scale))
    print("   放大 x%d -> tools/_peek/" % scale)


for rel in sys.argv[1:]:
    p = rel if os.path.isabs(rel) else os.path.join(ROOT, rel)
    peek(p)
