import os, hashlib
import numpy as np
from PIL import Image

V2 = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2"
RT = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"
ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"

def sha(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()[:16]

pairs = [
    ("binding_source/temple_walls_and_floor.png", "temple_walls_and_floor.png"),
    ("binding_source/temple_door_atlas.png", "temple_door_atlas.png"),
    ("binding_source/temple_rocks_atlas.png", "temple_rocks_atlas.png"),
]
print("--- v2 binding_source vs current runtime (v1)")
for v2rel, rt in pairs:
    p2 = os.path.join(V2, v2rel.replace("/", os.sep))
    pr = os.path.join(RT, rt)
    print("%-45s v2=%s runtime=%s identical=%s" % (v2rel, sha(p2), sha(pr), sha(p2) == sha(pr)))

print("\n--- structural correlation: original L vs v2 native L")
NAT = os.path.join(V2, "native")
cases = [
    (os.path.join(ORIG, "backdrop", "13_the burning basement.png"), os.path.join(NAT, "temple_walls_and_floor_520x468.png")),
    (os.path.join(ORIG, "backdrop", "13_the burning basement_nfloor.png"), os.path.join(NAT, "temple_narrow_floor_338x338.png")),
    (os.path.join(ORIG, "backdrop", "13_lthe burning basementfloor.png"), os.path.join(NAT, "temple_l_floor_1024x364.png")),
    (os.path.join(ORIG, "grid", "door_01_burningbasement.png"), os.path.join(NAT, "temple_door_192x240.png")),
    (os.path.join(ORIG, "grid", "rocks_burningbasement.png"), os.path.join(NAT, "temple_rocks_256x256.png")),
]
def L(a):
    return 0.299*a[...,0] + 0.587*a[...,1] + 0.114*a[...,2]

for po, pn in cases:
    o = np.array(Image.open(po).convert("RGBA")).astype(float)
    n = np.array(Image.open(pn).convert("RGBA")).astype(float)
    mask = (o[...,3] > 0) & (n[...,3] > 0)
    lo, ln = L(o)[mask], L(n)[mask]
    r = np.corrcoef(lo, ln)[0,1]
    print("%-38s corr=%.3f  orig L mean=%5.1f sd=%5.1f | new L mean=%5.1f sd=%5.1f" % (
        os.path.basename(po), r, lo.mean(), lo.std(), ln.mean(), ln.std()))

print("\n--- seam detection (rows with strong horizontal edges) in floor region")
def seams(a, x0, x1, y0, y1, axis, thresh=14):
    Lm = L(a)
    hits = []
    if axis == "row":
        for y in range(y0+1, y1):
            d = np.abs(Lm[y, x0:x1] - Lm[y-1, x0:x1])
            if (d > thresh).mean() > 0.5:
                hits.append(y)
    else:
        for x in range(x0+1, x1):
            d = np.abs(Lm[y0:y1, x] - Lm[y0:y1, x-1])
            if (d > thresh).mean() > 0.5:
                hits.append(x)
    return hits

o = np.array(Image.open(cases[0][0]).convert("RGBA")).astype(float)
n = np.array(Image.open(cases[0][1]).convert("RGBA")).astype(float)
print("orig floor rows:", seams(o, 20, 240, 60, 230, "row"))
print("new  floor rows:", seams(n, 20, 240, 60, 230, "row"))
print("orig floor cols:", seams(o, 20, 240, 60, 230, "col"))
print("new  floor cols:", seams(n, 20, 240, 60, 230, "col"))
