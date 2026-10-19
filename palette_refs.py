import os
import numpy as np
from PIL import Image

REF = r"C:\Users\27828\Desktop\woork\ref_backdrops"
for name in ["01_basement.png", "02_cellar.png", "03_caves.png", "13_the burning basement.png"]:
    im = Image.open(os.path.join(REF, name)).convert("RGBA")
    a = np.array(im)
    al = a[..., 3]
    op = al == 255
    print("=" * 80)
    print(name, im.size, "opaque", int(op.sum()), "semi", int(((al > 0) & (al < 255)).sum()), "clear", int((al == 0).sum()))
    cols, counts = np.unique(a[op][:, :3].reshape(-1, 3), axis=0, return_counts=True)
    order = np.argsort(-counts)[:14]
    for i in order:
        print("   RGB %-18s x %d" % (tuple(int(v) for v in cols[i]), counts[i]))
    # sample cyan presence
    cy = op & (a[..., 2] > 120) & (a[..., 1] > 100) & (a[..., 0] < 120)
    print("   cyan-ish px:", int(cy.sum()))
    if cy.any():
        ys, xs = np.nonzero(cy)
        print("   cyan bbox:", xs.min(), ys.min(), xs.max(), ys.max())
