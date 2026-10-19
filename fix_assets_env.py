"""Repair assets/environment/egypt-temple-v1 so it holds the binding-size aligned art again.

Convention (see .build/isaac-resource-audit-tools/package_egypt_art.py and
assets/dev_tools/bind_temple_art.py): the un-suffixed files there are the art source and must be
byte-identical to resources/gfx/nephthys/temple_v1/<same name>; *_native.png are 1x references.
"""
import hashlib
import shutil
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
ASSETS = MOD / "assets/environment/egypt-temple-v1"
BACK = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"
SAFETY = BACK / "env_native_misinstall_20261019"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


SAFETY.mkdir(parents=True, exist_ok=True)

print("== 0. snapshot the current (mis-named) state for safety ==")
for n in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png",
          "temple_narrow_floor.png", "temple_l_floor.png"):
    p = ASSETS / n
    if p.exists():
        shutil.copy2(p, SAFETY / n)
        print("   saved %-30s %9d %s" % (n, p.stat().st_size, sha(p)[:16]))

print()
print("== 1. native 1x references ==")
# the three native 1x files are currently sitting at the un-suffixed names; move them to *_native
shutil.copy2(ASSETS / "temple_walls_and_floor.png", ASSETS / "temple_walls_and_floor_native.png")
shutil.copy2(ASSETS / "temple_door_atlas.png", ASSETS / "temple_door_native.png")
shutil.copy2(ASSETS / "temple_rocks_atlas.png", ASSETS / "temple_rocks_native.png")
print("   temple_walls_and_floor_native.png <- native 520x468")
print("   temple_door_native.png            <- native 192x240")
print("   temple_rocks_native.png           <- native 256x256")

print()
print("== 2. restore the binding-size sources (identical bytes as resources/) ==")
for n in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    shutil.copy2(RES / n, ASSETS / n)
    print("   %-30s %9d %s" % (n, (ASSETS / n).stat().st_size, sha(ASSETS / n)[:16]))

print()
print("== 3. verify ==")
ok = True
for n in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    same = sha(RES / n) == sha(ASSETS / n)
    ok &= same
    print("   resources == assets/environment  %-30s %s" % (n, same))
print("   all identical:", ok)
