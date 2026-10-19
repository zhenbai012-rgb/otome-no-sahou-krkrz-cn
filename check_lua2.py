from pathlib import Path
import json

P = Path(r"C:\Users\27828\Desktop\魔禁mod")
lua = (P / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
manifest = json.loads((P / "resources/gfx/nephthys/temple_v1/binding-manifest.json").read_text(encoding="utf-8"))

print("art_revision in lua:", "art_revision" in lua)
print("native_floor_layout in lua:", "native_floor_layout" in lua)
k = lua.find("native_floors")
print("--- native_floors block ---")
print(lua[k:k + 260])
k = lua.find("native_floor_layout")
print("--- native_floor_layout block ---")
print(lua[k - 20:k + 420])
print("--- keys present ---")
for key in manifest:
    print("%-36s %s" % (key, ('["%s"]' % key) in lua))
