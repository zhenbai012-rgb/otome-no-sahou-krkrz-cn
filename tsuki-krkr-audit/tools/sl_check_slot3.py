# -*- coding: utf-8 -*-
"""直接量 sl_slot3.png 的文字区，判断占位文字是否真的擦掉了。

    python tools/sl_check_slot3.py
"""
import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
IMG = ROOT / "runtime" / "run" / "data" / "image"

im = Image.open(IMG / "sl_slot3.png").convert("RGBA")
print("size", im.size, "mtime", (IMG / "sl_slot3.png").stat().st_mtime)
for k in range(3):
    box = (k * 435 + 186, 6, k * 435 + 425, 113)
    c = im.crop(box)
    n = sum(1 for p in c.getdata() if p[3] > 40 and p[0] > 110 and p[1] > 90)
    print("帧 %d 文字区亮像素 %d" % (k, n))
sys.exit(0)
