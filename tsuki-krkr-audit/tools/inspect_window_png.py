# -*- coding: utf-8 -*-
"""列出 data11/avg/window 下 PNG 的尺寸，用于核对按钮素材。"""
import glob
import os
import sys

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
D = os.path.join(ROOT, "extracted", "data11", "avg", "window")

for f in sorted(glob.glob(os.path.join(D, "*.png"))):
    try:
        im = Image.open(f)
        print(os.path.basename(f), im.size, im.mode)
    except Exception as e:  # noqa
        print(os.path.basename(f), "ERR", e)
