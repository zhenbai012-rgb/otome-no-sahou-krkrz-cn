"""Rebuild the Egypt/pyramid environment textures so they sit exactly on the
original Burning Basement pixel grid.

Principle: the original game PNG is the structural truth (alpha, wall/floor
regions, tile seams, door cell bboxes, rock outlines).  The GPT art is used
only as a *palette source*: for each luminance bucket we take the median colour
from the pyramid texture, then rescale that colour so its luminance matches the
original pixel exactly.  Result: same silhouette / same seams / same contrast
hierarchy, pyramid material.
"""

import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
PYR = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned"
NAT = os.path.join(OUT, "native")
BIND = os.path.join(OUT, "binding_source")
PREV = os.path.join(OUT, "preview")
for d in (NAT, BIND, PREV):
    os.makedirs(d, exist_ok=True)

ASSETS = [
    # (original subdir, original name, pyramid source, output name, binding size or None)
    ("backdrop", "13_the burning basement.png", "temple_walls_and_floor_520x468.png",
     "temple_walls_and_floor.png", (1322, 1190)),
    ("backdrop", "13_the burning basement_nfloor.png", "temple_narrow_floor_338x338.png",
     "temple_narrow_floor.png", None),
    ("backdrop", "13_lthe burning basementfloor.png", "temple_l_floor_1024x364.png",
     "temple_l_floor.png", None),
    ("grid", "door_01_burningbasement.png", "temple_door_192x240.png",
     "temple_door_atlas.png", (1122, 1402)),
    ("grid", "rocks_burningbasement.png", "temple_rocks_256x256.png",
     "temple_rocks_atlas.png", (1254, 1254)),
]


def lum(rgb):
    return 0.299 * rgb[..., 0] + 0.587 * rgb[..., 1] + 0.114 * rgb[..., 2]


def water_mask(rgb):
    return (rgb[..., 2] > rgb[..., 0] + 25) & (rgb[..., 1] > rgb[..., 0] + 20)


def build_lut(src_rgb, src_alpha, mask, bins=64):
    """Median colour per luminance bucket, interpolated across empty buckets."""
    L = lum(src_rgb)
    q = np.clip((L / 255.0 * (bins - 1)).round().astype(int), 0, bins - 1)
    lut = np.full((bins, 3), np.nan)
    for b in range(bins):
        sel = mask & (q == b)
        if sel.sum() >= 8:
            lut[b] = np.median(src_rgb[sel], axis=0)
    # fill gaps by nearest populated bucket
    idx = np.arange(bins)
    good = ~np.isnan(lut[:, 0])
    if good.sum() == 0:
        raise RuntimeError("empty palette")
    for c in range(3):
        lut[:, c] = np.interp(idx, idx[good], lut[good, c])
    # smooth a little so the material does not band
    k = np.array([1, 2, 3, 2, 1], dtype=float)
    k /= k.sum()
    for c in range(3):
        lut[:, c] = np.convolve(np.pad(lut[:, c], 2, mode="edge"), k, mode="valid")
    return lut


def apply_lut(target_rgb, target_L, lut, bins=64):
    q = np.clip((target_L / 255.0 * (bins - 1)).round().astype(int), 0, bins - 1)
    col = lut[q].copy()
    # force the output luminance back onto the original value, keeping hue
    cur = lum(col)
    scale = np.where(cur > 1.0, target_L / np.maximum(cur, 1.0), 1.0)
    col *= scale[..., None]
    return np.clip(col, 0, 255)


def load(path):
    im = Image.open(path).convert("RGBA")
    a = np.array(im).astype(np.float32)
    return a[..., :3], a[..., 3]


def save(rgb, alpha, path):
    out = np.zeros((rgb.shape[0], rgb.shape[1], 4), dtype=np.uint8)
    out[..., :3] = np.clip(rgb, 0, 255).round().astype(np.uint8)
    out[..., 3] = alpha.astype(np.uint8)
    out[alpha == 0] = 0
    Image.fromarray(out, "RGBA").save(path)
    return out


def recolour(orig_path, pyr_path, out_path, kind):
    o_rgb, o_a = load(orig_path)
    p_rgb, p_a = load(pyr_path)
    opaque_o = o_a > 0
    opaque_p = p_a > 0

    o_water = water_mask(o_rgb) & opaque_o
    p_water = water_mask(p_rgb) & opaque_p

    lut_stone = build_lut(p_rgb, p_a, opaque_p & ~p_water)
    lut_water = build_lut(p_rgb, p_a, opaque_p & p_water) if p_water.sum() > 64 else lut_stone

    o_L = lum(o_rgb)
    out = apply_lut(o_rgb, o_L, lut_stone)
    if o_water.any():
        out[o_water] = apply_lut(o_rgb, o_L, lut_water)[o_water]

    # ---- material accents that must stay readable -------------------------
    if kind == "door":
        # key icons: original is near-white or saturated gold
        white = opaque_o & (o_rgb.min(axis=-1) > 170) & (o_rgb.max(axis=-1) - o_rgb.min(axis=-1) < 60)
        gold = opaque_o & (o_rgb[..., 0] > 150) & (o_rgb[..., 1] > 95) & (o_rgb[..., 2] < 110) & ~white
        out[white] = np.array([246, 240, 222], dtype=np.float32)
        out[gold] = np.array([252, 196, 62], dtype=np.float32)
        # doorway holes: keep near-black, warm
        dark = opaque_o & (o_L < 14)
        out[dark] = np.array([13, 10, 7], dtype=np.float32)
    if kind == "rocks":
        # special-rock blue markers stay lapis
        blue = opaque_o & (o_rgb[..., 2] > o_rgb[..., 0] + 40)
        out[blue] = np.array([64, 96, 205], dtype=np.float32)

    return save(out, o_a, out_path)


print("== native 1x textures ==")
for sub, oname, pname, outname, bind in ASSETS:
    kind = "backdrop" if sub == "backdrop" else ("door" if "door" in outname else "rocks")
    op = os.path.join(ORIG, sub, oname)
    pp = os.path.join(PYR, pname)
    dest = os.path.join(NAT, outname)
    recolour(op, pp, dest, kind)
    im = Image.open(dest)
    print("  %-30s %s" % (outname, im.size))

print("== binding_source (nearest upscale, same canvas as current anm2 crops) ==")
for sub, oname, pname, outname, bind in ASSETS:
    if not bind:
        continue
    src = Image.open(os.path.join(NAT, outname))
    up = src.resize(bind, Image.NEAREST)
    up.save(os.path.join(BIND, outname))
    print("  %-30s %s  (x%.4f / %.4f)" % (outname, up.size, bind[0] / src.width, bind[1] / src.height))

print("done")
