import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
NEW = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"

o = np.array(Image.open(os.path.join(ORIG, "backdrop", "13_the burning basement.png")).convert("RGBA")).astype(float)
n = np.array(Image.open(os.path.join(NEW, "temple_walls_and_floor_520x468.png")).convert("RGBA")).astype(float)

def L(a):
    return 0.299*a[...,0] + 0.587*a[...,1] + 0.114*a[...,2]

Lo, Ln = L(o), L(n)
Ao, An = o[...,3] > 0, n[...,3] > 0

def bands(tile_x, tile_y, w=260, h=234, axis="row", step=1):
    x0, y0 = tile_x*260, tile_y*234
    sl = (slice(y0, y0+h), slice(x0, x0+w)) if axis == "row" else (slice(y0, y0+h), slice(x0, x0+w))
    if axis == "row":
        for y in range(y0, y0+h):
            m = Ao[y, x0:x0+w]
            print("  y=%3d L=%6.1f op=%.2f | new L=%6.1f" % (y, Lo[y, x0:x0+w][m].mean() if m.any() else -1, m.mean(),
                  Ln[y, x0:x0+w][An[y, x0:x0+w]].mean() if An[y, x0:x0+w].any() else -1))
    else:
        for x in range(x0, x0+w):
            m = Ao[y0:y0+h, x]
            print("  x=%3d L=%6.1f op=%.2f | new L=%6.1f" % (x, Lo[y0:y0+h, x][m].mean() if m.any() else -1, m.mean(),
                  Ln[y0:y0+h, x][An[y0:y0+h, x]].mean() if An[y0:y0+h, x].any() else -1))

print("### tile (0,0) row profile, every 2px, y=0..90")
for y in range(0, 90, 2):
    m = Ao[y, 0:260]; mn = An[y, 0:260]
    print("  y=%3d orig L=%6.1f op=%.2f | new L=%6.1f" % (y, Lo[y,0:260][m].mean(), m.mean(), Ln[y,0:260][mn].mean() if mn.any() else -1))

print("\n### tile (0,0) col profile, every 2px, x=0..70")
for x in range(0, 70, 2):
    m = Ao[0:234, x]; mn = An[0:234, x]
    print("  x=%3d orig L=%6.1f op=%.2f | new L=%6.1f" % (x, Lo[0:234,x][m].mean(), m.mean(), Ln[0:234,x][mn].mean() if mn.any() else -1))

print("\n### tile (1,0) col profile near right edge x=400..519")
for x in range(400, 520, 2):
    m = Ao[0:234, x]; mn = An[0:234, x]
    print("  x=%3d orig L=%6.1f op=%.2f | new L=%6.1f op=%.2f" % (x, Lo[0:234,x][m].mean() if m.any() else -1, m.mean(), Ln[0:234,x][mn].mean() if mn.any() else -1, mn.mean()))
