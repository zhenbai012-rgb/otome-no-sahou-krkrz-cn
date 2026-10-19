import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned"
NAT = os.path.join(OUT, "native")

# Warm sandstone ramp (luminance -> RGB), higher chroma than the GPT sheet's medians.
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
# Turquoise water / inlay ramp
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
# Gold trim (door frames, wall frieze)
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
# Lapis inlay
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


def ramp(table):
    lut = np.zeros((256, 3), dtype=np.float32)
    xs = np.array([p[0] for p in table], dtype=np.float32)
    for c in range(3):
        ys = np.array([p[1][c] for p in table], dtype=np.float32)
        lut[:, c] = np.interp(np.arange(256, dtype=np.float32), xs, ys)
    return lut


SAND_LUT, TEAL_LUT, GOLD_LUT, LAPIS_LUT = ramp(SAND), ramp(TEAL), ramp(GOLD), ramp(LAPIS)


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
    """Split pixels into sandstone / turquoise / gold / lapis using the ORIGINAL hues."""
    op = alpha > 0
    r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
    mx = rgb.max(axis=-1)
    mn = rgb.min(axis=-1)
    sat = np.where(mx > 0, (mx - mn) / np.maximum(mx, 1), 0)
    water = op & (b > r + 30) & (g > r + 20)
    gold = op & ~water & (r > 120) & (g > 80) & (b < g - 25) & (r > b + 60)
    lapis = op & ~water & ~gold & (b > r + 30) & (b > g + 10)
    stone = op & ~water & ~gold & ~lapis
    return stone, water, gold, lapis


def recolour(orig_path, out_path, strength=1.0):
    rgb, alpha = load(orig_path)
    L = lum(rgb)
    stone, water, gold, lapis = classify(rgb, alpha)

    out = SAND_LUT[np.clip(L, 0, 255).astype(np.uint8)]
    if water.any():
        out[water] = TEAL_LUT[np.clip(L[water], 0, 255).astype(np.uint8)]
    if gold.any():
        out[gold] = GOLD_LUT[np.clip(L[gold], 0, 255).astype(np.uint8)]
    if lapis.any():
        out[lapis] = LAPIS_LUT[np.clip(L[lapis], 0, 255).astype(np.uint8)]

    # keep a touch of the original's local chroma variation so flat areas do not band
    if strength > 0:
        base = np.stack([L, L, L], axis=-1)
        chroma = (rgb - base) * strength
        out = np.clip(out + chroma * 0.22, 0, 255)

    save(out, alpha, out_path)


CASES = [
    ("backdrop", "13_the burning basement.png", "temple_walls_and_floor.png"),
    ("backdrop", "13_the burning basement_nfloor.png", "temple_narrow_floor.png"),
    ("backdrop", "13_lthe burning basementfloor.png", "temple_l_floor.png"),
    ("grid", "door_01_burningbasement.png", "temple_door_atlas.png"),
    ("grid", "rocks_burningbasement.png", "temple_rocks_atlas.png"),
]
for sub, oname, outname in CASES:
    recolour(os.path.join(ORIG, sub, oname), os.path.join(NAT, outname))
    print("wrote", outname)

# refresh binding_source
BIND = os.path.join(OUT, "binding_source")
os.makedirs(BIND, exist_ok=True)
SIZES = {
    "temple_walls_and_floor.png": (1322, 1190),
    "temple_door_atlas.png": (1122, 1402),
    "temple_rocks_atlas.png": (1254, 1254),
}
for name, size in SIZES.items():
    src = Image.open(os.path.join(NAT, name))
    src.resize(size, Image.NEAREST).save(os.path.join(BIND, name))
    print("binding", name, size)
