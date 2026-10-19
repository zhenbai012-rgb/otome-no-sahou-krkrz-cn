"""Validate the regenerated Lua: parse it with Lua and compare against the manifest."""
import json
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
BACK = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"

new_lua = (MOD / "src/presentation/temple_assets.lua").read_text(encoding="utf-8")
old_lua = (BACK / "temple_assets.lua").read_text(encoding="utf-8")
print("new lua bytes:", len(new_lua.encode("utf-8")), " old lua bytes:", len(old_lua.encode("utf-8")))
print("new lua CRLF:", new_lua.count("\r\n"), " old lua CRLF:", old_lua.count("\r\n"))

try:
    from lupa.lua53 import LuaRuntime
except Exception as e:  # noqa: BLE001
    print("lupa unavailable:", e)
    raise SystemExit(0)

lua = LuaRuntime(unpack_returned_tuples=True)
is_table = lua.eval('function(v) return type(v)=="table" end')


def to_json(value):
    if not is_table(value):
        return value
    items = list(value.items())
    if items and all(isinstance(k, (int, float)) and k >= 1 and int(k) == k for k, _ in items):
        keys = sorted(int(k) for k, _ in items)
        assert keys == list(range(1, len(keys) + 1)), "sparse JSON array"
        return [to_json(value[k]) for k in keys]
    assert all(isinstance(k, str) for k, _ in items), "mixed JSON table"
    return {k: to_json(v) for k, v in items}


assets = lua.execute(new_lua, name="@temple_assets.lua")
doc = to_json(assets)
manifest = json.loads((MOD / "resources/gfx/nephthys/temple_v1/binding-manifest.json").read_text(encoding="utf-8"))

print("lua top-level keys:", len(doc))
print("lua keys == manifest keys (ignoring art_revision):",
      set(doc) == set(manifest) - {"art_revision"})
print("values equal:", doc == {k: v for k, v in manifest.items() if k != "art_revision"})

mismatch = []
body = {k: v for k, v in manifest.items() if k != "art_revision"}
for k in sorted(set(doc) | set(body)):
    if doc.get(k) != body.get(k):
        mismatch.append(k)
print("mismatching keys:", mismatch or "none")

print("floor layout in lua:", doc["native_floor_layout"]["source_crop"], doc["native_floor_layout"]["uniform_scale"])
print("native_floors count:", len(doc["native_floors"]))
print("wall anm2:", doc["native_wall_anm2"], "| extra:", doc["native_wall_extra_anm2"])
print("door anm2:", doc["native_door_anm2"], "| rock anm2:", doc["native_rock_anm2"])
print("source hashes:", json.dumps(doc["source_png_sha256"], indent=None))
