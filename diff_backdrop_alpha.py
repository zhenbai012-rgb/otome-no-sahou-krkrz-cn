import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
NEW = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"

o = np.array(Image.open(os.path.join(ORIG, "backdrop", "13_the burning basement.png")).convert("RGBA"))
n = np.array(Image.open(os.path.join(NEW, "temple_walls_and_floor_520x468.png")).convert("RGBA"))

ao, an = o[..., 3] > 0, n[..., 3] > 0
extra = an & ~ao
print("extra opaque pixels:", extra.sum())

# row/col profile of the extra region
ys, xs = np.nonzero(extra)
print("bbox of extra:", xs.min(), ys.min(), xs.max(), ys.max())

# connected components (simple flood via scipy-free label)
from collections import deque
seen = np.zeros_like(extra, dtype=bool)
comps = []
H, W = extra.shape
for y in range(H):
    for x in range(W):
        if extra[y, x] and not seen[y, x]:
            q = deque([(y, x)]); seen[y, x] = True
            minx = maxx = x; miny = maxy = y; cnt = 0
            while q:
                cy, cx = q.popleft(); cnt += 1
                minx = min(minx, cx); maxx = max(maxx, cx)
                miny = min(miny, cy); maxy = max(maxy, cy)
                for dy, dx in ((1,0),(-1,0),(0,1),(0,-1)):
                    ny, nx = cy+dy, cx+dx
                    if 0 <= ny < H and 0 <= nx < W and extra[ny, nx] and not seen[ny, nx]:
                        seen[ny, nx] = True; q.append((ny, nx))
            comps.append((cnt, minx, miny, maxx, maxy))
comps.sort(reverse=True)
print("components:", len(comps))
for c in comps[:20]:
    print("  area=%5d bbox=(%d,%d)-(%d,%d)  %dx%d" % (c[0], c[1], c[2], c[3], c[4], c[3]-c[1]+1, c[4]-c[2]+1))

# what color did they paint the extra area
print("new colors in extra area (top 10):")
cols, counts = np.unique(n[extra][:, :3].reshape(-1, 3), axis=0, return_counts=True)
order = np.argsort(-counts)[:10]
for i in order:
    print("   RGB", tuple(int(v) for v in cols[i]), "x", int(counts[i]))
