import os
root = r"C:\Users\27828\Desktop\魔禁mod"
for dp, dn, fn in os.walk(root):
    if any(x in dp for x in (".git", "node_modules", "dist", "docs")):
        continue
    for f in fn:
        low = f.lower()
        if low.endswith((".py", ".js", ".mjs")) and ("temple" in low or "bind" in low or "anm" in low or "art" in low):
            print(os.path.join(dp, f))
