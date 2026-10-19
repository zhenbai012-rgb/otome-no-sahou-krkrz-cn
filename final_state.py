"""Publish the alignment doc into the repo and print the final installed-state summary."""
import hashlib
import json
import re
import shutil
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
WORK = Path(r"C:\Users\27828\Desktop\woork\pyramid_aligned")
RES = MOD / "resources/gfx/nephthys/temple_v1"

shutil.copy2(WORK / "README-对齐说明.md", MOD / "docs/art/TEMPLE-ALIGNED-V3.md")
print("published docs/art/TEMPLE-ALIGNED-V3.md")


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


print("\n== 最终安装状态 ==")
for name in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    p = RES / name
    from PIL import Image
    print("  %-30s %-12s %s" % (name, str(Image.open(p).size), sha(p)[:16]))

man = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
print("\n  manifest.art_revision            :", man["art_revision"])
print("  manifest source_png_sha256       :", {k: v[:12] for k, v in man["source_png_sha256"].items()})
print("  manifest native_floor_layout     :", man["native_floor_layout"]["source_crop"],
      "pieces", man["native_floor_layout"]["pieces"])
print("  manifest native_wall_anm2        :", man["native_wall_anm2"])
print("  manifest native_floors           :", len(man["native_floors"]), "files")

lua = (MOD / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
print("  lua source_crop                  :", re.search(r'\["source_crop"\]=\{([^}]*)\}', lua).group(1))
print("  lua source hashes match manifest :",
      all(h[:12] in lua for h in man["source_png_sha256"].values()))

crops = set()
for i in range(12):
    t = (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8")
    crops |= set(re.findall(r'XCrop="(\d+)" YCrop="(\d+)" Width="(\d+)" Height="(\d+)"', t))
print("  floor anm2 crops in use          :", sorted(crops))
print("  stale 214/892 anywhere in anm2   :",
      any("892" in (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8") for i in range(12)))

print("\n  安装的原生 1x 图 (assets/environment/egypt-temple-v1/):")
for p in sorted((MOD / "assets/environment/egypt-temple-v1").glob("*.png")):
    from PIL import Image
    print("    %-32s %-12s %9d %s" % (p.name, str(Image.open(p).size), p.stat().st_size, sha(p)[:16]))

print("\n  dist zip:")
for z in sorted((MOD / "dist").glob("*.zip")):
    print("    %-60s %9d" % (z.name, z.stat().st_size))
