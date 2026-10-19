import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
NEW = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"

o = np.array(Image.open(os.path.join(ORIG, "backdrop", "13_the burning basement.png")).convert("RGBA"))
n = np.array(Image.open(os.path.join(NEW, "temple_walls_and_floor_520x468.png")).convert("RGBA"))

print("original samples:")
for (x, y) in [(20, 20), (100, 100), (100, 300), (20, 330), (100, 340), (200, 340), (300, 340),
               (100, 400), (300, 400), (400, 400), (500, 300), (500, 450), (470, 320), (467, 320),
               (10, 460), (250, 460), (300, 250), (280, 250), (270, 250)]:
    print("  (%3d,%3d) RGBA=%s" % (x, y, tuple(int(v) for v in o[y, x])))

print("\nnew samples:")
for (x, y) in [(20, 20), (100, 100), (100, 300), (20, 330), (100, 340), (200, 340), (300, 340),
               (100, 400), (300, 400), (400, 400), (500, 300), (500, 450), (470, 320), (467, 320),
               (10, 460), (250, 460), (300, 250), (280, 250), (270, 250)]:
    print("  (%3d,%3d) RGBA=%s" % (x, y, tuple(int(v) for v in n[y, x])))

# ASCII opacity map, 20px cells
print("\nopacity map (orig), each cell 20x20, #=all opaque, .=all clear, +=mixed")
for y in range(0, 468, 20):
    row = ""
    for x in range(0, 520, 20):
        blk = o[y:y+20, x:x+20, 3]
        f = (blk > 0).mean()
        row += "#" if f > 0.99 else ("." if f < 0.01 else "+")
    print("y=%3d %s" % (y, row))
print("\nopacity map (new)")
for y in range(0, 468, 20):
    row = ""
    for x in range(0, 520, 20):
        blk = n[y:y+20, x:x+20, 3]
        f = (blk > 0).mean()
        row += "#" if f > 0.99 else ("." if f < 0.01 else "+")
    print("y=%3d %s" % (y, row))
