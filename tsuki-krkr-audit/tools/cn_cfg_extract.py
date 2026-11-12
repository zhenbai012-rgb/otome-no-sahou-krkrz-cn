# -*- coding: utf-8 -*-
"""从中文版截图切出设置界面的按钮，作为移植版素材。

中文补丁只发布了一个 exe，UI 图不落地在 pack 里（扫过 exe：无明文串、无 pack 头），
所以只能拿实机截图当源。做法是「按布局预期位置开搜索窗，在窗内找金色描边」，
而不是全图找连通块——按钮彼此靠得近，全图分割容易连成一片。

    py -3.14 tools/cn_cfg_extract.py
"""
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pipeline"))

ROOT = Path(__file__).resolve().parent.parent
SHOT = Path(r"C:\Users\27828\.workbuddy\clipboard-images"
            r"\clipboard-2026-11-12T11-58-54-115Z-fe501e0b.jpg")
OUT = ROOT / "build" / "cn_cfg"
TITLE_H = 36
SCALE = 1.25          # 1280 布局坐标 -> 1600 画布

# layout_basic.s 的 24 个按钮（x, y），顺序即 CFG.TABLE 的顺序
BTNS = [
    (360, 155), (510, 155), (360, 295), (510, 295), (360, 340), (510, 340),
    (360, 426), (510, 425), (360, 470), (510, 470),
    (980, 155), (1130, 155), (980, 230), (1130, 230), (980, 275), (1130, 275),
    (980, 355), (1130, 355), (980, 405), (1130, 405), (980, 455), (1130, 455),
    (360, 225), (510, 225),
]
BW, BH = 136, 27
YOFF = -15.5   # 实测：中文版按钮比 layout 坐标×1.25 高约 15px


def load_canvas():
    im = Image.open(SHOT).convert("RGB")
    w, h = im.size
    client = im.crop((2, TITLE_H, w - 2, h))
    return client.resize((1600, 900), Image.LANCZOS)


def gold(a):
    r = a[:, :, 0].astype(int); g = a[:, :, 1].astype(int); b = a[:, :, 2].astype(int)
    return (r > 195) & (g > 170) & (b > 90) & (b < 200) & (r - b > 45)


def find_box(a, cx, cy, hw=82, hh=23):
    """在 (cx,cy) 周围找金色描边的包围盒。"""
    H, W = a.shape[:2]
    x0, x1 = max(0, cx - hw), min(W, cx + hw)
    y0, y1 = max(0, cy - hh), min(H, cy + hh)
    win = a[y0:y1, x0:x1]
    m = gold(win)
    if m.sum() < 40:
        return None
    ys, xs = np.nonzero(m)
    return (x0 + xs.min(), y0 + ys.min(), x0 + xs.max(), y0 + ys.max())


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    c = load_canvas()
    a = np.array(c)
    dbg = c.copy()
    d = ImageDraw.Draw(dbg)
    ok = 0
    for i, (bx, by) in enumerate(BTNS):
        cx = int((bx + BW / 2) * SCALE)
        cy = int((by + BH / 2) * SCALE + YOFF)
        box = find_box(a, cx, cy)
        if not box:
            print("%2d 未找到 (预期 %d,%d)" % (i, cx, cy))
            continue
        x0, y0, x1, y1 = box
        d.rectangle(box, outline=(255, 0, 0), width=2)
        if (x1 - x0) < 130:
            print("%2d 宽度不足 %d，跳过" % (i, x1 - x0 + 1))
            continue
        crop = c.crop((x0 - 2, y0 - 2, x1 + 3, y1 + 3))
        crop.save(OUT / ("btn_%02d.png" % i))
        ok += 1
        print("%2d box=%s  %dx%d" % (i, box, x1 - x0 + 1, y1 - y0 + 1))
    dbg.resize((1000, 562)).save(OUT / "detect.png")
    print("成功 %d/24 -> %s" % (ok, OUT))


if __name__ == "__main__":
    main()
