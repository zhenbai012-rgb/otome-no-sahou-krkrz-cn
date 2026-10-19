"""Final packaging fix: sync the doc, restore 安装说明.txt, re-zip."""
import shutil
import zipfile
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
WORK = Path(r"C:\Users\27828\Desktop\woork\pyramid_aligned")
DIST = MOD / "dist"
STAGE = DIST / "egypt_temple_environment_v3_aligned"
ZIP = DIST / "egypt-temple-environment-textures-v3-aligned.zip"

shutil.copy2(WORK / "README-对齐说明.md", MOD / "docs/art/TEMPLE-ALIGNED-V3.md")
shutil.copy2(WORK / "README-对齐说明.md", STAGE / "README-对齐说明.md")
print("synced docs/art/TEMPLE-ALIGNED-V3.md and the staged readme")

INSTALL = """埃及神殿环境贴图 v3（像素对齐版）安装说明
2026-10-19

一、包内是什么
  binding_source/   3 张绑定尺寸源图（1322x1190 / 1122x1402 / 1254x1254）
  native/           5 张原生 1x 图（520x468 / 338x338 / 1024x364 / 192x240 / 256x256）
  anm2/             12 个 native_floor_*.anm2（地面砖源裁切已从 (214,892) 修到 (249,303)）
  manifest/         binding-manifest.json + temple_assets.lua（与贴图同步，内部自检一致）
  原版fallback_未改动/  两根原生 fallback，原版文件，仅供核对，安装时不要覆盖
  preview/          对照图，先看图再决定是否安装

二、安装（先退出游戏）
  1. binding_source/ 里 3 张 temple_*.png  ->  resources/gfx/nephthys/temple_v1/
  2. anm2/ 里 12 个 native_floor_*.anm2     ->  resources/gfx/nephthys/temple_v1/
  3. native/ 里 5 张 PNG                    ->  assets/environment/egypt-temple-v1/（文件名一致）
  4. manifest/binding-manifest.json         ->  resources/gfx/nephthys/temple_v1/
     manifest/temple_assets.lua             ->  src/presentation/temple_assets.lua
  5. 重开游戏（贴图更新必须重启）

三、注意
  * 不要覆盖 native_door_fallback.png 与 native_rock_fallback.png，它们必须是原版文件。
  * 墙、门、岩石的 ANM2 裁切没有改动，只换了图，所以碰撞、门锁、出口逻辑都不受影响。
  * 回退：把 docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned/
    里的同名文件放回原位即可。

四、这一版修了什么
  见同目录 README-对齐说明.md（含问题成因、实测亮度表、遗留项）。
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
    names = z.namelist()
    print("entries:", len(names))
    for n in names:
        if not n.startswith("egypt_temple_environment_v3_aligned/preview/final_"):
            print("   %-78s %9d" % (n, z.getinfo(n).file_size))
