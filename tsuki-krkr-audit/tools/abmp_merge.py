# -*- coding: utf-8 -*-
"""把 tools/_abmp 下导出的同名图层按「同尺寸分组」依序合成，输出到 merged/。"""
import glob
import os
from collections import OrderedDict

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "tools", "_abmp")
OUT = os.path.join(SRC, "merged")
os.makedirs(OUT, exist_ok=True)

groups = OrderedDict()
for p in sorted(glob.glob(os.path.join(SRC, "*.png"))):
    base = os.path.basename(p)
    stem, idx = base.rsplit("__", 1)
    idx = int(os.path.splitext(idx)[0])
    with Image.open(p) as im:
        size = im.size
    groups.setdefault((stem, size), []).append((idx, p))

for (stem, size), items in groups.items():
    items.sort()
    canvas = Image.new("RGBA", size, (0, 0, 0, 0))
    for _, p in items:
        canvas.alpha_composite(Image.open(p).convert("RGBA"))
    dst = os.path.join(OUT, "%s_%dx%d.png" % (stem, size[0], size[1]))
    canvas.save(dst)
    print("%s %dx%d  %d 层 -> %s" % (stem, size[0], size[1], len(items), dst))
