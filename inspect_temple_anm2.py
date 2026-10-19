import os, re
p = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"
print(os.listdir(p))
for f in sorted(os.listdir(p)):
    if f.endswith(".anm2"):
        print("=" * 90)
        print(f)
        txt = open(os.path.join(p, f), encoding="utf-8", errors="ignore").read()
        # print spritesheet paths
        for m in re.finditer(r'<Spritesheet[^>]*>', txt):
            print("  ", m.group(0))
        # print layers with their spritesheet + positions
        for m in re.finditer(r'<Layer[^>]*>', txt):
            print("  ", m.group(0))
        print("  size:", len(txt))
