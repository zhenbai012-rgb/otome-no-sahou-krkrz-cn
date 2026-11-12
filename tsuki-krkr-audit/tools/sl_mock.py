# -*- coding: utf-8 -*-
"""按 layout_save.s / layout_load.s 的坐标，把原版存档界面拼成静态预览图。

    python tools/sl_mock.py save
    python tools/sl_mock.py load

产物：build/sl/mock_save.png / mock_load.png（1280x720）
目的：在写 TJS 之前用像素确认坐标、层级与文字位置。
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
SL = ROOT / "extracted" / "data11" / "script" / "saveload"
BUILD = ROOT / "build" / "sl"

# ---- layout_save.s 的坐标（原样抄录，勿臆改）----
SLOT_W, SLOT_H = 435, 120
SLOT_X = (210, 650)
SLOT_Y = (70, 190, 310, 430, 550)
PAGE_Y = 40
PAGE_LEFT = 510          # 第 1 页
PAGE_STEP = 45
PAGE_PREV_X = 465
PAGE_NEXT_X = 960
PAGE_SIZE = 40

SYS_Y = 690
SYS = {                  # name: (x, art prefix, w, h)
    "copy":   (280, "sys_copy", 136, 27),
    "delete": (430, "sys_delete", 136, 27),
    "dialog": (600, "sys_dialog", 166, 27),
    "change": (870, "sys_load", 132, 31),
    "cancel": (1020, "sys_cancel", 132, 31),
}


def font(size):
    for name in ("Yu Gothic UI", "Meiryo", "MSGothic.ttc", "SimHei"):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            continue
    return ImageFont.load_default()


def pick(*names):
    """在 build 目录 / 解包目录里找第一个存在的图；都没有就返回 None。"""
    for n in names:
        for d in (BUILD, SL):
            p = d / n
            if p.exists():
                return Image.open(p).convert("RGBA")
    return None


FILL = (42, 24, 43, 128)      # 面板填充色（实测）
TEXT_BOX = (186, 6, 425, 113)  # 面板内文字区，避开边框与缩略图框


def clean_frame(im):
    """擦掉美术里烘死的「・Title・」「・Date・」占位文字。

    占位文字是单一平涂色 (164,127,166,192)，面板填充是 (42,24,43,128)，
    只替换文字区内的亮像素，边框（淡紫/金色）在文字区之外，不受影响。
    """
    im = im.copy()
    px = im.load()
    x0, y0, x1, y1 = TEXT_BOX
    n = 0
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            r, g, b, a = px[x, y]
            if a > 40 and r > 110 and g > 90:
                px[x, y] = FILL
                n += 1
    return im, n


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "save"
    base = Image.open(BUILD / ("%s_back.png" % mode)).convert("RGBA")
    frame, n = clean_frame(Image.open(BUILD / "save_data__1.png").convert("RGBA"))
    if "--clean" in sys.argv:
        frame.save(BUILD / ("%s_frame.png" % mode))
        print("擦掉占位像素", n)

    cv = base.copy()
    for cx in SLOT_X:
        for cy in SLOT_Y:
            cv.alpha_composite(frame, (cx, cy))
    # 页码：page0101.png 在解包里缺（只有 02..10），第 1 页先用 02 的图顶位
    pat = pick("button_page__1.png")
    for i in range(10):
        cv.alpha_composite(pat, (PAGE_LEFT + i * PAGE_STEP, PAGE_Y))
        n = pick("page%02d01.png" % (i + 1), "page%02d02.png" % (i + 1))
        if n:
            cv.alpha_composite(n, (PAGE_LEFT + i * PAGE_STEP, PAGE_Y))
    for img, x in ((pick("pageprev01.png"), PAGE_PREV_X),
                   (pick("pagenext01.png"), PAGE_NEXT_X)):
        if img:
            cv.alpha_composite(img, (x, PAGE_Y))
    # 底部按钮
    for k, (x, _pfx, _w, _h) in SYS.items():
        img = pick("sys_%s01.png" % k)
        if img:
            cv.alpha_composite(img, (x, SYS_Y))
    # 标题
    cap = pick("cation__%d.png" % (1 if mode == "save" else 2))
    if cap:
        cv.alpha_composite(cap, (10, 14))

    # 槽位文字（模拟原版四行）
    d = ImageDraw.Draw(cv)
    f16 = font(16)
    f13 = font(13)
    for k in range(10):
        cx = SLOT_X[k // 5]
        cy = SLOT_Y[k % 5]
        tx, ty = cx + 190, cy + 14
        d.text((tx, ty), "第三十一章・旧校舎の午后", font=f16, fill=(255, 255, 255, 235))
        d.text((tx, ty + 22), "ルート：樱小路露娜", font=f13, fill=(210, 200, 220, 220))
        d.text((tx, ty + 44), "0000.00/00 00:00.00", font=f13, fill=(210, 200, 220, 220))
        d.text((tx, ty + 64), "「……这就是、你所期望的形状吗」", font=f13,
               fill=(200, 190, 210, 200))
    # 缩略图占位
    th = Image.open(BUILD / "save_data__3.png").convert("RGBA")
    for cx in SLOT_X:
        for cy in SLOT_Y:
            cv.alpha_composite(th, (cx + 10, cy + 12))

    out = BUILD / ("mock_%s.png" % mode)
    cv.convert("RGB").save(out)
    print(out)
    return 0


if __name__ == "__main__":
    sys.exit(main())
