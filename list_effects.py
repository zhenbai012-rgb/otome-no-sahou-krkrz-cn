import os
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources"
for dp, dn, fn in os.walk(root):
    for f in fn:
        low = f.lower()
        if low.endswith((".anm2", ".png")):
            if "effect" in dp.lower() or "effects" in dp.lower():
                print(os.path.join(dp,f))
