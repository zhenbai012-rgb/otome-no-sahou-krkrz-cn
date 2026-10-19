import os, hashlib

orig = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement"
rb = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\rebuild"

def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest()

pairs = [
    (os.path.join(orig, r"gfx\backdrop\13_the burning basement.png"), os.path.join(rb, "13_the burning basement.png")),
    (os.path.join(orig, r"gfx\backdrop\13_the burning basement.png"), os.path.join(rb, r"native\walls_and_floor.png") if os.path.exists(os.path.join(rb, r"native\walls_and_floor.png")) else None),
    (os.path.join(orig, r"gfx\backdrop\13_the burning basement_nfloor.png"), os.path.join(rb, r"native\nfloor.png")),
    (os.path.join(orig, r"gfx\backdrop\13_lthe burning basementfloor.png"), os.path.join(rb, r"native\lfloor.png")),
    (os.path.join(orig, r"gfx\grid\door_01_burningbasement.png"), os.path.join(rb, r"native\door.png")),
    (os.path.join(orig, r"gfx\grid\rocks_burningbasement.png"), os.path.join(rb, r"native\rocks.png")),
]
for a, b in pairs:
    if not b or not os.path.exists(b):
        print("MISSING", b); continue
    print("%-42s vs %-22s identical=%s" % (os.path.basename(a), os.path.relpath(b, rb), md5(a) == md5(b)))
