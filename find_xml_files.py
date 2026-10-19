import os, re
roots = [r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"]
for root in roots:
    for dp, dn, fn in os.walk(root):
        for f in fn:
            if f.lower() in ("entities2.xml", "players.xml", "items.xml", "costumes.xml"):
                print(os.path.join(dp, f))
