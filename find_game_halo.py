import os
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
hits=[]
for dp, dn, fn in os.walk(root):
    for f in fn:
        low=f.lower()
        if "halo" in low or "protect" in low or "circle" in low:
            hits.append(os.path.join(dp,f))
for h in hits[:200]:
    print(h)
print("count",len(hits))
