"""Diff the regenerated lua/manifest against the backup: only intended values may change."""
import json
import re
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
RES = MOD / "resources/gfx/nephthys/temple_v1"
BACK = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"

new_lua = (MOD / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
old_lua = (BACK / "temple_assets.lua").read_text(encoding="utf-8")

# what changed in the lua text?
print("lua identical:", new_lua == old_lua)
toks_new = re.findall(r'\["[^"]+"\]=|"[^"]*"|-?\d+\.?\d*|true|false', new_lua)
toks_old = re.findall(r'\["[^"]+"\]=|"[^"]*"|-?\d+\.?\d*|true|false', old_lua)
diffs = [(i, a, b) for i, (a, b) in enumerate(zip(toks_old, toks_new)) if a != b]
print("token count old/new:", len(toks_old), len(toks_new))
print("changed tokens:", len(diffs))
for i, a, b in diffs:
    lo = max(0, i - 6)
    print("  idx %-5d  %r -> %r     ctx: %s" % (i, a, b, " ".join(toks_new[lo:i + 2])))

print()
man_new = json.loads((RES / "binding-manifest.json").read_text(encoding="utf-8"))
man_old = json.loads((BACK / "binding-manifest.json").read_text(encoding="utf-8"))


def walk(a, b, path=""):
    if isinstance(a, dict) and isinstance(b, dict):
        for k in sorted(set(a) | set(b)):
            if k not in a:
                print("  + %s.%s = %r" % (path, k, b[k]))
            elif k not in b:
                print("  - %s.%s (was %r)" % (path, k, a[k]))
            else:
                walk(a[k], b[k], path + "." + k)
    elif a != b:
        print("  ~ %-46s %r -> %r" % (path, a, b))


print("manifest diff (old -> new):")
walk(man_old, man_new)

print()
print("lua crop:", re.search(r'\["source_crop"\]=\{[^}]*\}', new_lua).group(0))
print("manifest sha:", man_new["source_png_sha256"])
