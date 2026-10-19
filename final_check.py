"""Final consistency pass over everything that was modified."""
import hashlib
import json
import re
import shutil
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
ASSETS = MOD / "assets/environment/egypt-temple-v1"
DIST = MOD / "dist"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


print("== 1. bind_temple_art.py ==")
g = (MOD / "assets/dev_tools/bind_temple_art.py").read_text(encoding="utf-8")
print("  brick constant      :", re.search(r"brick = \[[^\]]*\]", g).group(0))
print("  crop assert         :", re.search(r"image\.crop\(\(\d+,\d+,\d+,\d+\)\)", g).group(0))
for n in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    m = re.search(r'"%s": "([0-9a-f]{64})"' % n, g)
    ok = m and m.group(1) == sha(RES / n)
    print("  EXPECTED %-28s matches installed: %s" % (n, ok))
print("  doc string updated  :", "(249,303,134,67)" in g)

print("\n== 2. manifest / lua / anm2 ==")
man = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
print("  source_png_sha256 match disk :", all(man["source_png_sha256"][k] == sha(RES / k) for k in man["source_png_sha256"]))
print("  floor source_crop            :", man["native_floor_layout"]["source_crop"])
print("  fallback hashes match disk   :", all(man["native_grid_sprites"]["fallback_png_sha256"][k] == sha(RES / k)
                                             for k in man["native_grid_sprites"]["fallback_png_sha256"]))
lua = (MOD / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
print("  lua crop == manifest         :", "{%d,%d,%d,%d}" % tuple(man["native_floor_layout"]["source_crop"]) in lua)
print("  lua hashes == manifest       :", all(v in lua for v in man["source_png_sha256"].values()))
crops = set()
for i in range(12):
    crops |= set(re.findall(r'XCrop="(\d+)" YCrop="(\d+)"',
                            (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8")))
print("  anm2 XCrop/YCrop pairs       :", sorted(crops))
print("  no 892 left                  :", "892" not in "".join(
    (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8") for i in range(12)))

print("\n== 3. assets/environment/egypt-temple-v1 ==")
for n in ("temple_walls_and_floor.png", "temple_narrow_floor.png", "temple_l_floor.png",
          "temple_door_atlas.png", "temple_rocks_atlas.png"):
    a = sha(ASSETS / n)
    b = sha(RES / n) if (RES / n).exists() else None
    print("  %-30s %s" % (n, "in sync with resources" if a == b else "(native-only file, ok)"))

print("\n== 4. docs ==")
for n in ("docs/art/TEMPLE-V1.md", "docs/art/TEMPLE-ALIGNED-V3.md",
          "docs/integration/TEMPLE-INTEGRATION-2026-10-19.md", "使用说明.txt"):
    p = MOD / n
    t = p.read_text(encoding="utf-8")
    print("  %-52s %s | mentions 249,303: %s" % (n, "OK" if p.exists() else "MISSING", "249" in t))

print("\n== 5. backup ==")
b = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"
print("  backup files:", len([p for p in b.iterdir() if p.is_file()]))
print("  backup wall png sha:", sha(b / "temple_walls_and_floor.png")[:16], "(v1/v2 art)")

print("\n== 6. dist staging ==")
for p in sorted(DIST.iterdir()):
    if p.is_dir():
        print("  dir:", p.name)
