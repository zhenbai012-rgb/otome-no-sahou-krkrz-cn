import os

roots = [r"C:\Users\27828\Desktop", r"C:\Users\27828\Documents", r"C:\Users\27828\Downloads",
         r"C:\Users\27828\AppData\Local\Temp"]
needles = ["burning basement", "burningbasement", "13_the burning"]
skip = {"node_modules", ".git", "AppData"}
for root in roots:
    if not os.path.isdir(root):
        continue
    for dp, dn, fn in os.walk(root):
        dn[:] = [d for d in dn if d not in skip and not d.startswith(".")]
        for f in fn:
            low = f.lower()
            if any(n in low for n in needles):
                p = os.path.join(dp, f)
                try:
                    sz = os.path.getsize(p)
                except OSError:
                    sz = -1
                print("%9d  %s" % (sz, p))
