import sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
import isaac_unpack

base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
fl = base + r"\tools\ResourceExtractor\filelist.txt"
names = isaac_unpack.load_names(fl)
for arch_name in ["repentance_de.a", "repentance_es.a", "repentance_fr.a",
                  "repentance_jp.a", "repentance_kr.a", "repentance_ru.a",
                  "repentance_zh.a", "afterbirthp_jp.a", "afterbirthp_kr.a"]:
    a = isaac_unpack.Archive(base + r"\resources\packed\\" + arch_name)
    hits = []
    for e in a.entries:
        n = names.get(e.hash_a) or names.get(e.hash_b)
        if n and "rainmaker" in n:
            hits.append((n, e.length))
    print(arch_name, "mode", a.mode, "entries", len(a.entries), "hits", hits)
