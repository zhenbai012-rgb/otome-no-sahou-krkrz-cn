# -*- coding: utf-8 -*-
"""
生成原版 UI 皮肤资源 —— 严格按解包模板，不自行归纳规则。

依据：
  extracted/data12/avg2/imoscripter_template_message.txt
    $full01  =mode:stack, file:WindowFrame_Full,   textarea:920:1000
    $window01=mode:cls,   file:WindowFrame_Window, textarea:920:300
    $fontdef =fontsize:24:24
  extracted/data12/avg2/window/layout_window.s
    NameText  /ts,0,0,400,50  /o,"[f,1][s,20,20][c,$FFFFFFFF]【名前】"
    SysButton /p,450..1170,703,1550
  extracted/data0/system/etc/game.dat   ScreenWidth=1280 ScreenHeight=720

原版逻辑坐标 1600x900，渲染 1280x720，比例 0.8。

产物（runtime/run/data/image/）：
  msgfull.png    全屏模式框体：windowframe_full__1.png 1280x720
  msgwindow.png  窗口模式框体：windowframe_window.png 300x50 拉伸成 1280x300
  两者都把 9 个系统按钮合成进图片里 —— KAG3 消息层覆盖在 character layer
  之上，贴在图形层的按钮会被框体盖住（「按钮跑到对话框后面」的根因）。

按钮由 [position] 的 frame 属性按模式切换，见 convert_s3.py 的 set_msg_mode。
"""
import shutil
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "extracted" / "data11" / "avg" / "window"
DST = ROOT / "runtime" / "run" / "data" / "image"

W, H = 1280, 720
FRAME_H = 300
FRAME_TOP = H - FRAME_H          # 420
SCALE = 0.8

# layout_window.s 的 SysButton 逻辑 y=703 落在文字区中部（渲染 562）。
# 下移到框体底部（渲染 664，窗口模式框内 244），由 marginb=60 避开正文。
BUTTON_Y = 830
BUTTONS = [
    ("qsave01.png",   450, BUTTON_Y), ("qload01.png",   540, BUTTON_Y),
    ("return01.png",  630, BUTTON_Y), ("save01.png",    720, BUTTON_Y),
    ("load01.png",    810, BUTTON_Y), ("config01.png",  900, BUTTON_Y),
    ("skip01.png",    990, BUTTON_Y), ("auto01.png",   1080, BUTTON_Y),
    ("log01.png",    1170, BUTTON_Y),
]


def build_buttonbar():
    """9 个按钮合成到 1280x720 透明图，供两套框体取用。"""
    DST.mkdir(parents=True, exist_ok=True)
    bar = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    for name, x, y in BUTTONS:
        p = SRC / name
        if not p.exists():
            continue
        btn = Image.open(p).convert("RGBA")
        btn = btn.resize((max(1, int(btn.width * SCALE)),
                          max(1, int(btn.height * SCALE))), Image.LANCZOS)
        bar.alpha_composite(btn, (int(x * SCALE), int(y * SCALE)))
    out = DST / "buttonbar.png"
    bar.save(out)
    return out


def build_msgfull(bar):
    """全屏模式：$full01 / WindowFrame_Full，原图 1280x720。"""
    im = Image.open(SRC / "windowframe_full__1.png").convert("RGBA")
    assert im.size == (W, H), f"尺寸异常 {im.size}"
    frame = im.copy()
    frame.alpha_composite(bar, (0, 0))
    out = DST / "msgfull.png"
    frame.save(out)
    return out


def stretch9(src, W, H):
    """按 KAG3/QLIE 的 frameGraphic 规则做九宫格拉伸。

    四角保持原始像素，四条边单向拉伸，中心双向拉伸 —— 直接 resize 会把
    边框与四角花纹拉糊，达不到原游戏画质。
    """
    iw, ih = src.size
    x1, y1 = iw // 3, ih // 3
    x2, y2 = iw - x1, ih - y1
    mw, mh = W - 2 * x1, H - 2 * y1
    if mw <= 0 or mh <= 0:
        return src.resize((W, H), Image.LANCZOS)
    out = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    blocks = [
        ((0, 0, x1, y1),      (0, 0, x1, y1)),
        ((x1, 0, x2, y1),     (x1, 0, mw, y1)),
        ((x2, 0, iw, y1),     (x1 + mw, 0, x1, y1)),
        ((0, y1, x1, y2),     (0, y1, x1, mh)),
        ((x1, y1, x2, y2),    (x1, y1, mw, mh)),
        ((x2, y1, iw, y2),    (x1 + mw, y1, x1, mh)),
        ((0, y2, x1, ih),     (0, y1 + mh, x1, y1)),
        ((x1, y2, x2, ih),    (x1, y1 + mh, mw, y1)),
        ((x2, y2, iw, ih),    (x1 + mw, y1 + mh, x1, y1)),
    ]
    for box, (dx, dy, dw, dh) in blocks:
        part = src.crop(box)
        if part.size != (dw, dh):
            part = part.resize((dw, dh), Image.LANCZOS)
        out.alpha_composite(part, (dx, dy))
    return out


def build_msgwindow(bar):
    """窗口模式：$window01 / WindowFrame_Window，300x50 九宫格素材拉伸到 1280x300。"""
    im = Image.open(SRC / "windowframe_window.png").convert("RGBA")
    frame = stretch9(im, W, FRAME_H)
    # 取按钮条中对应消息框区域（全局 y=420..720 -> 框内 0..300）
    frame.alpha_composite(bar.crop((0, FRAME_TOP, W, H)), (0, 0))
    out = DST / "msgwindow.png"
    frame.save(out)
    return out


def build_flash():
    """闪白层，供 macros.ks 的 fx 宏使用。

    原版 `extracted/data2/画像/effect/フラッシュ.b` 等容器存在，
    但解包转出的 フラッシュ*.png 全部是 0 字节、无法加载。
    原版闪白是纯白瞬时全屏覆盖，这里用 alpha=210 的白色层等价还原。
    """
    DST.mkdir(parents=True, exist_ok=True)
    im = Image.new("RGBA", (W, H), (255, 255, 255, 210))
    out = DST / "flash.png"
    im.save(out)
    return out


def copy_icons():
    DST.mkdir(parents=True, exist_ok=True)
    n = 0
    for name in ("click.png", "close01.png", "close02.png",
                 "volumedisp__1.png", "volumedisp__2.png"):
        p = SRC / name
        if p.exists():
            shutil.copy2(p, DST / name.lower())
            n += 1
    return n


def build_ui_init():
    """启动默认用窗口模式；剧本里的 ^message,$full01 会切到全屏模式。"""
    lines = [
        "; 原版 UI 皮肤 —— 按 imoscripter_template_message.txt 的两种模式切换",
        "; $window01 = mode:cls   / WindowFrame_Window / textarea 920x300",
        "; $full01   = mode:stack / WindowFrame_Full   / textarea 920x1000",
        "; 框体图里已合成 9 个系统按钮（消息层覆盖图形层，贴在 layer 会被盖住）",
        '[position layer=message0 page=fore frame="msgwindow" '
        'left=0 top=420 width=1280 height=300 '
        'marginl=180 margint=44 marginr=180 marginb=60 visible=true]',
        '[glyph page="click.png" fix=true left=960 top=528]',
        "[return]",
    ]
    p = ROOT / "runtime" / "run" / "data" / "scenario" / "ui_init.ks"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return p


def main():
    bar_path = build_buttonbar()
    bar = Image.open(bar_path).convert("RGBA")
    f = build_msgfull(bar)
    w = build_msgwindow(bar)
    n = copy_icons()
    fl = build_flash()
    k = build_ui_init()
    print(f"全屏框   : {f}  {Image.open(f).size}")
    print(f"窗口框   : {w}  {Image.open(w).size}")
    print(f"按钮条   : {bar_path}  {bar.size}")
    print(f"闪白层   : {fl}  {Image.open(fl).size}")
    print(f"独立图标 : {n} 个")
    print(f"UI 脚本  : {k}")


if __name__ == "__main__":
    main()
