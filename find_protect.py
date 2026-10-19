import os, re
roots = [r"C:\Users\27828\Desktop\woork\isaac_rainmaker"]
for root in roots:
    for dp, dn, fn in os.walk(root):
        for f in fn:
            low = f.lower()
            if "protect" in low or "ring" in low or "circle" in low or "halo" in low:
                print(os.path.join(dp, f))
