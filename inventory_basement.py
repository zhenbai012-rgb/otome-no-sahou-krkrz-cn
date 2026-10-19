import os, struct, datetime

roots = [
    r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019",
    r"C:\Users\27828\Desktop\魔禁mod\dist\isaac-burning-basement-and-shared-textures-20261019",
]
for root in roots:
    print("=" * 100)
    print(root)
    n = 0
    for dp, dn, fn in os.walk(root):
        for f in sorted(fn):
            p = os.path.join(dp, f)
            rel = os.path.relpath(p, root)
            if f.lower().endswith(".png"):
                d = open(p, "rb").read()
                if d[:8] == b"\x89PNG\r\n\x1a\n":
                    w, h = struct.unpack_from(">II", d, 16)
                    dims = "%dx%d" % (w, h)
                else:
                    dims = "NOT-PNG"
                n += 1
                print("%-8s %8d  %s  %s" % (dims, len(d), datetime.datetime.fromtimestamp(os.path.getmtime(p)).strftime("%Y-%m-%d %H:%M"), rel))
            else:
                print("%-8s %8d  %s  %s" % ("-", len(open(p, "rb").read()), datetime.datetime.fromtimestamp(os.path.getmtime(p)).strftime("%Y-%m-%d %H:%M"), rel))
    print("PNG count:", n)
