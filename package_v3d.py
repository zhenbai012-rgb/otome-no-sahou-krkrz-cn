"""Build the final dist zip with an install/ folder that mirrors the mod layout."""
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

BOUND = ["temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png"]
FLOORS = ["temple_narrow_floor.png", "temple_l_floor.png"]
NATIVE = ["temple_walls_and_floor_native.png", "temple_door_native.png", "temple_rocks_native.png"]
PREVIEW = ["final_compare_all.png", "ingame_look_before_after.png", "door_closed_zoom.png",
           "final_door_rock_crops.png", "final_rock_crops.png",
           "orig_backdrop_2x.png", "aligned_backdrop_2x.png"]
for k in ("original", "v1_egypt", "aligned"):
    for part in ("wall", "floor", "door", "rock"):
        PREVIEW.append("final_%s_%s.png" % (part, k))

if STAGE.exists():
    shutil.rmtree(STAGE)
res_dir = STAGE / "install/resources/gfx/nephthys/temple_v1"
env_dir = STAGE / "install/assets/environment/egypt-temple-v1"
lua_dir = STAGE / "install/src/presentation"
for d in (res_dir, env_dir, lua_dir, STAGE / "preview", STAGE / "原版fallback_未改动"):
    d.mkdir(parents=True, exist_ok=True)

for n in BOUND:
    shutil.copy2(RES / n, res_dir / n)
    shutil.copy2(ASSETS / n, env_dir / n)          # same bytes, project convention
for n in FLOORS + NATIVE:
    shutil.copy2(ASSETS / n, env_dir / n)
shutil.copy2(RES / "binding-manifest.json", res_dir / "binding-manifest.json")
for i in range(12):
    n = "native_floor_%02d.anm2" % i
    shutil.copy2(RES / n, res_dir / n)
shutil.copy2(MOD / "src/presentation/temple_assets.lua", lua_dir / "temple_assets.lua")
for n in ("native_door_fallback.png", "native_rock_fallback.png"):
    shutil.copy2(RES / n, STAGE / "原版fallback_未改动" / n)
missing = []
for n in PREVIEW:
    if (PREV / n).exists():
        shutil.copy2(PREV / n, STAGE / "preview" / n)
    else:
        missing.append(n)
if missing:
    print("missing previews:", missing)

shutil.copy2(WORK / "README-对齐说明.md", MOD / "docs/art/TEMPLE-ALIGNED-V3.md")
shutil.copy2(WORK / "README-对齐说明.md", STAGE / "README-对齐说明.md")

INSTALL = """埃及神殿环境贴图 v3（像素对齐版）安装说明
2026-10-19

一、先看
  preview/ingame_look_before_after.png   修复前后"实际画面"对照（2x，墙+地+门+岩石）
  preview/final_compare_all.png          原版 / 旧版 / 本版 三列对照
  README-对齐说明.md                     问题成因、实测亮度表、遗留项

二、安装（先退出游戏）
  install/ 已按 Mod 目录结构排好，整份覆盖到 Mod 根目录即可：
    install/resources/gfx/nephthys/temple_v1/    3 张绑定图 + 12 个 native_floor_*.anm2 + binding-manifest.json
    install/assets/environment/egypt-temple-v1/  同样这 3 张绑定图 + 2 张地面图 + 3 张 *_native.png 参考图
    install/src/presentation/temple_assets.lua   运行时绑定表

三、三条约定
  1. 三张绑定图要在 assets/environment/egypt-temple-v1/ 与 resources/gfx/nephthys/temple_v1/
     各放一份，且两处逐字节相同（tests/integration/verify_release.py 会比对哈希）。
  2. 不要覆盖 native_door_fallback.png 与 native_rock_fallback.png（原版文件，钥匙/特殊岩石/门洞背景在用）。
  3. *_native.png 是原生 1x 参考图，运行时不加载；ANM2 的裁切坐标用在无后缀的绑定尺寸图上。
     目录内《素材清单.json》已同步为 v3 记录。

四、注意
  墙、门、岩石的 ANM2 裁切没有改动，只换了图；地面砖的源裁切从 (214,892) 改到 (249,303)。
  因此碰撞、门锁、出口、岩石破坏逻辑都不受影响。

五、回退
  把 docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned/
  里的同名文件按原位放回即可。
"""
(STAGE / "安装说明.txt").write_text(INSTALL, encoding="utf-8", newline="\n")

if ZIP.exists():
    ZIP.unlink()
with zipfile.ZipFile(ZIP, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for p in sorted(STAGE.rglob("*")):
        if p.is_file():
            z.write(p, p.relative_to(DIST))
print("zip:", ZIP, ZIP.stat().st_size)
with zipfile.ZipFile(ZIP) as z:
    for n in z.namelist():
        if not n.startswith("egypt_temple_environment_v3_aligned/preview/final_"):
            print("   %-84s %9d" % (n, z.getinfo(n).file_size))
