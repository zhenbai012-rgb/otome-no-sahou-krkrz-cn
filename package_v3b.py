"""Re-package the v3 zip with the corrected previews and the updated readme."""
import shutil
import zipfile
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
ASSETS = MOD / "assets/environment/egypt-temple-v1"
WORK = Path(r"C:\Users\27828\Desktop\woork\pyramid_aligned")
PREV = WORK / "preview"
DIST = MOD / "dist"
STAGE = DIST / "egypt_temple_environment_v3_aligned"
ZIP = DIST / "egypt-temple-environment-textures-v3-aligned.zip"

BINDING = ["temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"]
NATIVE = BINDING + ["temple_narrow_floor.png", "temple_l_floor.png"]
PREVIEW = [
    "final_compare_all.png",
    "ingame_look_before_after.png",
    "door_closed_zoom.png",
    "final_door_rock_crops.png",
    "final_rock_crops.png",
    "orig_backdrop_2x.png",
    "aligned_backdrop_2x.png",
]
for k in ("original", "v1_egypt", "aligned"):
    for part in ("wall", "floor", "door", "rock"):
        PREVIEW.append("final_%s_%s.png" % (part, k))

if STAGE.exists():
    shutil.rmtree(STAGE)
for sub in ("binding_source", "native", "anm2", "manifest", "preview", "原版fallback_未改动"):
    (STAGE / sub).mkdir(parents=True, exist_ok=True)

for n in BINDING:
    shutil.copy2(RES / n, STAGE / "binding_source" / n)
for n in NATIVE:
    shutil.copy2(ASSETS / n, STAGE / "native" / n)
for i in range(12):
    n = "native_floor_%02d.anm2" % i
    shutil.copy2(RES / n, STAGE / "anm2" / n)
shutil.copy2(RES / "binding-manifest.json", STAGE / "manifest/binding-manifest.json")
shutil.copy2(MOD / "src/presentation/temple_assets.lua", STAGE / "manifest/temple_assets.lua")
for n in ("native_door_fallback.png", "native_rock_fallback.png"):
    shutil.copy2(RES / n, STAGE / "原版fallback_未改动" / n)
missing = []
for n in PREVIEW:
    src = PREV / n
    if src.exists():
        shutil.copy2(src, STAGE / "preview" / n)
    else:
        missing.append(n)
shutil.copy2(WORK / "README-对齐说明.md", STAGE / "README-对齐说明.md")
shutil.copy2(MOD / "docs/art/TEMPLE-ALIGNED-V3.md", STAGE / "README-对齐说明.md")   # keep in sync

INSTALL = (STAGE / "安装说明.txt")
if not INSTALL.exists():
    print("NOTE: 安装说明.txt missing from stage")

if missing:
    print("missing previews:", missing)

if ZIP.exists():
    ZIP.unlink()
with zipfile.ZipFile(ZIP, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for p in sorted(STAGE.rglob("*")):
        if p.is_file():
            z.write(p, p.relative_to(DIST))
print("zip:", ZIP, ZIP.stat().st_size)
with zipfile.ZipFile(ZIP) as z:
    for n in z.namelist():
        print("   %-78s %9d" % (n, z.getinfo(n).file_size))
