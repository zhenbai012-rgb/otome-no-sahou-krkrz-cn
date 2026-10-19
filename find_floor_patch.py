import numpy as np
from PIL import Image
import os

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
im = Image.open(ORIG).convert("RGBA")
# the four 260x234 quadrants, with the wall band marked
z = im.crop((0, 0, 260, 234)).resize((780, 702), Image.NEAREST)
bg = Image.new("RGBA", z.size, (255, 0, 255, 255))
bg.alpha_composite(z)
bg.convert("RGB").save(os.path.join(OUT, "q00_zoom3x.png"))
print("saved q00")

a = np.array(im).astype(np.float32)
L = 0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2]
alpha = a[..., 3]
print("alpha at (84,351):", alpha[351, 84], " L:", L[351, 84])
print("alpha at (86,60):", alpha[60, 86], " L:", L[60, 86])

# candidate windows: fully opaque, seam rows at top & bottom
best = []
PW, PH = 53, 26
for y in range(58, 234 - PH - 1):
    for x in range(58, 234 - PW - 1):
        win = L[y:y + PH, x:x + PW]
        wina = alpha[y:y + PH, x:x + PW]
        if wina.min() < 252:
            continue
        if win.min() < 20:   # avoid holes/cracks
            continue
        if win.max() > 90:   # avoid bright highlights/specks
            continue
        seams = L[y, x:x + PW].mean() + L[y + PH, x:x + PW].mean()
        var = win.var()
        score = var * 1.0 + seams * 0.6
        best.append((score, x, y, var, seams))
best.sort()
print("\ntop 15 windows (score, x, y, var, seamL):")
for b in best[:15]:
    print("   %.1f  x=%3d y=%3d var=%.1f seams=%.1f" % b)
if best:
    _, x, y, *_ = best[0]
    win = im.crop((x, y, x + PW, y + PH)).resize((PW * 6, PH * 6), Image.NEAREST)
    win.convert("RGB").save(os.path.join(OUT, "floor_patch_candidate_6x.png"))
    print("saved candidate at", x, y)
