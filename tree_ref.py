import os

base = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019"
for root, dirs, files in os.walk(base):
    depth = root[len(base):].count(os.sep)
    if depth > 3:
        dirs[:] = []
        continue
    print(" " * depth + "[" + os.path.basename(root) + "]")
    for f in sorted(files):
        p = os.path.join(root, f)
        print(" " * (depth + 1) + "%-60s %9d" % (f, os.path.getsize(p)))
