import sys, os
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack as iu

outdir = r"C:\Users\27828\Desktop\woork\halo_extract"
names = iu.load_names(r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt")
for arch_name in ["repentance.a","afterbirthp.a","graphics.a"]:
    arch_path = os.path.join(r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed", arch_name)
    arch = iu.Archive(arch_path)
    count=0
    for e in arch.entries:
        name = names.get(e.hash_a) or names.get(e.hash_b)
        if name and ("1000.123_halo" in name or "static_halo" in name or "halo.anm2" in name):
            data = arch.read_entry(e)
            dest = os.path.join(outdir, name.replace("/", os.sep))
            os.makedirs(os.path.dirname(dest), exist_ok=True)
            with open(dest, "wb") as f: f.write(data)
            print("wrote", arch_name, name, len(data)); count+=1
    print(arch_name, "count", count)
print("done")
