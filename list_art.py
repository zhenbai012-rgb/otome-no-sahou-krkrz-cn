import os
p = r"C:\Users\27828\Desktop\魔禁mod\docs\art"
for dp, dn, fn in os.walk(p):
    rel = os.path.relpath(dp, p)
    print("[DIR]", rel)
    for f in sorted(fn):
        print("   %9d  %s" % (os.path.getsize(os.path.join(dp, f)), f))
