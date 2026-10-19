"""Reproduce the binding from the installed native art with PIL and compare byte-for-byte."""
import numpy as np
from PIL import Image
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
NAT = MOD / "assets/environment/egypt-temple-v1"
SIZES = {"temple_walls_and_floor.png": (1322, 1190),
         "temple_door_atlas.png": (1122, 1402),
         "temple_rocks_atlas.png": (1254, 1254)}

for name, size in SIZES.items():
    n = Image.open(NAT / name).convert("RGBA")
    b = Image.open(RES / name).convert("RGBA")
    redo = n.resize(size, Image.NEAREST)
    a1 = np.array(redo)
    a2 = np.array(b)
    diff = int((a1 != a2).any(axis=2).sum())
    print("%-30s reparsed-nearest identical=%s differing=%d" % (name, diff == 0, diff))
    if diff:
        ys, xs = np.where((a1 != a2).any(axis=2))
        for y, x in list(zip(ys, xs))[:6]:
            print("     dst(%d,%d) installed=%s  reproduced=%s" % (x, y, a2[y, x], a1[y, x]))
