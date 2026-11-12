# -*- coding: utf-8 -*-
"""查为什么占位文字没被擦掉：统计各帧文字区的颜色分布。

    python tools/sl_dbg_clean.py
"""
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "pipeline"))

from PIL import Image
from build_ui_assets import SL_TEXT_BOX, SLSRC, clean_slot_frame, load_abmp

frames = load_abmp(SLSRC / "save_data.b")
for i, f in enumerate(frames):
    print("frame %d %s %s" % (i, f.size, f.mode))
    if f.size != (435, 120):
        continue
    c = f.crop(SL_TEXT_BOX)
    cnt = Counter(c.convert("RGBA").getdata())
    print("   文字区 top5:", cnt.most_common(5))
    before = sum(1 for p in c.convert("RGBA").getdata() if p[3] > 40 and p[0] > 110 and p[1] > 90)
    out = clean_slot_frame(f)
    after = sum(1 for p in out.crop(SL_TEXT_BOX).convert("RGBA").getdata()
                if p[3] > 40 and p[0] > 110 and p[1] > 90)
    print("   命中亮像素 before=%d after=%d" % (before, after))
