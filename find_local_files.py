import os
base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
for root, dirs, files in os.walk(base):
    for f in files:
        if "rainmaker" in f.lower() or "902" in f.lower():
            p = os.path.join(root, f)
            print(os.path.getsize(p), p)
