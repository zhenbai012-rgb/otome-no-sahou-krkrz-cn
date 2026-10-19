"""v4: structure-locked pyramid recolour + clean floor-tile region search.

The original Burning Basement PNG is the geometric truth: alpha, wall/floor
regions, seams, door cells, rock silhouettes.  The pyramid art supplies only the
palette (sandstone / turquoise / gold / lapis).  Output luminance is forced to
the original per-pixel luminance, so contrast hierarchy is identical.
"""

import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned"
NAT = os.path.join(OUT, "native")
BIND = os.path.join(OUT, "binding_source")
os.makedirs(NAT, exist_ok=True)
os.makedirs(BIND, exist_ok=True)

SAND = [
    (0,   (22, 14, 9)),
    (24,  (46, 30, 18)),
    (48,  (78, 52, 30)),
    (72,  (112, 76, 44)),
    (96,  (146, 102, 62)),
    (120, (176, 128, 82)),
    (150, (204, 158, 108)),
    (185, (226, 190, 146)),
    (225, (242, 218, 184)),
    (255, (252, 240, 216)),
]
TEAL = [
    (0,   (6, 28, 32)),
    (24,  (8, 48, 54)),
    (48,  (12, 72, 80)),
    (72,  (18, 100, 108)),
    (96,  (26, 128, 134)),
    (120, (44, 156, 158)),
    (150, (82, 188, 186)),
    (185, (132, 216, 212)),
    (225, (186, 238, 232)),
    (255, (222, 248, 244)),
]
GOLD = [
    (0,   (40, 26, 6)),
    (32,  (86, 58, 12)),
    (64,  (134, 94, 20)),
    (96,  (180, 132, 34)),
    (128, (214, 168, 58)),
    (160, (236, 198, 96)),
    (200, (250, 224, 146)),
    (255, (255, 244, 200)),
]
LAPIS = [
    (0,   (10, 14, 44)),
    (32,  (20, 34, 92)),
    (64,  (32, 58, 138)),
    (96,  (48, 84, 176)),
    (128, (72, 112, 204)),
    (160, (104, 144, 224)),
    (200, (152, 186, 240)),
    (255, (206, 224, 250)),
]
BONE = [
    (0,   (24, 20, 16)),
    (48,  (92, 84, 72)),
    (96,  (150, 142, 128)),
    (150, (204, 198, 184)),
    (200, (236, 232, 220)),
    (255, (252, 250, 242)),
]


def ramp(table):
    lut = np.zeros((256, 3), dtype=np.float32)
    xs = np.array([p[0] for p in table], dtype=np.float32)
    for c in range(3):
        ys = np.array([p[1][c] for p in table], dtype=np.float32)
        lut[:, c] = np.interp(np.arange(256, dtype=np.float32), xs, ys)
    return lut


LUT = {
    "sand": ramp(SAND),
    "teal": ramp(TEAL),
    "gold": ramp(GOLD),
    "lapis": ramp(LAPIS),
    "bone": ramp(BONE),
}


def lum(rgb):
    return 0.299 * rgb[..., 0] + 0.587 * rgb[..., 1] + 0.114 * rgb[..., 2]


def load(path):
    a = np.array(Image.open(path).convert("RGBA")).astype(np.float32)
    return a[..., :3], a[..., 3]


def save(rgb, alpha, path):
    out = np.zeros(rgb.shape[:2] + (4,), dtype=np.uint8)
    out[..., :3] = np.clip(rgb, 0, 255).round().astype(np.uint8)
    out[..., 3] = alpha.astype(np.uint8)
    out[alpha == 0] = 0
    Image.fromarray(out, "RGBA").save(path)


def classify(rgb, alpha):
    op = alpha > 0
    r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
    mx = rgb.max(axis=-1)
    mn = rgb.min(axis=-1)
    sat = np.where(mx > 0, (mx - mn) / np.maximum(mx, 1), 0)
    water = op & (b > r + 30) & (g > r + 20)
    gold = op & ~water & (r > 130) & (g > 85) & (b < g - 25) & (r > b + 55) & (sat > 0.35)
    lapis = op & ~water & ~gold & (b > r + 30) & (b > g + 10)
    bone = op & ~water & ~gold & ~lapis & (mn > 165) & (sat < 0.22)
    stone = op & ~water & ~gold & ~lapis & ~bone
    return stone, water, gold, lapis, bone


def recolour(orig_path, out_path):
    rgb, alpha = load(orig_path)
    L = lum(rgb)
    Li = np.clip(L, 0, 255).astype(np.uint8)
    stone, water, gold, lapis, bone = classify(rgb, alpha)

    out = LUT["sand"][Li]
    out[water] = LUT["teal"][Li[water]]
    out[gold] = LUT["gold"][Li[gold]]
    out[lapis] = LUT["lapis"][Li[lapis]]
    out[bone] = LUT["bone"][Li[bone]]

    # keep a little of the original's local chroma variation to avoid flat banding
    base = np.stack([L, L, L], axis=-1)
    out = np.clip(out + (rgb - base) * 0.18, 0, 255)

    save(out, alpha, out_path)
    return out, alpha


CASES = [
    ("backdrop", "13_the burning basement.png", "temple_walls_and_floor.png"),
    ("backdrop", "13_the burning basement_nfloor.png", "temple_narrow_floor.png"),
    ("backdrop", "13_lthe burning basementfloor.png", "temple_l_floor.png"),
    ("grid", "door_01_burningbasement.png", "temple_door_atlas.png"),
    ("grid", "rocks_burningbasement.png", "temple_rocks_atlas.png"),
]

print("== native 1x ==")
for sub, oname, outname in CASES:
    recolour(os.path.join(ORIG, sub, oname), os.path.join(NAT, outname))
    im = Image.open(os.path.join(NAT, outname))
    print("  %-30s %s" % (outname, im.size))

# ---------------------------------------------------------------- floor tile
# The mod tiles the floor from a 53x26 native patch.  Find the calmest window in
# the original floor area (fewest edges / lowest variance) so the tiled result
# has no repeated crack or bright speck.
w_rgb, w_a = load(os.path.join(NAT, "temple_walls_and_floor.png"))
Lw = lum(w_rgb)
PW, PH = 53, 26
# search inside the interior of tile (0,0), away from wall bevels
best = None
for y in range(60, 234 - PH, 2):
    for x in range(60, 234 - PW, 2):
        win = Lw[y:y + PH, x:x + PW]
        a = w_a[y:y + PH, x:x + PW]
        if (a < 255).any():
            continue
        var = win.var()
        gx = np.abs(np.diff(win, axis=1)).mean()
        gy = np.abs(np.diff(win, axis=0)).mean()
        score = var + (gx + gy) * 4.0
        if best is None or score < best[0]:
            best = (score, x, y, var, gx, gy)
print("floor patch: score=%.1f at native (%d,%d) var=%.1f gx=%.2f gy=%.2f" % best)
_, fx, fy, *_ = best
SX, SY = 1322 / 520, 1190 / 468
bx, by = int(round(fx * SX)), int(round(fy * SY))
print("floor patch binding coords: (%d,%d)  [old crop was (214,892)]" % (bx, by))

# ---------------------------------------------------------------- binding
SIZES = {
    "temple_walls_and_floor.png": (1322, 1190),
    "temple_door_atlas.png": (1122, 1402),
    "temple_rocks_atlas.png": (1254, 1254),
}
print("== binding_source (nearest upscale) ==")
for name, size in SIZES.items():
    src = Image.open(os.path.join(NAT, name))
    src.resize(size, Image.NEAREST).save(os.path.join(BIND, name))
    print("  %-30s %s" % (name, size))

with open(os.path.join(OUT, "floor_patch.txt"), "w", encoding="utf-8") as f:
    f.write("%d %d %d %d %d %d\n" % (fx, fy, PW, PH, bx, by))
