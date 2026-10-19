"""Check native_*_fallback.png provenance: disk vs manifest vs old lua vs vanilla originals."""
import hashlib
import json
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
BACK = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"
REF = MOD / "docs/asset-reference/isaac-environment-textures-20261019"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


man = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
grid = man["native_grid_sprites"]
print("manifest native_grid_sprites keys:", list(grid.keys()))
print("manifest fallback_png_sha256:")
for k, v in grid.get("fallback_png_sha256", {}).items():
    print("   %-30s %s" % (k, v))
print("manifest door/rock source anm2 sha:")
for k in ("door_source_anm2_sha256", "rock_source_anm2_sha256"):
    if k in grid:
        print("   %-30s %s" % (k, grid[k]))

old_lua = (BACK / "temple_assets.lua").read_text(encoding="utf-8")
print()
print("on-disk fallbacks:")
for n in ("native_door_fallback.png", "native_rock_fallback.png"):
    p = RES / n
    print("   %-30s %s  exists=%s" % (n, sha(p) if p.exists() else "-", p.exists()))

print()
print("vanilla reference files:")
for pat in ("**/door_01_burningbasement.png", "**/rocks_burningbasement.png",
            "**/grid_door*.png", "**/grid_rock*.png"):
    for p in REF.glob(pat):
        print("   %-70s %s" % (str(p.relative_to(REF)), sha(p)[:16]))

print()
print("does the old lua's fallback hash match any disk file?")
for n, old_hash in (("native_door_fallback.png", "3b3034a697a737a2d5385f100375b0514756cab92a7831adfa18ca6559db7cb7"),
                    ("native_rock_fallback.png", "9b466fae569c61abd1b1d0d9a93d6b8c7800c793f246e8e49af89a04b7f57b87")):
    print("   %-30s in manifest: %s | on disk: %s" % (
        n,
        grid["fallback_png_sha256"][n] == old_hash,
        (sha(RES / n) == old_hash) if (RES / n).exists() else "missing"))

# which files exist in the resource dir
print()
print("resource dir listing:")
for p in sorted(RES.iterdir()):
    print("   %-36s %9d" % (p.name, p.stat().st_size))
