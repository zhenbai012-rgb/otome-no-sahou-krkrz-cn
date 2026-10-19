from pathlib import Path

MOD = Path(r"C:\Users\27828\Desktop\魔禁mod")
BACK = MOD / "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned"
new = (MOD / "src/presentation/temple_assets.lua").read_bytes()
old = (BACK / "temple_assets.lua").read_bytes()
print("new:", len(new), "CRLF:", new.count(b"\r\n"), "LF:", new.count(b"\n"))
print("old:", len(old), "CRLF:", old.count(b"\r\n"), "LF:", old.count(b"\n"))
print("new head:", new[:90])
print("old head:", old[:90])
print("new tail:", new[-60:])
print("old tail:", old[-60:])
