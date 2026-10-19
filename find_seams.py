"""Locate brick seams in the original Burning Basement floor area.

The floor tile (26x13 frame px) should show one complete brick with seams on all
four sides, so search a 53x26 native window whose left/right/top/bottom edges sit
on the darkest seam lines.
"""
import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
im = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
rgb, a = im[..., :3], im[..., 3]
L = 0.299 * rgb[..., 0] + 0.587 * rgb[..., 1] + 0.114 * rgb[..., 2]

print("size", im.shape)
# sample a plain floor strip to characterise the brick grid
y0, y1, x0, x1 = 60, 300, 60, 460
region = L[y0:y1, x0:x1]
mask = a[y0:y1, x0:x1] > 250

# horizontal profile: mean luminance per row (seams = local dark minima)
row = region.mean(axis=1)
print("\nrow luminance (y, mean L) 60..300:")
for y in range(0, y1 - y0, 4):
    v = row[y:y + 4].mean()
    bar = "#" * int((255 - v) / 4)
    print("  y=%3d (abs %3d) L=%6.1f %s" % (y, y + y0, v, bar))

col = region.mean(axis=0)
print("\ncolumn luminance (x, mean L) 60..460:")
for x in range(0, x1 - x0, 8):
    v = col[x:x + 8].mean()
    bar = "#" * int((255 - v) / 4)
    print("  x=%3d (abs %3d) L=%6.1f %s" % (x, x + x0, v, bar))
