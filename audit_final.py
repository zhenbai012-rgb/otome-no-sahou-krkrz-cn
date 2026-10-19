"""Final audit of the aligned v3 install: geometry, alpha, luminance, hashes, crops, lua."""
import hashlib
import json
import re
from pathlib import Path

import numpy as np
from PIL import Image

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
ASSETS = MOD / "assets/environment/egypt-temple-v1"
ORIG = MOD / "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def L(a):
    return 0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2]


PAIRS = [
    ("walls", ASSETS / "temple_walls_and_floor_native.png", ORIG / "backdrop/13_the burning basement.png"),
    ("nfloor", ASSETS / "temple_narrow_floor.png", ORIG / "backdrop/13_the burning basement_nfloor.png"),
    ("lfloor", ASSETS / "temple_l_floor.png", ORIG / "backdrop/13_lthe burning basementfloor.png"),
    ("door", ASSETS / "temple_door_native.png", ORIG / "grid/door_01_burningbasement.png"),
    ("rocks", ASSETS / "temple_rocks_native.png", ORIG / "grid/rocks_burningbasement.png"),
]

print("== 1. geometry: canvas size + alpha identity (native 1x vs original) ==")
print("   %-8s %-12s %-9s %-16s %-16s %s" % ("part", "size", "alpha==", "opaque mine", "opaque orig", "mean L mine / orig"))
for tag, mine_p, orig_p in PAIRS:
    with Image.open(mine_p) as im:
        mine = np.array(im.convert("RGBA"), dtype=np.float32)
    with Image.open(orig_p) as im:
        ref = np.array(im.convert("RGBA"), dtype=np.float32)
    same = mine.shape == ref.shape and (mine[..., 3] == ref[..., 3]).all()
    mm, mo = mine[..., 3] > 0, ref[..., 3] > 0
    print("   %-8s %-12s %-9s %-16s %-16s %.1f / %.1f" % (
        tag, "%dx%d" % mine.shape[1::-1], same, int(mm.sum()), int(mo.sum()),
        L(mine)[mm].mean(), L(ref)[mo].mean()))

print()
print("== 2. region luminance on the 2x2 room sheet ==")
mine = np.array(Image.open(ASSETS / "temple_walls_and_floor_native.png").convert("RGBA"), dtype=np.float32)
ref = np.array(Image.open(ORIG / "backdrop/13_the burning basement.png").convert("RGBA"), dtype=np.float32)
for tag, (x0, y0, x1, y1) in {"wall band": (14, 14, 468, 52), "floor area": (60, 60, 460, 300),
                              "water band": (40, 312, 460, 364)}.items():
    a, b = mine[y0:y1, x0:x1], ref[y0:y1, x0:x1]
    print("   %-11s mine L=%6.2f (opaque %d)   orig L=%6.2f   delta %+.2f" % (
        tag, L(a)[a[..., 3] > 0].mean(), int((a[..., 3] > 0).sum()), L(b)[b[..., 3] > 0].mean(),
        L(a)[a[..., 3] > 0].mean() - L(b)[b[..., 3] > 0].mean()))

print()
print("== 3. provenance: resources == assets/environment == manifest == generator ==")
man = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
gen = (MOD / "assets/dev_tools/bind_temple_art.py").read_text(encoding="utf-8")
for n in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    r, a = sha(RES / n), sha(ASSETS / n)
    m = man["source_png_sha256"][n]
    g = re.search(r'"%s": "([0-9a-f]{64})"' % n, gen).group(1)
    print("   %-30s all-equal=%s  %s" % (n, r == a == m == g, r[:16]))

print()
print("== 4. binding files are exact nearest upscales of the native 1x art ==")
for name, native in (("temple_walls_and_floor.png", "temple_walls_and_floor_native.png"),
                     ("temple_door_atlas.png", "temple_door_native.png"),
                     ("temple_rocks_atlas.png", "temple_rocks_native.png")):
    with Image.open(ASSETS / native) as im:
        n = im.convert("RGBA")
    with Image.open(RES / name) as im:
        b = im.convert("RGBA")
    redo = n.resize(b.size, Image.NEAREST)
    print("   %-30s %s -> %s  reproduced=%s" % (
        name, n.size, b.size, np.array(redo).tobytes() == np.array(b).tobytes()))

print()
print("== 5. floor crops (all 12 anm2) ==")
crops, stale = set(), False
for i in range(12):
    t = (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8")
    stale |= "892" in t
    crops |= set(re.findall(r'XCrop="(\d+)" YCrop="(\d+)" Width="(\d+)" Height="(\d+)"', t))
im = Image.open(RES / "temple_walls_and_floor.png").convert("RGBA")
for x, y, w, h in sorted(crops):
    box = im.crop((int(x), int(y), int(x) + int(w), int(y) + int(h))).getchannel("A").getextrema()
    print("   crop (%s,%s,%s,%s) alpha %s..%s" % (x, y, w, h, box[0], box[1]))
print("   stale 214/892 coordinates present:", stale)
print("   manifest source_crop:", man["native_floor_layout"]["source_crop"])

print()
print("== 6. runtime binding table (temple_assets.lua) ==")
lua = (MOD / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
print("   crop present:", "{%d,%d,%d,%d}" % tuple(man["native_floor_layout"]["source_crop"]) in lua)
print("   hashes present:", all(man["source_png_sha256"][k] in lua for k in man["source_png_sha256"]))
print("   fallback hashes present:", all(v in lua for v in man["native_grid_sprites"]["fallback_png_sha256"].values()))
print("   lua is byte-identical to the packaged copy:",
      sha(MOD / "src/presentation/temple_assets.lua") ==
      sha(MOD / "dist/egypt_temple_environment_v3_aligned/install/src/presentation/temple_assets.lua"))

print()
print("== 7. untouched vanilla files ==")
for n, ref in (("native_door_fallback.png", MOD / "docs/asset-reference/isaac-environment-textures-20261019/03_shared_doors/gfx/grid/door_01_normaldoor.png"),
               ("native_rock_fallback.png", MOD / "docs/asset-reference/isaac-environment-textures-20261019/02_shared_grid/gfx/grid/rocks_basement.png")):
    print("   %-30s matches reference copy: %s" % (n, sha(RES / n) == sha(ref)))

print()
print("== 8. zip ==")
import zipfile
z = MOD / "dist/egypt-temple-environment-textures-v3-aligned.zip"
with zipfile.ZipFile(z) as zf:
    names = zf.namelist()
    print("   %s  %d bytes  %d entries  testzip=%s" % (z.name, z.stat().st_size, len(names), zf.testzip()))
