import os
root = r"C:\Users\27828\Desktop\woork\isaac_rainmaker\resources\gfx"
for dp, dn, fn in os.walk(root):
    rel=os.path.relpath(dp,root)
    print(rel, len(fn))
    for f in fn[:20]:
        print("   ",f)
