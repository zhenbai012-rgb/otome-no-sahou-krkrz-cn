import os
import numpy as np
from PIL import Image, ImageDraw

ORIG_DIR = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned"
os.makedirs(OUT, exist_ok=True)

# Sand ramp keyed by luminance (dark -> light)
SAND = [
    (0,   (16, 11, 7)),
    (32,  (40, 27, 17)),
    (64,  (76, 53, 33)),
    (96,  (112, 81, 52)),
    (128, (148, 113, 76)),
    (160, (182, 146, 104)),
    (192, (210, 178, 138)),
    (224, (231, 206, 170)),
    (255, (247, 235, 211)),
]
TEAL = [
    (0,   (3, 18, 22)),
    (32,  (6, 40, 47)),
    (64,  (10, 62, 72)),
    (96,  (15, 88, 100)),
    (128, (26, 120, 132)),
    (160, (54, 158, 166)),
    (192, (94, 196, 200)),
    (224, (148, 224, 224)),
    (255, (208, 246, 244)),
]

def ramp_lut(table):
    lut = np.zeros((256, 3), dtype=np.float32)
    xs = [p[0] for p in table]
    for c in range(3):
        ys = [p[1][c] for p in table]
        lut[:, c] = np.interp(np.arange(256), xs, ys)
    return lut

SAND_LUT = ramp_lut(SAND)
TEAL_LUT = ramp_lut(TEAL)

def recolor(path):
    im = Image.open(path).convert("RGBA")
    a = np.array(im).astype(np.float32)
    rgb = a[..., :3]
    alpha = a[..., 3]
    L = 0.299 * rgb[..., 0] + 0.587 * rgb[..., 1] + 0.114 * rgb[..., 2]
    Li = np.clip(L, 0, 255).astype(np.uint8)
    # water: cyan-dominant
    water = (rgb[..., 2] > rgb[..., 0] + 35) & (rgb[..., 1] > rgb[..., 0] + 25)
    out = np.empty_like(rgb)
    sand = SAND_LUT[Li]
    teal = TEAL_LUT[Li]
    out[:] = sand
    out[water] = teal[water]
    res = np.zeros_like(a)
    res[..., :3] = np.clip(out, 0, 255)
    res[..., 3] = alpha
    # keep fully transparent pixels clean
    res[alpha == 0] = 0
    return Image.fromarray(res.astype(np.uint8), "RGBA")

files = [
    ("backdrop", "13_the burning basement.png", "backdrop_520x468.png"),
    ("backdrop", "13_the burning basement_nfloor.png", "nfloor_338x338.png"),
    ("backdrop", "13_lthe burning basementfloor.png", "lfloor_1024x364.png"),
    ("grid", "door_01_burningbasement.png", "door_192x240.png"),
    ("grid", "rocks_burningbasement.png", "rocks_256x256.png"),
]
for folder, name, outname in files:
    src = os.path.join(ORIG_DIR, folder, name)
    im = recolor(src)
    im.save(os.path.join(OUT, outname))
    print("wrote", outname, im.size)

# --- previews -------------------------------------------------------------
def checker(w, h, cell=16):
    bg = Image.new("RGBA", (w, h))
    d = ImageDraw.Draw(bg)
    for y in range(0, h, cell):
        for x in range(0, w, cell):
            c = (46, 46, 46, 255) if ((x // cell + y // cell) % 2 == 0) else (66, 66, 66, 255)
            d.rectangle([x, y, x + cell - 1, y + cell - 1], fill=c)
    return bg

def sheet(orig_path, new_path, scale, out_path, label_h=28):
    o = Image.open(orig_path).convert("RGBA")
    n = Image.open(new_path).convert("RGBA")
    w, h = o.size
    pad = 16
    canvas = Image.new("RGBA", (w * scale * 2 + pad * 3, h * scale + pad * 2 + label_h), (24, 24, 24, 255))
    d = ImageDraw.Draw(canvas)
    d.text((pad, 6), "ORIGINAL", fill=(220, 220, 220, 255))
    d.text((pad * 2 + w * scale, 6), "ALIGNED PYRAMID", fill=(220, 220, 220, 255))
    for i, im in enumerate((o, n)):
        bg = checker(w * scale, h * scale)
        big = im.resize((w * scale, h * scale), Image.NEAREST)
        bg.alpha_composite(big)
        canvas.alpha_composite(bg, (pad + i * (w * scale + pad), label_h + pad))
    canvas.save(out_path)
    print("preview", out_path, canvas.size)

sheet(os.path.join(ORIG_DIR, "backdrop", "13_the burning basement.png"),
      os.path.join(OUT, "backdrop_520x468.png"), 2,
      os.path.join(OUT, "compare_backdrop.png"))
sheet(os.path.join(ORIG_DIR, "grid", "door_01_burningbasement.png"),
      os.path.join(OUT, "door_192x240.png"), 3,
      os.path.join(OUT, "compare_door.png"))
sheet(os.path.join(ORIG_DIR, "grid", "rocks_burningbasement.png"),
      os.path.join(OUT, "rocks_256x256.png"), 3,
      os.path.join(OUT, "compare_rocks.png"))
