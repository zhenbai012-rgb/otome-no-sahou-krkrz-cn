import os
import numpy as np
from PIL import Image, ImageDraw

OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned"
ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
PREV = os.path.join(OUT, "preview")
os.makedirs(PREV, exist_ok=True)

CASES = [
    ("backdrop", "13_the burning basement.png", "temple_walls_and_floor.png", 2),
    ("backdrop", "13_the burning basement_nfloor.png", "temple_narrow_floor.png", 2),
    ("backdrop", "13_lthe burning basementfloor.png", "temple_l_floor.png", 2),
    ("grid", "door_01_burningbasement.png", "temple_door_atlas.png", 3),
    ("grid", "rocks_burningbasement.png", "temple_rocks_atlas.png", 3),
]


def checker(w, h, cell=16):
    bg = Image.new("RGBA", (w, h))
    d = ImageDraw.Draw(bg)
    for y in range(0, h, cell):
        for x in range(0, w, cell):
            c = (44, 44, 44, 255) if ((x // cell + y // cell) % 2 == 0) else (64, 64, 64, 255)
            d.rectangle([x, y, x + cell - 1, y + cell - 1], fill=c)
    return bg


def sheet(orig_path, new_path, scale, out_path):
    o = Image.open(orig_path).convert("RGBA")
    n = Image.open(new_path).convert("RGBA")
    w, h = o.size
    pad = 14
    head = 26
    canvas = Image.new("RGBA", (w * scale * 2 + pad * 3, h * scale + pad * 2 + head), (22, 22, 22, 255))
    d = ImageDraw.Draw(canvas)
    d.text((pad, 7), "ORIGINAL", fill=(225, 225, 225, 255))
    d.text((pad * 2 + w * scale, 7), "PYRAMID (aligned)", fill=(225, 225, 225, 255))
    for i, im in enumerate((o, n)):
        bg = checker(w * scale, h * scale)
        bg.alpha_composite(im.resize((w * scale, h * scale), Image.NEAREST))
        canvas.alpha_composite(bg, (pad + i * (w * scale + pad), head + pad))
    canvas.save(out_path)
    print(out_path, canvas.size)


for sub, oname, nname, sc in CASES:
    sheet(os.path.join(ORIG, sub, oname), os.path.join(OUT, "native", nname), sc,
          os.path.join(PREV, "compare_" + nname))

# 1x game-scale strip: original room at 480x270-ish crop
o = Image.open(os.path.join(ORIG, "backdrop", "13_the burning basement.png")).convert("RGBA")
n = Image.open(os.path.join(OUT, "native", "temple_walls_and_floor.png")).convert("RGBA")
crop = (0, 0, 520, 270)
a = o.crop(crop)
b = n.crop(crop)
canvas = Image.new("RGBA", (520 * 2 + 30, 270 + 40), (20, 20, 20, 255))
d = ImageDraw.Draw(canvas)
d.text((10, 8), "ORIGINAL 1x", fill=(230, 230, 230, 255))
d.text((550, 8), "PYRAMID 1x", fill=(230, 230, 230, 255))
canvas.alpha_composite(a, (10, 34))
canvas.alpha_composite(b, (540, 34))
canvas.save(os.path.join(PREV, "compare_1x_room.png"))
print("compare_1x_room.png", canvas.size)
