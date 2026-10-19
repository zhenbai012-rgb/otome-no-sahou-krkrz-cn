import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
im = np.array(Image.open(ORIG).convert("RGBA")).astype(np.float32)
L = 0.299 * im[..., 0] + 0.587 * im[..., 1] + 0.114 * im[..., 2]
a = im[..., 3]

# clean floor strip away from stains and walls: quadrants' inner floor
for (x0, x1, y0, y1, tag) in [(60, 200, 60, 220, "q00"), (320, 460, 60, 220, "q01"),
                              (60, 200, 290, 300, "q10"), (320, 460, 290, 300, "q11")]:
    if y1 - y0 < 40:
        continue
    strip = L[y0:y1, x0:x1]
    prof = strip.mean(axis=1)
    prof = prof - prof.mean()
    ac = np.correlate(prof, prof, "full")[len(prof) - 1:]
    ac /= ac[0]
    peaks = [(i, ac[i]) for i in range(4, 60) if ac[i] > ac[i - 1] and ac[i] >= ac[i + 1]]
    peaks.sort(key=lambda p: -p[1])
    print(tag, "autocorr peaks:", [("%d:%.2f" % p) for p in peaks[:6]])

# find dark seam rows in a clean column band
print()
col = L[56:234, 60:150].mean(axis=1)
for i in range(len(col)):
    y = i + 56
    if col[i] < np.roll(col, 1)[i] and col[i] <= np.roll(col, -1)[i]:
        pass
mins = [i + 56 for i in range(2, len(col) - 2)
        if col[i] == min(col[i - 2:i + 3]) and col[i] < col.mean() - 1.5]
print("seam rows in y 56..234 (x 60..150):", mins)
if len(mins) > 1:
    d = np.diff(mins)
    print("spacings:", list(d), "median", np.median(d))

colx = L[70:220, 60:250].mean(axis=0)
minsx = [i + 60 for i in range(2, len(colx) - 2)
         if colx[i] == min(colx[i - 2:i + 3]) and colx[i] < colx.mean() - 1.5]
print("seam cols in x 60..250 (y 70..220):", minsx)
