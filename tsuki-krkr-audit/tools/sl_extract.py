# -*- coding: utf-8 -*-
"""把 saveload 的 DPNG（save_back/load_back）解成标准 PNG 并用 abmp 拆帧。

    python tools/sl_extract.py            # 只看尺寸
    python tools/sl_extract.py --write    # 同时写到 build/sl/

产物放到 build/sl/（可随时删），不改 extracted 原始解包产物。
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "pipeline"))

SRC = ROOT / "extracted" / "data11" / "script" / "saveload"
OUT = ROOT / "build" / "sl"


def main():
    write = "--write" in sys.argv
    if write:
        OUT.mkdir(parents=True, exist_ok=True)

    # --- DPNG：save_back / load_back ---
    from fix_dpng import convert
    from PIL import Image
    import io

    for n in ("save_back.png", "load_back.png"):
        data = (SRC / n).read_bytes()
        blob = convert(data)          # 返回 PNG 字节流
        im = Image.open(io.BytesIO(blob))
        print("%-16s %4dx%-4d %s" % (n, im.width, im.height, im.mode))
        if write:
            (OUT / n).write_bytes(blob)

    # --- abmp：cation / button_page / button_sys / button_dialog / *_data ---
    from build_ui_assets import load_abmp

    for n in ("cation.b", "button_page.b", "button_sys.b", "button_dialog.b",
              "save_data.b", "load_data.b"):
        frames = load_abmp(SRC / n)
        print("%-16s %d 帧: %s" % (n, len(frames),
                                   ", ".join("%dx%d" % f.size for f in frames)))
        if write:
            for i, f in enumerate(frames, 1):
                f.save(OUT / ("%s__%d.png" % (n[:-2], i)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
