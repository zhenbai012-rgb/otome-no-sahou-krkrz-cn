"""Where do the fallback PNGs come from? Compare against the audit dir and the repo references."""
import hashlib
import json
from pathlib import Path
from PIL import Image
import numpy as np

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
REF = MOD / "docs/asset-reference/isaac-environment-textures-20261019"
AUDIT = Path.home() / ".codex/isaac-environment-audit-20261019/resources/gfx"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


cands = {
    "installed door fallback": RES / "native_door_fallback.png",
    "installed rock fallback": RES / "native_rock_fallback.png",
    "audit door_01_normaldoor": AUDIT / "grid/door_01_normaldoor.png",
    "audit rocks_basement": AUDIT / "grid/rocks_basement.png",
    "repo door_01_normaldoor": REF / "03_shared_doors/gfx/grid/door_01_normaldoor.png",
    "repo rocks_basement": REF / "02_shared_grid/gfx/grid/rocks_basement.png",
}
print("audit dir exists:", AUDIT.exists())
for label, p in cands.items():
    if p.exists():
        with Image.open(p) as im:
            print("  %-28s %-12s %8d  %s" % (label, str(im.size), p.stat().st_size, sha(p)[:16]))
    else:
        print("  %-28s MISSING" % label)

print()
print("== pixel comparison: installed fallback vs references ==")
pairs = [("door", RES / "native_door_fallback.png",
          [AUDIT / "grid/door_01_normaldoor.png", REF / "03_shared_doors/gfx/grid/door_01_normaldoor.png"]),
         ("rock", RES / "native_rock_fallback.png",
          [AUDIT / "grid/rocks_basement.png", REF / "02_shared_grid/gfx/grid/rocks_basement.png"])]
for tag, inst, refs in pairs:
    a = np.array(Image.open(inst).convert("RGBA"))
    for r in refs:
        if not r.exists():
            print("  %-6s vs %-60s MISSING" % (tag, r.name))
            continue
        b = np.array(Image.open(r).convert("RGBA"))
        same_shape = a.shape == b.shape
        same_px = same_shape and (a == b).all()
        diff = int((a != b).any(axis=2).sum()) if same_shape else -1
        print("  %-6s shapes %s vs %s | identical pixels=%s | differing=%d" % (
            tag, a.shape[:2][::-1], b.shape[:2][::-1], same_px, diff))

print()
print("== 0.3.6 cleanup record (hashes of the fallbacks at that time) ==")
rec = json.loads((MOD / "docs/integration/ENVIRONMENT-CLEANUP-2026-10-19.json").read_text(encoding="utf-8"))
for k, v in rec.items():
    if isinstance(v, dict):
        for kk, vv in v.items():
            if "fallback" in kk or "fallback" in str(vv):
                print("   %s: %s" % (kk, vv))
flat = json.dumps(rec)
for name in ("native_door_fallback.png", "native_rock_fallback.png"):
    i = flat.find(name)
    print("   %-28s in record: %s" % (name, flat[i - 2:i + 90] if i >= 0 else "no"))

print()
print("== pre-change manifest (backup) fallback hashes ==")
man = json.loads((REF / "backup_v2_before_aligned/binding-manifest.json").read_text(encoding="utf-8"))
print("  ", man["native_grid_sprites"]["fallback_png_sha256"])
print("== current manifest ==")
man2 = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
print("  ", man2["native_grid_sprites"]["fallback_png_sha256"])
