import sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)
a = isaac_unpack.Archive(base + r"\resources\packed\afterbirthp.a")
for e in a.entries:
    n = names.get(e.hash_a) or names.get(e.hash_b)
    if n and "gfx/ui/boss" in n:
        print(n, e.length)
