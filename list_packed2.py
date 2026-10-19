import os
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed"
for dp, dn, fn in os.walk(root):
    for f in fn:
        print(os.path.join(dp,f))
