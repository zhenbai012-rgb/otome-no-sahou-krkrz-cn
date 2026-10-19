import os, shutil, struct

root = r"C:\Users\27828\Desktop\woork\isaac_rainmaker"

# remove probe folder and anything that is not a PNG
for dirpath, dirnames, filenames in os.walk(root, topdown=False):
    for f in filenames:
        p = os.path.join(dirpath, f)
        if not f.lower().endswith(".png"):
            os.remove(p)
            print("removed", p)
for dirpath, dirnames, filenames in os.walk(root, topdown=False):
    if "_probe" in dirpath:
        continue
    if not dirnames and not filenames:
        os.rmdir(dirpath)

print("\n--- remaining textures")
for dirpath, dirnames, filenames in os.walk(root):
    for f in sorted(filenames):
        p = os.path.join(dirpath, f)
        d = open(p, "rb").read()
        w, h = struct.unpack_from(">II", d, 16)
        print("%4dx%-4d %8d  %s" % (w, h, len(d), os.path.relpath(p, root)))
