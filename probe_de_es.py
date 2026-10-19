import sys, os
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)

cands = [
    "gfx/ui/boss/bossname_rainmaker.png",
    "resources/gfx/ui/boss/bossname_rainmaker.png",
    "resources.de/gfx/ui/boss/bossname_rainmaker.png",
    "resources.es/gfx/ui/boss/bossname_rainmaker.png",
]
for c in cands:
    print(c, "%08x %08x" % (isaac_unpack.hash_a(c), isaac_unpack.hash_b(c)))

for arch_name in ["repentance_de.a", "repentance_es.a"]:
    a = isaac_unpack.Archive(base + r"\resources\packed\\" + arch_name)
    print("---", arch_name, "mode", a.mode)
    for e in a.entries:
        data = a.read_entry(e)
        print("%08x %08x len=%d sig=%r head=%s" % (e.hash_a, e.hash_b, len(data), data[:8], data[:16].hex()))
        out = os.path.join(r"C:\Users\27828\Desktop\woork\isaac_rainmaker\_probe", arch_name + "_%08x%08x.bin" % (e.hash_a, e.hash_b))
        os.makedirs(os.path.dirname(out), exist_ok=True)
        open(out, "wb").write(data)
