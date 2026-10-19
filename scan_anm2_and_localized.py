import os, re, sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)

anm = open(r"C:\Users\27828\Desktop\woork\isaac_rainmaker\resources\gfx\902.000_rainmaker.anm2", "rb").read().decode("utf-8", "ignore")
print("--- spritesheets referenced by 902.000_rainmaker.anm2")
for m in re.finditer(r'Path="([^"]+)"', anm):
    print(" ", m.group(1))

targets = {
    "resources.de/gfx/ui/boss/bossname_rainmaker.png": None,
    "resources.es/gfx/ui/boss/bossname_rainmaker.png": None,
}
for t in targets:
    targets[t] = (isaac_unpack.hash_a(t), isaac_unpack.hash_b(t))
print("--- scanning all archives for de/es bossname")
packed = base + r"\resources\packed"
for fn in sorted(os.listdir(packed)):
    if not fn.endswith(".a"):
        continue
    try:
        a = isaac_unpack.Archive(os.path.join(packed, fn))
    except Exception as ex:
        print(fn, "ERR", ex); continue
    for e in a.entries:
        n = names.get(e.hash_a) or names.get(e.hash_b)
        if n and ("bossname" in n and "rainmaker" in n):
            print(fn, n, e.length)
        for t, (ha, hb) in targets.items():
            if (e.hash_a, e.hash_b) == (ha, hb):
                print("MATCH", fn, t, e.length)
