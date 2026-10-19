import os
p = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
print(os.path.exists(p))
if os.path.exists(p):
    for n in os.listdir(p):
        print(n)
    mods = os.path.join(p, "mods")
    if os.path.isdir(mods):
        print("MODS:")
        for n in os.listdir(mods):
            print(" ", n)
