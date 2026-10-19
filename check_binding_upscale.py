import os
import numpy as np
from PIL import Image

NAT = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2\egypt_temple_environment_v2\native"
BIND = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

pairs = [
    ("temple_walls_and_floor_520x468.png", "temple_walls_and_floor.png"),
    ("temple_narrow_floor_338x338.png", None),
    ("temple_l_floor_1024x364.png", None),
    ("temple_door_192x240.png", "temple_door_atlas.png"),
    ("temple_rocks_256x256.png", "temple_rocks_atlas.png"),
]

for nat_name, bind_name in pairs:
    n = Image.open(os.path.join(NAT, nat_name)).convert("RGBA")
    if bind_name is None:
        print(nat_name, "-> no binding source (native only)")
        continue
    b = Image.open(os.path.join(BIND, bind_name)).convert("RGBA")
    sx = b.width / n.width
    sy = b.height / n.height
    up = n.resize(b.size, Image.NEAREST)
    a = np.array(up).astype(int)
    bb = np.array(b).astype(int)
    diff = np.abs(a - bb)
    # ignore fully transparent RGB
    mask = (a[..., 3] > 0) | (bb[..., 3] > 0)
    print("=" * 90)
    print(nat_name, n.size, "->", bind_name, b.size, "scale %.4f x %.4f" % (sx, sy))
    print("  max diff:", diff[mask].max() if mask.any() else 0,
          " mean diff:", diff[mask].mean() if mask.any() else 0,
          " pixels differing >8:", int((diff[mask] > 8).any(axis=-1).sum()) if mask.any() else 0)
    # try a few offsets/scales to see if binding is a padded upscale
    for pad in [(0, 0), (2, 2), (4, 4)]:
        pass
