import os, re, struct
from PIL import Image

p = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"
for f in ["temple_walls_and_floor.png", "temple_door_atlas.png", "temple_rocks_atlas.png",
          "native_door_fallback.png", "native_rock_fallback.png"]:
    fp = os.path.join(p, f)
    im = Image.open(fp)
    print("%-30s %s  %s" % (f, im.size, im.mode))

print()
for f in sorted(os.listdir(p)):
    if f.endswith(".anm2"):
        txt = open(os.path.join(p, f), encoding="utf-8", errors="ignore").read()
        sheets = re.findall(r'<Spritesheet[^>]*/>', txt)
        print("%-24s %6d bytes  %s" % (f, len(txt), " | ".join(sheets)))
