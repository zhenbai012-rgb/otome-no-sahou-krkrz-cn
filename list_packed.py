import os
p = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed"
for name in sorted(os.listdir(p)):
    full = os.path.join(p, name)
    print("%12d  %s" % (os.path.getsize(full), name))
