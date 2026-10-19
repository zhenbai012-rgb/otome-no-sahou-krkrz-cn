import os
import numpy as np
from PIL import Image, ImageDraw

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
NEW = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"
OUT = r"C:\Users\27828\Desktop\woork\diag"
os.makedirs(OUT, exist_ok=True)

o = Image.open(os.path.join(ORIG, "backdrop", "13_the burning basement.png")).convert("RGBA")
n = Image.open(os.path.join(NEW, "temple_walls_and_floor_520x468.png")).convert("RGBA")

def on_checker(im, scale=2, cell=16):
    w, h = im.size
    bg = Image.new("RGBA", (w, h))
    d = ImageDraw.Draw(bg)
    for y in range(0, h, cell):
        for x in range(0, w, cell):
            c = (40, 40, 40, 255) if ((x // cell + y // cell) % 2 == 0) else (60, 60, 60, 255)
            d.rectangle([x, y, x + cell - 1, y + cell - 1], fill=c)
    bg.alpha_composite(im)
    return bg.resize((w * scale, h * scale), Image.NEAREST)

def with_grid(im, scale=2):
    big = on_checker(im, scale)
    d = ImageDraw.Draw(big)
    w, h = im.size
    for x in range(0, w, 40):
        d.line([(x * scale, 0), (x * scale, h * scale)], fill=(255, 0, 255, 90), width=1)
    for y in range(0, h, 40):
        d.line([(0, y * scale), (w * scale, y * scale)], fill=(255, 0, 255, 90), width=1)
    for x in (260,):
        d.line([(x * scale, 0), (x * scale, h * scale)], fill=(0, 255, 0, 200), width=1)
    for y in (234,):
        d.line([(0, y * scale), (w * scale, y * scale)], fill=(0, 255, 0, 200), width=1)
    return big

og = with_grid(o)
ng = with_grid(n)
combo = Image.new("RGBA", (og.width + 20 + ng.width, max(og.height, ng.height)), (20, 20, 20, 255))
combo.alpha_composite(og, (0, 0))
combo.alpha_composite(ng, (og.width + 20, 0))
combo.save(os.path.join(OUT, "backdrop_grid_orig_vs_new.png"))

# structural analysis: for each tile, find rows/cols where the original switches wall->floor
arr = np.array(o)
a = arr[..., 3] > 0
lum = 0.299 * arr[..., 0] + 0.587 * arr[..., 1] + 0.114 * arr[..., 2]

def row_profile(x0, x1, y0, y1):
    print("  rows %d..%d" % (y0, y1))
    for y in range(y0, y1):
        row = a[y, x0:x1]
        frac = row.mean()
        L = lum[y, x0:x1][row].mean() if row.any() else 0
        if y % 4 == 0 or y in (y0, y1 - 1):
            print("    y=%3d opaque=%.2f L=%5.1f" % (y, frac, L))

print("=== ORIGINAL tile (0,0): x0..259 y0..233")
row_profile(0, 260, 0, 60)
print("=== ORIGINAL tile (0,1) bottom-left: y 234..467")
row_profile(0, 260, 234, 300)

# columns
def col_profile(y0, y1, x0, x1):
    for x in range(x0, x1):
        col = a[y0:y1, x]
        if x % 4 == 0 or x in (x0, x1 - 1):
            print("    x=%3d opaque=%.2f" % (x, col.mean()))
print("=== ORIGINAL tile (0,0) cols 0..60")
col_profile(0, 234, 0, 60)
print("=== ORIGINAL tile right edge cols 240..259")
col_profile(0, 234, 240, 260)
print("=== ORIGINAL tile (1,0) top-right cols 260..320")
col_profile(0, 234, 260, 320)
print("=== ORIGINAL bottom-right tile cols 460..519")
col_profile(234, 468, 460, 520)
print("=== ORIGINAL bottom-right tile rows 234..320")
row_profile(260, 520, 234, 320)
