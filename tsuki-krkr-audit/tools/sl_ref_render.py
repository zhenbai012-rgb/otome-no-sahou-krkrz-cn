# -*- coding: utf-8 -*-
"""按 layout_save.s 的原始坐标渲染「原版存档画面」参考图。

用途：当作 1:1 复刻的基准。所有坐标、图层、素材名都直接抄自
extracted/data11/script/saveload/layout_save.s，不做任何自行归纳。

    py -3.14 tools/sl_ref_render.py
"""
import io
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pipeline"))

from PIL import Image  # noqa: E402

import fix_dpng  # noqa: E402
from build_ui_assets import SLSRC, load_abmp  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "build" / "sl_ref"
OUT.mkdir(parents=True, exist_ok=True)

# layout_save.s：DataButton[0..9]
SLOT_X = [210, 650]
SLOT_Y = [70, 190, 310, 430, 550]
# 槽位内部：缩略图 160x90。原版 \sp,200,50 —— 相对按钮的缩略图原点
THUMB_DX, THUMB_DY = 10, 15


def png(name):
    return Image.open(SLSRC / name).convert("RGBA")


def main():
    back = Image.open(io.BytesIO(fix_dpng.convert((SLSRC / "save_back.png").read_bytes())))
    canvas = back.convert("RGBA").copy()

    slot_frames = load_abmp(SLSRC / "save_data.b")
    slot_n = slot_frames[0]
    slot_thumb = slot_frames[2]                 # 160x90 游戏 LOGO（空位占位）
    cap = load_abmp(SLSRC / "cation.b")[0]      # \m,1 → 帧0 = Save
    page_base = load_abmp(SLSRC / "button_page.b")[0]
    bsys = load_abmp(SLSRC / "button_sys.b")[0]
    bdlg = load_abmp(SLSRC / "button_dialog.b")[0]

    # 1) 标题 \p,0,20,500
    canvas.alpha_composite(cap, (0, 20))

    # 2) 10 个槽位 \p,210|650,70..550 —— 空位：缩略图区放游戏 LOGO
    for i in range(10):
        sx = SLOT_X[i // 5]
        sy = SLOT_Y[i % 5]
        canvas.alpha_composite(slot_n, (sx, sy))
        canvas.alpha_composite(slot_thumb, (sx + THUMB_DX, sy + THUMB_DY))

    # 3) 页码：第 1 页用 button_page.b，第 2..10 页用 pageXX01.png
    for i in range(10):
        img = page_base if i == 0 else png("page%02d01.png" % (i + 1))
        canvas.alpha_composite(img, (510 + 45 * i, 40))

    # 4) 翻页 \p,465,40 / \p,960,40
    canvas.alpha_composite(png("pageprev01.png"), (465, 40))
    canvas.alpha_composite(png("pagenext01.png"), (960, 40))

    # 5) F1..F5 快捷键提示 \p,160,100
    canvas.alpha_composite(png("save_shotcut.png"), (160, 100))

    # 6) 底部按钮 \p,x,690
    canvas.alpha_composite(png("sys_copy01.png"), (280, 690))     # データコピー 136x27
    canvas.alpha_composite(png("sys_delete01.png"), (430, 690))   # 136x27
    canvas.alpha_composite(bdlg, (600, 690))                      # 確認メッセージ 166x27
    canvas.alpha_composite(png("sys_load01.png"), (870, 690))     # ロードへ 132x31
    canvas.alpha_composite(bsys, (1020, 690))                     # Cancel 缺失 → 底座「戻る」

    p = OUT / "reference.png"
    canvas.convert("RGB").save(p)
    print("参考图:", p, canvas.size)


if __name__ == "__main__":
    main()
