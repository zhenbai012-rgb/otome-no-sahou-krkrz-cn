"""Choose the floor window so that its TOP row is a real plank seam.

Tiling then puts a seam exactly at every 26.4-native-px boundary, i.e. a brick
row every 20 world pixels, while the interior stays flat sandstone.
"""
import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
BIND = r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source\temple_walls_and_floor.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"

im = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
L = 0.299 * im[..., 0] + 0.587 * im[..., 1] + 0.114 * im[..., 2]
A = im[..., 3]
SX, SY = 1322 / 520, 1190 / 468
CW, CH = 53, 26

band = L[56:234, 58:234]
seam_mean = band.mean()
print("floor band mean L %.1f" % seam_mean)

results = []
for y in range(56, 234 - CH - 2):
    row = L[y, 60:230]
    if A[y, 60:230].min() < 252:
        continue
    rowm = row.mean()
    # a seam row must be clearly darker than the local plank surface
    if rowm > seam_mean - 1.0:
        continue
    for x in range(58, 234 - CW - 1):
        win = L[y:y + CH, x:x + CW]
        wa = A[y:y + CH, x:x + CW]
        if wa.min() < 252:
            continue
        if win.min() < 18 or win.max() > 92:
            continue
        score = win.var() + np.abs(np.diff(win, axis=1)).mean() * 2.0
        results.append((score, x, y, rowm, win.var()))
results.sort()
print("top 12 (score x y seamL var):")
for r in results[:12]:
    print("   %.1f  x=%3d y=%3d seamL=%.1f var=%.1f" % r)

best = results[0]
_, x0, y0 = best[0], best[1], best[2]
print("chosen native", x0, y0, "-> binding", int(round(x0 * SX)), int(round(y0 * SY)))

bind = Image.open(BIND).convert("RGBA")
bx, by = int(round(x0 * SX)), int(round(y0 * SY))
tile = bind.crop((bx, by, bx + 134, by + 67))
tile.resize((134 * 4, 67 * 4), Image.NEAREST).convert("RGB").save(os.path.join(OUT, "floor_C_seam_patch_4x.png"))

small = tile.resize((26, 13), Image.BILINEAR)
out = Image.new("RGBA", (676, 364), (0, 0, 0, 0))
for row in range(28):
    off = -13 if row % 2 else 0
    for col in range(27 if row % 2 else 26):
        x = off + col * 26
        left, right = max(0, x), min(676, x + 26)
        if right <= left:
            continue
        fl = int(round((left - x) / 26 * 26))
        fr = int(round((right - x) / 26 * 26))
        out.alpha_composite(small.crop((fl, 0, fr, 13)), (left, row * 13))
out.convert("RGB").save(os.path.join(OUT, "floor_C_seam_tiled.png"))
print("saved floor_C_seam_tiled.png")
