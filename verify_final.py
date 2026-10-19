"""Rock crop comparison (fixed layout) + numeric verification of the installed art."""
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFont

MOD = r"C:\Users\27828\Desktop\魔禁mod"
RES = os.path.join(MOD, "resources/gfx/nephthys/temple_v1")
BACK = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned")
ORIG = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx")
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"

rock_rects = [(11, 15, 157, 151), (174, 7, 171, 162), (349, 0, 167, 169)]
sets = {}
for kind in ("original", "v1_egypt", "aligned"):
    if kind == "original":
        r = Image.open(os.path.join(ORIG, "grid/rocks_burningbasement.png")).convert("RGBA").resize((1254, 1254), Image.NEAREST)
    else:
        base = RES if kind == "aligned" else BACK
        r = Image.open(os.path.join(base, "temple_rocks_atlas.png")).convert("RGBA")
    sets[kind] = r

font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 16)
SC = 2
W = 1700
H = 600
sheet = Image.new("RGB", (W, H), (26, 26, 30))
dr = ImageDraw.Draw(sheet)
y = 30
for kind in ("original", "v1_egypt", "aligned"):
    r = sets[kind]
    dr.text((14, y - 24), "%s  rocks" % kind, fill=(240, 240, 240), font=font)
    x = 14
    for i, (cx, cy, cw, ch) in enumerate(rock_rects):
        im = r.crop((cx, cy, cx + cw, cy + ch))
        im = im.resize((im.width * SC, im.height * SC), Image.NEAREST)
        sheet.paste(im.convert("RGB"), (x, y))
        dr.text((x + 2, y + 2), "rock%d" % (i + 1), fill=(255, 255, 0), font=font)
        x += im.width + 30
    y += 190
sheet.save(os.path.join(OUT, "final_rock_crops.png"))
print("saved final_rock_crops.png", sheet.size)

# ---------------- numeric verification ----------------
print("\n== alpha / luminance verification (native 1x) ==")
NAT = os.path.join(MOD, "assets/environment/egypt-temple-v1")
REBUILD = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx")

pairs = [
    ("temple_walls_and_floor.png", os.path.join(REBUILD, "backdrop/13_the burning basement.png")),
    ("temple_narrow_floor.png", os.path.join(REBUILD, "backdrop/13_the burning basement_nfloor.png")),
    ("temple_l_floor.png", os.path.join(REBUILD, "backdrop/13_lthe burning basementfloor.png")),
    ("temple_door_atlas.png", os.path.join(REBUILD, "grid/door_01_burningbasement.png")),
    ("temple_rocks_atlas.png", os.path.join(REBUILD, "grid/rocks_burningbasement.png")),
]

def stats(im):
    a = np.array(im, dtype=np.float32)
    rgb, al = a[..., :3], a[..., 3]
    L = 0.299 * rgb[..., 0] + 0.587 * rgb[..., 1] + 0.114 * rgb[..., 2]
    m = al > 0
    return al, L, m

print("%-32s %-8s %-9s %-9s %-9s %s" % ("file", "size", "alpha==", "opaque", "L mine", "L orig"))
for name, orig in pairs:
    mine = Image.open(os.path.join(NAT, name)).convert("RGBA")
    ref = Image.open(orig).convert("RGBA")
    am, Lm, mm = stats(mine)
    ao, Lo, mo = stats(ref)
    same_alpha = (am == ao).all() if am.shape == ao.shape else False
    print("%-32s %-8s %-9s %-4d/%-4d L=%6.2f  L=%6.2f  diff=%+.2f" % (
        name, "%dx%d" % mine.size, same_alpha,
        int((am > 0).sum()), int((ao > 0).sum()),
        Lm[mm].mean(), Lo[mo].mean(), Lm[mm].mean() - Lo[mo].mean()))

print("\n== region luminance (native, opaque pixels) ==")
mine = np.array(Image.open(os.path.join(NAT, "temple_walls_and_floor.png")).convert("RGBA"), dtype=np.float32)
ref = np.array(Image.open(os.path.join(REBUILD, "backdrop/13_the burning basement.png")).convert("RGBA"), dtype=np.float32)


def Lof(a):
    return 0.299 * a[..., 0] + 0.587 * a[..., 1] + 0.114 * a[..., 2]


for tag, (x0, y0, x1, y1) in {
    "wall band  (y14..52)": (14, 14, 468, 52),
    "floor      (y60..300)": (60, 60, 460, 300),
    "water band (y312..364)": (40, 312, 460, 364),
}.items():
    for label, arr in (("mine", mine), ("orig", ref)):
        sub = arr[y0:y1, x0:x1]
        lm = Lof(sub)
        m = sub[..., 3] > 0
        print("  %-24s %-5s L=%6.2f  opaque=%d" % (tag, label, lm[m].mean(), int(m.sum())))
