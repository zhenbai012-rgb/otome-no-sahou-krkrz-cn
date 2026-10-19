import os, sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)
out = r"C:\Users\27828\Desktop\woork\ref_backdrops"
os.makedirs(out, exist_ok=True)

want = ["01_basement", "02_cellar", "03_caves", "13_the burning basement"]
found = set()
for arch_name in ["graphics.a", "afterbirthp.a", "repentance.a"]:
    a = isaac_unpack.Archive(base + r"\resources\packed\\" + arch_name)
    for e in a.entries:
        n = names.get(e.hash_a) or names.get(e.hash_b)
        if not n or not n.startswith("resources/gfx/backdrop/"):
            continue
        base_name = os.path.basename(n)
        if base_name not in [w + ".png" for w in want]:
            continue
        if n in found:
            continue
        try:
            data = a.read_entry(e)
        except Exception as ex:
            print("ERR", n, ex)
            continue
        if data[:8] != b"\x89PNG\r\n\x1a\n":
            continue
        found.add(n)
        dest = os.path.join(out, base_name)
        open(dest, "wb").write(data)
        print("%-20s %8d  %s" % (arch_name, len(data), n))
print("done", len(found))
