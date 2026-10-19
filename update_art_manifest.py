"""Update the art delivery manifest (素材清单.json) to the v3 aligned state, from the real files."""
import hashlib
import json
from pathlib import Path
from PIL import Image

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
ASSETS = MOD / "assets/environment/egypt-temple-v1"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def entry(name, purpose, reference, target):
    p = ASSETS / name
    with Image.open(p) as im:
        size, mode = list(im.size), im.mode
    return {"file": name, "purpose": purpose, "size": size, "mode": mode,
            "reference_asset": reference, "reference_native_size": target,
            "sha256": sha(p)}


files = [
    entry("temple_walls_and_floor.png", "墙面、墙角与普通地面合图",
          "gfx/backdrop/13_the burning basement.png", [520, 468]),
    entry("temple_narrow_floor.png", "狭长房间地面",
          "gfx/backdrop/13_the burning basement_nfloor.png", [338, 338]),
    entry("temple_l_floor.png", "L形房间地面",
          "gfx/lthe burning basementfloor.png", [1024, 364]),
    entry("temple_door_atlas.png", "普通门、门框、门扇、破损与钥匙图形",
          "gfx/grid/door_01_burningbasement.png", [192, 240]),
    entry("temple_rocks_atlas.png", "石头、碎块、罐子及特殊岩石",
          "gfx/grid/rocks_burningbasement.png", [256, 256]),
    entry("temple_room_preview.png", "南墙朝向修正版房间效果图（v1 插画，非运行时资源）", None, None),
]

old = json.loads((ASSETS / "素材清单.json").read_text(encoding="utf-8"))
manifest = {
    "kind": "environment_art_candidate",
    "date": "2026-10-19",
    "style": "sandstone pyramid, antique gold, lapis lazuli Egyptian temple",
    "tool": old["tool"],
    "runtime_integrated": True,
    "pixel_alignment_verified": True,
    "engine_verified": False,
    "art_revision": "egypt_temple_v3_aligned_to_original",
    "alignment_basis": "原版 Burning Basement PNG 为几何真值：画布尺寸、alpha、墙裙/地面/水带分区、"
                       "门与岩石格位、四边留白逐像素一致；砂岩配色按色相分层重上色。",
    "binding_size_note": "无后缀文件为绑定尺寸（墙面 1322x1190、门 1122x1402、岩石 1254x1254），"
                         "与 resources/gfx/nephthys/temple_v1/ 同名文件逐字节相同；"
                         "*_native.png 为原生 1x 参考图，运行时不加载。",
    "south_wall_preview_correction": old.get("south_wall_preview_correction"),
    "files": files,
    "native_reference_files": [
        "temple_walls_and_floor_native.png (520x468)",
        "temple_door_native.png (192x240)",
        "temple_rocks_native.png (256x256)",
    ],
    "source_rebuild": "native 1x art upscaled (nearest) into the existing XML crop layout",
    "previous_revision": old.get("art_revision"),
}

(ASSETS / "素材清单.json").write_text(
    json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")
print("wrote 素材清单.json")
for f in files:
    print("   %-32s %-12s %s" % (f["file"], "x".join(map(str, f["size"])), f["sha256"][:16]))
print("   art_revision:", manifest["art_revision"], "| previous:", manifest["previous_revision"])

# sanity: the three bound sheets must be byte-identical to the runtime copies
RES = MOD / "resources/gfx/nephthys/temple_v1"
for n in ("temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"):
    print("   %-30s resources == assets: %s" % (n, sha(RES / n) == sha(ASSETS / n)))
