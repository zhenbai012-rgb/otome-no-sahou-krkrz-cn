"""Compare floor-brick candidates and render the tiled 676x364 floor for each."""
import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
ALIGNED = r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source\temple_walls_and_floor.png"
V1 = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1\temple_walls_and_floor.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
SX, SY = 1322 / 520, 1190 / 468

orig = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
o_a = orig[..., 3]
o_L = 0.299 * orig[..., 0] + 0.587 * orig[..., 1] + 0.114 * orig[..., 2]

# seam rows measured in the clean strip
seams = [87, 102, 119, 135, 150]
CW, CH = 53, 26   # native window == 134x67 binding

cands = {}
# 1. flat window (previous variance search)
cands["flat86_60"] = (86, 60)
# 2. windows starting on a seam row, flat x
for y0 in seams:
    xs = []
    for x0 in range(60, 234 - CW):
        win = o_L[y0:y0 + CH, x0:x0 + CW]
        if o_a[y0:y0 + CH, x0:x0 + CW].min() < 252:
            continue
        if win.min() < 20 or win.max() > 95:
            continue
        xs.append((win.var(), x0, y0))
    if xs:
        xs.sort()
        cands["seam_y%d_x%d" % (y0, xs[0][1])] = (xs[0][1], y0)
# 3. the v1 egypt brick reference
cands["v1_egypt_214_892"] = None

print("candidates:", {k: v for k, v in cands.items()})

v1 = Image.open(V1).convert("RGBA")
ali = Image.open(ALIGNED).convert("RGBA")

tiles = {}
tiles["v1_egypt_214_892"] = v1.crop((214, 892, 348, 959))
for name, xy in cands.items():
    if xy is None:
        continue
    x0, y0 = xy
    bx, by = int(round(x0 * SX)), int(round(y0 * SY))
    tiles[name] = ali.crop((bx, by, bx + 134, by + 67))
    print("%-18s native(%d,%d) binding(%d,%d)" % (name, x0, y0, bx, by))

# tile them exactly like the anm2 does: 26 columns x 28 rows, odd rows offset -13
def tile_floor(tilepx):
    out = Image.new("RGBA", (676, 364), (0, 0, 0, 0))
    small = tilepx.resize((26, 13), Image.BILINEAR)
    for row in range(28):
        off = -13 if row % 2 else 0
        for col in range(27 if row % 2 else 26):
            x = off + col * 26
            left, right = max(0, x), min(676, x + 26)
            if right <= left:
                continue
            frac_l = (left - x) / 26.0
            frac_r = (right - x) / 26.0
            sub = small.crop((int(round(frac_l * 26)), 0, int(round(frac_r * 26)), 13))
            out.alpha_composite(sub, (left, row * 13))
    return out

sheet = Image.new("RGBA", (max(4, len(tiles)) * 720, 800), (20, 20, 24, 255))
for i, (name, t) in enumerate(tiles.items()):
    big = t.resize((134 * 4, 67 * 4), Image.NEAREST)
    sheet.alpha_composite(big, (i * 720, 10))
    floor = tile_floor(t)
    sheet.alpha_composite(floor, (i * 720, 300))
sheet.convert("RGB").save(os.path.join(OUT, "floor_candidates.png"))
print("saved floor_candidates.png", sheet.size)
