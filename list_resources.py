import os
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
for f in sorted(os.listdir(root)):
    print(f, os.path.getsize(os.path.join(root,f)))
