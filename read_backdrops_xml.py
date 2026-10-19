import os, re
base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
for name in ["backdrops.xml", "fxlayers.xml"]:
    p = os.path.join(base, name)
    print("=" * 90)
    print(p, os.path.isfile(p))
    if os.path.isfile(p):
        txt = open(p, encoding="utf-8", errors="ignore").read()
        if name == "backdrops.xml":
            for m in re.finditer(r'<backdrop[^>]*>', txt):
                print(m.group(0))
        else:
            print(txt[:3000])
