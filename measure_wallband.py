"""Measure the brick grid of the original top wall band and build floor-brick candidates."""
import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
ALIGNED = r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source\temple_walls_and_floor.png"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"

im = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
A = im[..., 3]
L = 0.299 * im[..., 0] + 0.587 * im[..., 1] + 0.114 * im[..., 2]

# the top wall face of tile (0,0): x 52..234, y 14..56
band = L[14:58, 52:234]
ab = A[14:58, 52:234]
print("wall band rows (y abs, mean L, alpha min):")
for i in range(band.shape[0]):
    print("   y=%2d  L=%6.1f  a=%3d  %s" % (14 + i, band[i].mean(), ab[i].min(), "#" * int((80 - min(79, band[i].mean())) / 1.5)))
print()
print("wall band cols (x abs, mean L):")
cols = band.mean(axis=0)
for i in range(0, cols.shape[0], 4):
    print("   x=%3d  L=%6.1f  %s" % (52 + i, cols[i:i + 4].mean(), "#" * int((80 - min(79, cols[i:i + 4].mean())) / 1.5)))
