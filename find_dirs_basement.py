import os

roots = [r"C:\Users\27828\Desktop", r"C:\Users\27828\Documents", r"C:\Users\27828\AppData\Local\Temp", r"C:\Users\27828\OneDrive"]
needles = ["燃烧", "basement", "backdrop", "environment", "环境", "贴图"]
skip = {"node_modules", ".git"}
for root in roots:
    if not os.path.isdir(root):
        continue
    for dp, dn, fn in os.walk(root):
        dn[:] = [d for d in dn if d not in skip and not d.startswith(".")]
        for d in dn:
            low = d.lower()
            if any(n.lower() in low for n in needles):
                p = os.path.join(dp, d)
                n = sum(len(f) for _, _, f in os.walk(p))
                print("DIR  %5d files  %s" % (n, p))
