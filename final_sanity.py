"""Final sanity: binding PNGs are exact nearest upscales of the native PNGs; docs mention the crop."""
import numpy as np
from PIL import Image
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
NAT = MOD / "assets/environment/egypt-temple-v1"

for name, size in (("temple_walls_and_floor.png", (520, 468)),
                   ("temple_door_atlas.png", (192, 240)),
                   ("temple_rocks_atlas.png", (256, 256))):
    n = np.array(Image.open(NAT / name).convert("RGBA"))
    b = np.array(Image.open(RES / name).convert("RGBA"))
    h, w = n.shape[:2]
    bx = np.round(np.arange(w) * b.shape[1] / w).astype(int).clip(0, b.shape[1] - 1)
    by = np.round(np.arange(h) * b.shape[0] / h).astype(int).clip(0, b.shape[0] - 1)
    sample = b[np.ix_(by, bx)]
    same = (sample == n).all()
    diff = int((sample != n).any(axis=2).sum())
    print("%-30s native %-12s binding %-14s nearest-consistent=%s  differing px=%d" % (
        name, "%dx%d" % n.shape[1::-1], "%dx%d" % b.shape[1::-1], same, diff))

print()
for pat in ("docs/**/TEMPLE-V1.md", "docs/**/*TEMPLE*"):
    for p in sorted(MOD.glob(pat)):
        text = p.read_text(encoding="utf-8", errors="replace")
        print(p.relative_to(MOD), len(text), "| mentions 214,892:", "214" in text and "892" in text)
