import sys, os
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
from isaac_unpack import Archive, load_names

outdir = r"C:\Users\27828\Desktop\woork\costume_extract"
filelist = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt"
names = load_names(filelist)
for arch_name in ["repentance.a", "afterbirthp.a", "afterbirth.a", "rebirth.a"]:
    archive = os.path.join(r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed", arch_name)
    if not os.path.exists(archive):
        print("skip", arch_name)
        continue
    arch = Archive(archive)
    for e in arch.entries:
        name = names.get(e.hash_a) or names.get(e.hash_b)
        if not name:
            continue
        low = name.lower()
        if low.endswith("costumes.xml") or "costume" in low and low.endswith(".xml"):
            data = arch.read_entry(e)
            dest = os.path.join(outdir, arch_name.replace(".a", ""), name.replace("/", os.sep))
            os.makedirs(os.path.dirname(dest), exist_ok=True)
            with open(dest, "wb") as f:
                f.write(data)
            print("wrote", arch_name, name, len(data))
print("done")
