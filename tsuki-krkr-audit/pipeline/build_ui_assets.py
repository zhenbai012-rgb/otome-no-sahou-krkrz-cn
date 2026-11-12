# -*- coding: utf-8 -*-
"""
生成原版 UI 皮肤资源 —— 数据全部来自解包文件，不是猜测。

  game.dat                         ScreenWidth=1280 ScreenHeight=720
  imoscripter_template_message.txt $fontdef=fontsize:24:24
                                   $window01=mode:cls,file:WindowFrame_Window,
                                             textarea:920:300,x:0,y:0,pri:1100
  layout_window.s                  NameText /ts,0,0,400,50 /p,300,538,1550
                                   格式 "[f,1][s,20,20][c,$FFFFFFFF]【名前】"
                                   SysButton[2..10] /p,450..1170,703,1550
                                   CursorImage /p,1200,660,1550
  windowframe_full__1.png          1280x720 深紫半透明全屏框 + 四角蝴蝶花纹

原版逻辑坐标 1600x900，渲染 1280x720，比例 0.8。

产物：runtime/run/data/image/msgframe.png、ui/buttonbar.png
      runtime/run/data/scenario/ui_init.ks
"""
import shutil
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "extracted" / "data11" / "avg" / "window"
DST = ROOT / "runtime" / "run" / "data" / "image"

W, H = 1280, 720
FRAME_H = 300
SCALE = 0.8

BUTTONS = [
    ("qsave01.png",   450, 703), ("qload01.png",   540, 703),
    ("return01.png",  630, 703), ("save01.png",    720, 703),
    ("load01.png",    810, 703), ("config01.png",  900, 703),
    ("skip01.png",    990, 703), ("auto01.png",   1080, 703),
    ("log01.png",    1170, 703),
]


def build_msgframe():
    """把原版全屏框的下半部裁成底部消息窗，补上两角花纹与顶边线。"""
    im = Image.open(SRC / "windowframe_full__1.png").convert("RGBA")
    assert im.size == (W, H), f"尺寸异常 {im.size}"
    frame = im.crop((0, H - FRAME_H, W, H)).copy()

    corner = 90
    frame.alpha_composite(im.crop((0, 0, corner, corner)), (0, 0))
    frame.alpha_composite(im.crop((W - corner, 0, W, corner)), (W - corner, 0))
    line = im.crop((0, 358, W, 361)).resize((W, 3))
    frame.alpha_composite(line, (0, 0))

    DST.mkdir(parents=True, exist_ok=True)
    out = DST / "msgframe.png"
    frame.save(out)
    return out


def build_buttonbar():
    """把 9 个按钮 + 场景跳过 + 点击等待图标合成到一张 1280x720 透明图。

    合成成一张图是关键：KAG3 的 [image] 每次加载会替换同一 layer 的内容，
    逐个 [image] 只会留下最后一张。
    """
    bar = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    for name, x, y in BUTTONS:
        p = SRC / name
        if not p.exists():
            continue
        btn = Image.open(p).convert("RGBA")
        bar.alpha_composite(btn, (int(x * SCALE), int(y * SCALE)))

    extra = [("sceneskip01.png", 1280, 820),
             ("nextvoice.png", 1230, 820)]
    for name, x, y in extra:
        p = SRC / name
        if not p.exists():
            continue
        img = Image.open(p).convert("RGBA")
        px, py = int(x * SCALE), int(y * SCALE)
        px = min(px, W - img.width)
        py = min(py, H - img.height)
        bar.alpha_composite(img, (px, py))

    # 放在 image/ 根目录：KAG3 对启动时未枚举的新子目录解析不稳定
    out = DST / "buttonbar.png"
    bar.save(out)
    return out


def copy_icons():
    """点击等待图标单独留一份，供 [glyph] 用。"""
    ui = DST
    ui.mkdir(parents=True, exist_ok=True)
    n = 0
    for name in ("click.png", "close01.png", "close02.png",
                 "volumedisp__1.png", "volumedisp__2.png"):
        p = SRC / name
        if p.exists():
            shutil.copy2(p, ui / name.lower())
            n += 1
    return n


def build_ui_init():
    """常驻 UI 层：一张按钮条贴到 14 号层，不被 [cm] 清掉。"""
    lines = [
        "; 原版 UI 皮肤 —— 常驻系统按钮条",
        "; 坐标来自 layout_window.s（1600x900 逻辑 -> 1280x720，比例 0.8）",
        "; 合成成一张图贴在 14 号层；[cm] 只清消息层，不影响这里",
        "[layopt layer=14 page=fore visible=true]",
        '[layopt layer=14 page=fore left=0 top=0 visible=true]',
        '[image layer=14 page=fore storage="buttonbar.png"]',
        "; 点击等待图标交给 KAG 的 glyph，位置随文字末尾",
        '[glyph page="click.png" fix=true left=960 top=528]',
        "[return]",
    ]
    p = ROOT / "runtime" / "run" / "data" / "scenario" / "ui_init.ks"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return p


def main():
    f = build_msgframe()
    b = build_buttonbar()
    n = copy_icons()
    k = build_ui_init()
    print(f"消息框   : {f}  {Image.open(f).size}")
    print(f"按钮条   : {b}  {Image.open(b).size}")
    print(f"独立图标 : {n} 个")
    print(f"UI 脚本  : {k}")


if __name__ == "__main__":
    main()
