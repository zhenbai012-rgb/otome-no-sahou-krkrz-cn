"""Pick the 53x26 floor window with the smallest visible tiling discontinuity.

Tiling wraps row y+25 into row y and column x+52 into column x, so score the
mismatch across those wrap edges together with interior edge energy.
"""
import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
im = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
L = 0.299 * im[..., 0] + 0.587 * im[..., 1] + 0.114 * im[..., 2]
A = im[..., 3]

CW, CH = 53, 26
rows = []
for y in range(56, 234 - CH - 2):
    for x in range(56, 234 - CW - 2):
        win = L[y:y + CH, x:x + CW]
        wina = A[y:y + CH, x:x + CW]
        if wina.min() < 252:
            continue
        if win.min() < 18 or win.max() > 92:
            continue
        # wrap edges
        dv = np.abs(win[0, :] - win[CH - 2, :]).mean()      # top row vs row above wrap
        dh = np.abs(win[:, 0] - win[:, CW - 2]).mean()
        # interior smoothness
        gv = np.abs(np.diff(win, axis=0)).mean()
        gh = np.abs(np.diff(win, axis=1)).mean()
        interior = win[1:CH - 1, 1:CW - 1].var()
        score = dv * 3 + dh * 3 + (gv + gh) * 2 + interior * 0.15
        rows.append((score, x, y, dv, dh, gv, gh, interior))
rows.sort()
print("top 12 windows: score x y  dv dh gv gh var")
for r in rows[:12]:
    print("  %.1f  x=%3d y=%3d  dv=%.2f dh=%.2f gv=%.2f gh=%.2f var=%.1f" % r)

best = rows[0]
_, bx, by = best[0], best[1], best[2]
print("\nchosen native", bx, by, "binding", int(round(bx * 1322 / 520)), int(round(by * 1190 / 468)))

ALIGNED = r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source\temple_walls_and_floor.png"
ali = Image.open(ALIGNED).convert("RGBA")
bxx, byy = int(round(bx * 1322 / 520)), int(round(by * 1190 / 468))
tile = ali.crop((bxx, byy, bxx + 134, byy + 67))
tile.resize((134 * 4, 67 * 4), Image.NEAREST).convert("RGB").save(os.path.join(OUT, "floor_patch_best_4x.png"))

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
out.convert("RGB").save(os.path.join(OUT, "floor_tiled_best.png"))
print("saved floor_patch_best_4x.png and floor_tiled_best.png")
