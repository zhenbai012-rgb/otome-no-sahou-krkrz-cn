import json, re
from pathlib import Path

P = Path(r"C:\Users\27828\Desktop\魔禁mod")
manifest = json.loads((P / "resources/gfx/nephthys/temple_v1/binding-manifest.json").read_text(encoding="utf-8"))
lua = (P / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
print("lua bytes:", len(lua))
print("lua head:", lua[:120])
print("lua tail:", lua[-400:])
print()

# which manifest keys appear in the lua text?
for k in manifest:
    print("%-34s %s" % (k, "[" + k + "]" in lua))
