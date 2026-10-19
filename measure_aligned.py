import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
NEW = r"C:\Users\27828\Desktop\woork\pyramid_aligned\native"

def L(a):
    return 0.299*a[...,0] + 0.587*a[...,1] + 0.114*a[...,2]

cases = [
    ("backdrop", "13_the burning basement.png", "temple_walls_and_floor.png"),
    ("backdrop", "13_the burning basement_nfloor.png", "temple_narrow_floor.png"),
    ("backdrop", "13_lthe burning basementfloor.png", "temple_l_floor.png"),
    ("grid", "door_01_burningbasement.png", "temple_door_atlas.png"),
    ("grid", "rocks_burningbasement.png", "temple_rocks_atlas.png"),
]
for sub, on, nn in cases:
    o = np.array(Image.open(os.path.join(ORIG, sub, on)).convert("RGBA")).astype(float)
    n = np.array(Image.open(os.path.join(NEW, nn)).convert("RGBA")).astype(float)
    mo, mn = o[...,3] > 0, n[...,3] > 0
    print("%-32s alpha identical=%s  L orig=%5.1f  L new=%5.1f  |  R orig=%5.1f new=%5.1f | G %5.1f %5.1f | B %5.1f %5.1f" % (
        nn, bool((o[...,3] == n[...,3]).all()), L(o)[mo].mean(), L(n)[mn].mean(),
        o[...,0][mo].mean(), n[...,0][mn].mean(),
        o[...,1][mo].mean(), n[...,1][mn].mean(),
        o[...,2][mo].mean(), n[...,2][mn].mean()))

# region breakdown for the backdrop: wall vs floor
o = np.array(Image.open(os.path.join(ORIG, "backdrop", "13_the burning basement.png")).convert("RGBA")).astype(float)
n = np.array(Image.open(os.path.join(NEW, "temple_walls_and_floor.png")).convert("RGBA")).astype(float)
# floor = big interior of tile (0,0): 60..200 x 60..200 roughly
for label, (y0,y1,x0,x1) in {
    "floor tile00": (80, 200, 60, 200),
    "wall top": (20, 45, 20, 240),
    "wall left": (60, 200, 16, 48),
    "south wall band": (234, 300, 20, 240),
}.items():
    mo = o[y0:y1, x0:x1, 3] > 0
    print("%-16s orig L=%5.1f new L=%5.1f" % (label, L(o[y0:y1,x0:x1])[mo].mean(), L(n[y0:y1,x0:x1])[mo].mean()))
