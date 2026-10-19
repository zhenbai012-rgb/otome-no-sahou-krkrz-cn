import os, re
root = r"C:\Users\27828\Desktop\woork\halo_extract\resources\gfx"
for f in sorted(os.listdir(root)):
    if f.startswith("1000.123"):
        s = open(os.path.join(root,f), encoding="utf-8", errors="ignore").read()
        print("\n===", f)
        for m in re.finditer(r'Spritesheet Path="([^"]+)"', s): print(" sheet:", m.group(1))
        for m in re.finditer(r'Animation Name="([^"]+)"', s): print(" anim:", m.group(1))
        for m in re.finditer(r'AlphaTint="(\d+)"', s): pass
