import os, sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)
packed = base + r"\resources\packed"

for fn in sorted(os.listdir(packed)):
    if not fn.endswith(".a"):
        continue
    try:
        a = isaac_unpack.Archive(os.path.join(packed, fn))
    except Exception as ex:
        print(fn, "ERR", ex)
        continue
    for e in a.entries:
        n = names.get(e.hash_a) or names.get(e.hash_b)
        if n and "rainmaker" in n:
            print("%-20s %7d  %s" % (fn, e.length, n))
