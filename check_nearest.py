"""Exact PIL-nearest forward check: binding[dst] must equal native[floor((dst+0.5)*n/N)]."""
import numpy as np
from PIL import Image
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
NAT = MOD / "assets/environment/egypt-temple-v1"

for name in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    n = np.array(Image.open(NAT / name).convert("RGBA"))
    b = np.array(Image.open(RES / name).convert("RGBA"))
    h, w = n.shape[:2]
    H, W = b.shape[:2]
    xs = np.clip(np.floor((np.arange(W) + 0.5) * w / W).astype(int), 0, w - 1)
    ys = np.clip(np.floor((np.arange(H) + 0.5) * h / H).astype(int), 0, h - 1)
    ref = n[np.ix_(ys, xs)]
    diff = int((ref != b).any(axis=2).sum())
    print("%-30s %s -> %s   exact-nearest=%s  differing=%d" % (
        name, "%dx%d" % (w, h), "%dx%d" % (W, H), diff == 0, diff))
    if diff:
        ys2, xs2 = np.where((ref != b).any(axis=2))
        for y, x in list(zip(ys2, xs2))[:8]:
            print("     dst(%d,%d) binding=%s native=%s" % (x, y, b[y, x], ref[y, x]))
