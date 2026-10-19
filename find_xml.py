import os, re
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
for dp, dn, fn in os.walk(root):
    for f in fn:
        if f.lower() in ("costumes.xml","players.xml","items.xml","entities2.xml"):
            print(os.path.join(dp,f))
