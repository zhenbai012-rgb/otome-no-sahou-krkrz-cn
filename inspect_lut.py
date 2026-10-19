import os
import numpy as np
from PIL import Image

PYR = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\native"

def lum(rgb):
    return 0.299*rgb[...,0] + 0.587*rgb[...,1] + 0.114*rgb[...,2]

p = np.array(Image.open(os.path.join(PYR, "temple_walls_and_floor_520x468.png")).convert("RGBA")).astype(float)
rgb, a = p[..., :3], p[..., 3]
water = (rgb[...,2] > rgb[...,0] + 25) & (rgb[...,1] > rgb[...,0] + 20)
mask = (a > 0) & ~water
L = lum(rgb)
bins = 64
q = np.clip((L/255*(bins-1)).round().astype(int), 0, bins-1)
print("pyramid palette buckets:")
for b in range(0, bins, 4):
    sel = mask & (q == b)
    if sel.sum():
        med = np.median(rgb[sel], axis=0)
        print("  L~%3d  n=%6d  median RGB=%s" % (int(b/ (bins-1) * 255), sel.sum(), tuple(int(v) for v in med)))

print("\noutput sample colors:")
o = np.array(Image.open(os.path.join(OUT, "temple_walls_and_floor.png")).convert("RGBA")).astype(int)
for (x,y) in [(20,20),(100,100),(100,300),(20,330),(100,340),(100,400),(300,400),(500,300),(300,250)]:
    print("  (%3d,%3d) %s" % (x, y, tuple(int(v) for v in o[y,x])))
