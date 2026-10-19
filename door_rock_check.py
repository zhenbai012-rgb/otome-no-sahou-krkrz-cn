"""Raw-crop check for door leaves/frame and the three rock variants."""
import os
from PIL import Image, ImageDraw, ImageFont

MOD = r"C:\Users\27828\Desktop\魔禁mod"
RES = os.path.join(MOD, "resources/gfx/nephthys/temple_v1")
BACK = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned")
ORIG = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx")
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"

sets = {}
for kind in ("original", "v1_egypt", "aligned"):
    if kind == "original":
        d = Image.open(os.path.join(ORIG, "grid/door_01_burningbasement.png")).convert("RGBA").resize((1122, 1402), Image.NEAREST)
        r = Image.open(os.path.join(ORIG, "grid/rocks_burningbasement.png")).convert("RGBA").resize((1254, 1254), Image.NEAREST)
    else:
        base = RES if kind == "aligned" else BACK
        d = Image.open(os.path.join(base, "temple_door_atlas.png")).convert("RGBA")
        r = Image.open(os.path.join(base, "temple_rocks_atlas.png")).convert("RGBA")
    sets[kind] = (d, r)

door_rects = {"frame": (46, 40, 355, 240), "left": (134, 356, 100, 177), "right": (568, 356, 100, 178),
              "broken_frame": (48, 611, 353, 229), "broken_right": (945, 650, 113, 176)}
rock_rects = [(11, 15, 157, 151), (174, 7, 171, 162), (349, 0, 167, 169)]

font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 16)
SC = 2
W = 2200
H = 1100
sheet = Image.new("RGB", (W, H), (26, 26, 30))
dr = ImageDraw.Draw(sheet)
y = 30
for kind in ("original", "v1_egypt", "aligned"):
    d, r = sets[kind]
    dr.text((14, y - 24), "%s  door" % kind, fill=(240, 240, 240), font=font)
    x = 14
    for name, (cx, cy, cw, ch) in door_rects.items():
        im = d.crop((cx, cy, cx + cw, cy + ch))
        im = im.resize((im.width * SC, im.height * SC), Image.NEAREST)
        sheet.paste(im.convert("RGB"), (x, y))
        dr.text((x + 2, y + 2), name, fill=(255, 255, 0), font=font)
        x += im.width + 12
    y += 300

y += 20
for kind in ("original", "v1_egypt", "aligned"):
    d, r = sets[kind]
    dr.text((14, y - 24), "%s  rocks" % kind, fill=(240, 240, 240), font=font)
    x = 14
    for i, (cx, cy, cw, ch) in enumerate(rock_rects):
        im = r.crop((cx, cy, cx + cw, cy + ch))
        im = im.resize((im.width * SC, im.height * SC), Image.NEAREST)
        sheet.paste(im.convert("RGB"), (x, y))
        dr.text((x + 2, y + 2), "rock%d" % (i + 1), fill=(255, 255, 0), font=font)
        x += im.width + 30
    y += 340
sheet.save(os.path.join(OUT, "final_door_rock_crops.png"))
print("saved", sheet.size)
