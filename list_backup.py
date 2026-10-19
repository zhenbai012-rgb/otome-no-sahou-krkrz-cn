"""List the pre-fix backup, and figure out whether assets/environment used to hold binding-size art."""
import hashlib
import json
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
REF = MOD / "docs/asset-reference/isaac-environment-textures-20261019"
BACK = REF / "backup_v2_before_aligned"
ASSETS = MOD / "assets/environment/egypt-temple-v1"
RES = MOD / "resources/gfx/nephthys/temple_v1"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


print("== backup_v2_before_aligned ==")
for p in sorted(BACK.iterdir()):
    if p.is_file():
        print("  %-34s %9d  %s" % (p.name, p.stat().st_size, sha(p)[:16]))

print()
print("== other reference backups ==")
for p in sorted(REF.rglob("*.png")):
    if p.parent == BACK:
        continue
    print("  %-72s %9d  %s" % (str(p.relative_to(REF)), p.stat().st_size, sha(p)[:16]))

print()
print("== current assets/environment/egypt-temple-v1 ==")
for p in sorted(ASSETS.iterdir()):
    if p.is_file():
        print("  %-34s %9d  %s" % (p.name, p.stat().st_size, sha(p)[:16]))

print()
print("== current resources/gfx/nephthys/temple_v1 ==")
for p in sorted(RES.iterdir()):
    if p.is_file() and p.suffix == ".png":
        print("  %-34s %9d  %s" % (p.name, p.stat().st_size, sha(p)[:16]))

print()
print("== do any docs record a pre-fix hash for assets/environment? ==")
for p in sorted(MOD.rglob("*.json")):
    if "nephthys" in str(p) or "environment" in str(p):
        try:
            d = json.loads(p.read_text(encoding="utf-8"))
        except Exception:
            continue
        if isinstance(d, dict) and "source_png_sha256" in d:
            print("  ", p.relative_to(MOD))
            for k, v in d["source_png_sha256"].items():
                print("      %-30s %s" % (k, v[:16]))
