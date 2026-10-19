import os
from PIL import Image

for d in [r"C:\Users\27828\Desktop\woork\pyramid_aligned",
          r"C:\Users\27828\Desktop\woork\pyramid_aligned\native",
          r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source",
          r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview",
          r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"]:
    print("==", d)
    if not os.path.isdir(d):
        print("  MISSING")
        continue
    for n in sorted(os.listdir(d)):
        p = os.path.join(d, n)
        if os.path.isfile(p):
            extra = ""
            if n.lower().endswith(".png"):
                try:
                    extra = " %s" % (Image.open(p).size,)
                except Exception as e:
                    extra = " ERR"
            print("  %-40s %9d%s" % (n, os.path.getsize(p), extra))
