import zipfile
from pathlib import Path

p = Path(r"C:\Users\27828\Desktop\魔禁mod\dist\egypt-temple-environment-textures-v2-native.zip")
print(p, p.exists(), p.stat().st_size if p.exists() else "-")
if p.exists():
    with zipfile.ZipFile(p) as z:
        for n in z.namelist():
            print("   %-60s %8d" % (n, z.getinfo(n).file_size))
