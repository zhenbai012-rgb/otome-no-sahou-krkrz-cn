"""Install the pixel-aligned pyramid textures into the mod, with a full backup.

Changes
-------
resources/gfx/nephthys/temple_v1/
    temple_walls_and_floor.png   <- aligned binding source (1322x1190)
    temple_door_atlas.png        <- aligned binding source (1122x1402)
    temple_rocks_atlas.png       <- aligned binding source (1254x1254)
    native_floor_00..11.anm2     <- floor brick crop repointed from (214,892)
                                    to (249,303); every other attribute kept
assets/environment/egypt-temple-v1/
    5 native 1x PNGs             <- aligned source art
resources/gfx/nephthys/temple_v1/binding-manifest.json
    source_crop / source_png_sha256 / art_revision updated
src/presentation/temple_assets.lua
    regenerated from the manifest
"""
from __future__ import annotations
import hashlib
import json
import re
import shutil
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
WORK = Path(r"C:\Users\27828\Desktop\woork\pyramid_aligned")
RES = MOD / "resources/gfx/nephthys/temple_v1"
ASSETS = MOD / "assets/environment/egypt-temple-v1"
BACKUP = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"

OLD_BRICK = (214, 892)
NEW_BRICK = (249, 303)

BINDING_NAMES = ["temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"]
NATIVE_NAMES = BINDING_NAMES + ["temple_narrow_floor.png", "temple_l_floor.png"]


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def backup():
    BACKUP.mkdir(parents=True, exist_ok=True)
    for name in BINDING_NAMES:
        src = RES / name
        if src.exists():
            shutil.copy2(src, BACKUP / name)
    for i in range(12):
        name = "native_floor_%02d.anm2" % i
        src = RES / name
        if src.exists():
            shutil.copy2(src, BACKUP / name)
    for name in ["binding-manifest.json", "native_wall.anm2", "native_wall_extra.anm2",
                 "native_door.anm2", "native_rock.anm2", "environment.anm2", "rocks.anm2"]:
        src = RES / name
        if src.exists():
            shutil.copy2(src, BACKUP / name)
    shutil.copy2(MOD / "src/presentation/temple_assets.lua", BACKUP / "temple_assets.lua")
    print("backup ->", BACKUP)


def patch_floor_anm2():
    changed = 0
    for i in range(12):
        path = RES / ("native_floor_%02d.anm2" % i)
        text = path.read_text(encoding="utf-8")
        before = text
        # full brick and half bricks all sit on the same base rect
        text = text.replace('XCrop="%d" YCrop="%d"' % (OLD_BRICK[0], OLD_BRICK[1]),
                            'XCrop="%d" YCrop="%d"' % (NEW_BRICK[0], NEW_BRICK[1]))
        # right/half column of the odd rows uses base+67
        text = text.replace('XCrop="%d" YCrop="%d"' % (OLD_BRICK[0] + 67, OLD_BRICK[1]),
                            'XCrop="%d" YCrop="%d"' % (NEW_BRICK[0] + 67, NEW_BRICK[1]))
        if text != before:
            path.write_text(text, encoding="utf-8", newline="")
            changed += 1
    print("patched floor anm2 files:", changed)
    left = 0
    for i in range(12):
        text = (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8")
        left += text.count('YCrop="%d"' % OLD_BRICK[1])
    print("stale YCrop=%d occurrences left:" % OLD_BRICK[1], left)


def install_pngs():
    for name in BINDING_NAMES:
        shutil.copy2(WORK / "binding_source" / name, RES / name)
    for name in NATIVE_NAMES:
        shutil.copy2(WORK / "native" / name, ASSETS / name)
    print("installed", BINDING_NAMES, "->", RES)
    print("installed", NATIVE_NAMES, "->", ASSETS)


def update_manifest():
    path = RES / "binding-manifest.json"
    doc = json.loads(path.read_text(encoding="utf-8"))
    doc["source_png_sha256"] = {n: sha(RES / n) for n in BINDING_NAMES}
    layout = doc["native_floor_layout"]
    layout["source_crop"] = [NEW_BRICK[0], NEW_BRICK[1], 134, 67]
    layout["source_alpha_range"] = [255, 255]
    doc["art_revision"] = "egypt_temple_v3_aligned_to_original"
    path.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print("manifest updated: source_crop", layout["source_crop"])
    return doc


def lua_literal(value):
    if isinstance(value, dict):
        return "{" + ",".join("[" + lua_literal(k) + "]=" + lua_literal(v) for k, v in value.items()) + "}"
    if isinstance(value, list):
        return "{" + ",".join(lua_literal(v) for v in value) + "}"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, str):
        return json.dumps(value, ensure_ascii=False)
    return str(value)


def write_temple_assets(doc):
    body = {k: v for k, v in doc.items() if k != "art_revision"}
    text = ("-- Original temple v1 PNGs, XML-only crop binding. Use part.anm2 or assets.anm2.\n"
            "return " + lua_literal(body) + "\n")
    (MOD / "src/presentation/temple_assets.lua").write_text(text, encoding="utf-8")
    print("temple_assets.lua regenerated:", len(text), "bytes")


def update_generator():
    path = MOD / "assets/dev_tools/bind_temple_art.py"
    text = path.read_text(encoding="utf-8")
    text = text.replace("brick = [214, 892, 134, 67]", "brick = [249, 303, 134, 67]")
    text = text.replace("image.crop((214,892,348,959))", "image.crop((249,303,383,370))")
    text = text.replace('"temple_walls_and_floor.png": "af2bdf21c96a8272336f19388ee74d1abae516a84227bde7f69f8ad91ee65336"',
                        '"temple_walls_and_floor.png": "%s"' % sha(RES / "temple_walls_and_floor.png"))
    text = text.replace('"temple_door_atlas.png": "470bad221e4b51c90f0e14e44694c5574ad4f90f0ce6dbbcc63e1809498e5b00"',
                        '"temple_door_atlas.png": "%s"' % sha(RES / "temple_door_atlas.png"))
    text = text.replace('"temple_rocks_atlas.png": "6d0e814247158def14ed6454497ba75c3bd65cedcbd88f4e0a5dd9d987c1a4c0"',
                        '"temple_rocks_atlas.png": "%s"' % sha(RES / "temple_rocks_atlas.png"))
    path.write_text(text, encoding="utf-8")
    print("bind_temple_art.py updated")


if __name__ == "__main__":
    backup()
    patch_floor_anm2()
    install_pngs()
    doc = update_manifest()
    write_temple_assets(doc)
    update_generator()
    print("\nDONE")
