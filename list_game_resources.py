import os
base = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth"
for name in ["resources", "resources-dlc3", "mods"]:
    p = os.path.join(base, name)
    print("=" * 80)
    print(p, "exists:", os.path.isdir(p))
    if os.path.isdir(p):
        for e in sorted(os.listdir(p))[:60]:
            print("   ", e)
