"""Build floor-tile candidates and render each as the anm2 tiles them.

A: plain wrap-optimised window  (native 69,59  -> binding 175,150)
B: plank window 64x32 native resampled to 134x67 at binding 175,150
   (64x32 native = 4 x 2 plank periods, so the tile stays periodic)
"""
import os
import numpy as np
from PIL import Image

NAT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\native\temple_walls_and_floor.png"
BIND = r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source\temple_walls_and_floor.png"
ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
os.makedirs(OUT, exist_ok=True)

nat = Image.open(NAT).convert("RGBA")
bind = Image.open(BIND).convert("RGBA")

# ---------------- A ----------------
A = bind.crop((175, 150, 175 + 134, 150 + 67))

# ---------------- B ----------------
orig = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
L = 0.299 * orig[..., 0] + 0.587 * orig[..., 1] + 0.114 * orig[..., 2]
A_ = orig[..., 3]
x0, y0, w0, h0 = None, 87, 64, 32
best = None
for x in range(58, 234 - w0 - 1):
    win = L[y0:y0 + h0, x:x + w0]
    wa = A_[y0:y0 + h0, x:x + w0]
    if wa.min() < 252 or win.min() < 18 or win.max() > 92:
        continue
    # prefer quiet interior and no strong vertical joint
    gx = np.abs(np.diff(win, axis=1)).mean()
    gy = np.abs(np.diff(win, axis=0)).mean()
    var = win[2:-2, 2:-2].var()
    score = gx * 3 + gy * 1.0 + var * 0.2
    if best is None or score < best[0]:
        best = (score, x, gx, gy, var)
print("plank window:", best)
x0 = best[1]
src = nat.crop((x0, y0, x0 + w0, y0 + h0))
B = src.resize((134, 67), Image.LANCZOS)

for name, patch in (("A_plain", A), ("B_plank", B)):
    patch.resize((134 * 4, 67 * 4), Image.NEAREST).convert("RGB").save(os.path.join(OUT, "floor_%s_patch_4x.png" % name))
    small = patch.resize((26, 13), Image.BILINEAR)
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
    out.convert("RGB").resize((676, 364), Image.NEAREST).save(os.path.join(OUT, "floor_%s_tiled.png" % name))
    print("saved", name)

# side by side tiled comparison
a = Image.open(os.path.join(OUT, "floor_A_plain_tiled.png"))
b = Image.open(os.path.join(OUT, "floor_B_plank_tiled.png"))
c = Image.new("RGB", (676, 364 * 2 + 20), (20, 20, 24))
c.paste(a, (0, 0)); c.paste(b, (0, 364 + 20))
c.save(os.path.join(OUT, "floor_A_vs_B.png"))
print("saved floor_A_vs_B.png  (top: A plain, bottom: B plank)")
