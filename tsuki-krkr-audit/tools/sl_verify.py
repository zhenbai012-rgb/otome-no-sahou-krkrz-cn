# -*- coding: utf-8 -*-
"""核对存档界面资源：alpha 覆盖、关键像素，判断为什么底图不挡正文。

    python tools/sl_verify.py
"""
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
IMG = ROOT / "runtime" / "run" / "data" / "image"


def stats(p):
    im = Image.open(IMG / p).convert("RGBA")
    px = im.load()
    W, H = im.size
    n_op = sum(1 for y in range(0, H, 4) for x in range(0, W, 4) if px[x, y][3] > 8)
    n_all = len(range(0, H, 4)) * len(range(0, W, 4))
    pts = [(0, 0), (W // 2, H // 2), (W - 1, H - 1), (20, 20)]
    print("%-20s %4dx%-4d 不透明 %.1f%%  取样 %s"
          % (p, W, H, 100.0 * n_op / n_all,
             [px[x, y] for x, y in pts]))


for name in ("sl_save_back.png", "sl_load_back.png", "sl_slot.png", "sl_slot_on.png",
             "sl_cap_save.png", "sl_cap_load.png", "sl_nodata.png",
             "sl_pg1.png", "sl_pgon1.png", "sl_btn_cancel.png"):
    try:
        stats(name)
    except Exception as e:
        print("%-20s ERR %s" % (name, e))
