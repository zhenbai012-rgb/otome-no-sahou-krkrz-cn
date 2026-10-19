import os
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
for dp,dn,fn in os.walk(root):
    for f in fn:
        p=os.path.join(dp,f)
        print(p, os.path.getsize(p))
