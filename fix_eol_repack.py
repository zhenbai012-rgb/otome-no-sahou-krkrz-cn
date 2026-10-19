"""Rewrite temple_assets.lua with LF endings (match the original file convention) and re-zip."""
import shutil
import zipfile
from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
LUA = MOD / "src/presentation/temple_assets.lua"
raw = LUA.read_bytes().replace(b"\r\n", b"\n")
LUA.write_bytes(raw)
print("temple_assets.lua:", len(raw), "bytes, CRLF:", raw.count(b"\r\n"))

DIST = MOD / "dist"
STAGE = DIST / "egypt_temple_environment_v3_aligned"
ZIP = DIST / "egypt-temple-environment-textures-v3-aligned.zip"
shutil.copy2(LUA, STAGE / "manifest/temple_assets.lua")

with zipfile.ZipFile(ZIP, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for p in sorted(STAGE.rglob("*")):
        if p.is_file():
            z.write(p, p.relative_to(DIST))
print("zip:", ZIP.stat().st_size)
with zipfile.ZipFile(ZIP) as z:
    info = z.getinfo("egypt_temple_environment_v3_aligned/manifest/temple_assets.lua")
    data = z.read(info)
    print("lua in zip:", info.file_size, "bytes, CRLF:", data.count(b"\r\n"))
