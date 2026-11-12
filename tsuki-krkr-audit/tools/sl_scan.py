# -*- coding: utf-8 -*-
"""列出 saveload 界面美术的尺寸/模式，供还原布局用。"""
import glob
import os
import sys

from PIL import Image

d = sys.argv[1] if len(sys.argv) > 1 else r"extracted\data11\script\saveload"
for f in sorted(glob.glob(os.path.join(d, "*.png"))):
    try:
        im = Image.open(f)
        print("%-24s %4dx%-4d %s" % (os.path.basename(f), im.width, im.height, im.mode))
    except Exception as e:
        print(os.path.basename(f), "ERR", e)
