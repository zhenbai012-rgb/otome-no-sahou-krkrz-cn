import os
import sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)
outdir = r"C:\Users\27828\Desktop\woork\isaac_rainmaker"

archives = ["afterbirthp.a", "repentance_fr.a", "repentance_jp.a",
            "repentance_kr.a", "repentance_ru.a", "repentance_zh.a",
            "repentance_de.a", "repentance_es.a",
            "afterbirthp_jp.a", "afterbirthp_kr.a"]

total = 0
for arch_name in archives:
    a = isaac_unpack.Archive(base + r"\resources\packed\\" + arch_name)
    for e in a.entries:
        n = names.get(e.hash_a) or names.get(e.hash_b)
        if not n or "rainmaker" not in n:
            continue
        data = a.read_entry(e)
        rel = n.replace("/", os.sep)
        dest = os.path.join(outdir, rel)
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        with open(dest, "wb") as f:
            f.write(data)
        print("%-20s %7d  %s" % (arch_name, len(data), rel))
        total += 1
print("total", total)
