"""Are the recolored fallbacks alpha-identical to vanilla (pure palette swaps)?"""
import numpy as np
from pathlib import Path
from PIL import Image

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
AUDIT = Path.home() / ".codex/isaac-environment-audit-20261019/resources/gfx"


def L(a):
    return 0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2]


for tag, inst, ref in (("door", "native_door_fallback.png", AUDIT / "grid/door_01_normaldoor.png"),
                       ("rock", "native_rock_fallback.png", AUDIT / "grid/rocks_basement.png")):
    a = np.array(Image.open(RES / inst).convert("RGBA"), dtype=np.float32)
    b = np.array(Image.open(ref).convert("RGBA"), dtype=np.float32)
    alpha_same = (a[..., 3] == b[..., 3]).all()
    ma, mb = a[..., 3] > 0, b[..., 3] > 0
    print("%-5s alpha identical=%-5s opaque %d/%d | shape delta: colour only = %s" % (
        tag, alpha_same, int(ma.sum()), int(mb.sum()),
        bool((ma == mb).all())))
    print("      mean L: mod %.1f  vanilla %.1f  (delta %+.1f)" % (
        L(a)[ma].mean(), L(b)[mb].mean(), L(a)[ma].mean() - L(b)[mb].mean()))
