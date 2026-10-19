import os
import numpy as np
from PIL import Image

ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx"
NEW = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"

pairs = [
    ("backdrop", "13_the burning basement.png", "temple_walls_and_floor_520x468.png"),
    ("backdrop", "13_the burning basement_nfloor.png", "temple_narrow_floor_338x338.png"),
    ("backdrop", "13_lthe burning basementfloor.png", "temple_l_floor_1024x364.png"),
    ("grid", "door_01_burningbasement.png", "temple_door_192x240.png"),
    ("grid", "rocks_burningbasement.png", "temple_rocks_256x256.png"),
]

def stats(im):
    a = np.array(im.convert("RGBA"))
    alpha = a[..., 3]
    op = alpha == 255
    semi = (alpha > 0) & (alpha < 255)
    lum = (0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2])
    return dict(
        size=im.size,
        n=a.shape[0] * a.shape[1],
        opaque=int(op.sum()),
        semi=int(semi.sum()),
        clear=int((alpha == 0).sum()),
        lum_op=float(lum[op].mean()) if op.any() else 0.0,
        colors=int(len({tuple(c) for c in a[op][:, :3]})) if op.any() else 0,
        alpha_unique=sorted({int(v) for v in np.unique(alpha)})[:12],
    )

def bbox_alpha(a):
    ys, xs = np.nonzero(a)
    if len(xs) == 0:
        return None
    return (int(xs.min()), int(ys.min()), int(xs.max()), int(ys.max()))

for folder, oname, nname in pairs:
    po = os.path.join(ORIG, folder, oname)
    pn = os.path.join(NEW, nname)
    io, inn = Image.open(po), Image.open(pn)
    so, sn = stats(io), stats(inn)
    ao = np.array(io.convert("RGBA"))[..., 3]
    an = np.array(inn.convert("RGBA"))[..., 3]
    print("=" * 100)
    print(oname, "->", nname)
    print("  orig:", so)
    print("  new :", sn)
    print("  bbox orig:", bbox_alpha(ao), " bbox new:", bbox_alpha(an))
    if ao.shape == an.shape:
        mo, mn = ao > 0, an > 0
        inter = np.logical_and(mo, mn).sum()
        union = np.logical_or(mo, mn).sum()
        print("  alpha-mask IoU: %.4f  only-orig=%d only-new=%d" % (inter / union, (mo & ~mn).sum(), (mn & ~mo).sum()))
        print("  alpha identical:", bool((ao == an).all()))
