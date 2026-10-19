import os, hashlib, zipfile, struct

a = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement"
b = r"C:\Users\27828\Desktop\魔禁mod\dist\isaac-burning-basement-and-shared-textures-20261019\isaac_environment_textures\01_burning_basement"
z = r"C:\Users\27828\Desktop\魔禁mod\dist\isaac-burning-basement-and-shared-textures-20261019.zip"

def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest()

print("--- docs copy vs dist copy")
for dp, dn, fn in os.walk(a):
    for f in sorted(fn):
        pa = os.path.join(dp, f)
        rel = os.path.relpath(pa, a)
        pb = os.path.join(b, rel)
        same = os.path.isfile(pb) and md5(pa) == md5(pb)
        d = open(pa, "rb").read()
        w, h = struct.unpack_from(">II", d, 16)
        print("%-52s %4dx%-4d %8d  identical=%s" % (rel, w, h, len(d), same))

print("\n--- zip entries containing burning/basement")
with zipfile.ZipFile(z) as zf:
    names = [n for n in zf.namelist() if "burning" in n.lower()]
    for n in names:
        print("%8d  %s" % (zf.getinfo(n).file_size, n))
    print("total entries:", len(zf.namelist()))
