"""What exactly is in assets/environment/egypt-temple-v1 (AI delivery vs derived), and did we clobber anything?"""
import hashlib
import json
from pathlib import Path
from PIL import Image

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
ASSETS = MOD / "assets/environment/egypt-temple-v1"
REF = MOD / "docs/asset-reference/isaac-environment-textures-20261019"


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


print("== assets/environment/egypt-temple-v1 (now) ==")
for p in sorted(ASSETS.iterdir()):
    if p.is_file():
        if p.suffix == ".png":
            with Image.open(p) as im:
                info = "%s %s" % (im.size, im.mode)
        else:
            info = ""
        print("  %-34s %9d  %s  %s" % (p.name, p.stat().st_size, sha(p)[:16], info))

print()
print("== 素材清单.json ==")
manifest = ASSETS / "素材清单.json"
if manifest.exists():
    print(manifest.read_text(encoding="utf-8"))

print()
print("== rebuild/ inventory (v2-era derived files) ==")
for sub in ("", "backup", "native", "source"):
    d = REF / "rebuild" / sub if sub else REF / "rebuild"
    if not d.is_dir():
        continue
    for p in sorted(d.iterdir()):
        if p.is_file() and p.suffix == ".png":
            try:
                with Image.open(p) as im:
                    size = im.size
            except Exception:
                size = "-"
            print("  %-46s %9d  %-12s %s" % (str(p.relative_to(REF)), p.stat().st_size, str(size), sha(p)[:16]))
