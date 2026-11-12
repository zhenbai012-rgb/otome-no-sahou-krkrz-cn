# -*- coding: utf-8 -*-
"""把截图的某个矩形放大存成新图，方便看清细节。

    python tools/sl_crop.py logs/btn_3.png logs/crop.png 140 70 420 160 3
"""
import sys

from PIL import Image


def main():
    src, dst = sys.argv[1], sys.argv[2]
    x0, y0, x1, y1 = (int(v) for v in sys.argv[3:7])
    k = int(sys.argv[7]) if len(sys.argv) > 7 else 3
    im = Image.open(src).convert("RGB").crop((x0, y0, x1, y1))
    im = im.resize((im.width * k, im.height * k), Image.NEAREST)
    im.save(dst)
    print(dst, im.size)
    return 0


if __name__ == "__main__":
    sys.exit(main())
