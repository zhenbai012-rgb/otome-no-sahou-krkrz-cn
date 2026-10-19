"""Zoom the door area: render Closed with both the vanilla fallback layer and the temple layer."""
import os
import sys
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
from render_binding import render  # noqa: E402

MOD = r"C:\Users\27828\Desktop\魔禁mod"
RES = os.path.join(MOD, "resources/gfx/nephthys/temple_v1")
BACK = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned")
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
ORIG = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx")

CANVAS = (-32, -32, 96, 80)   # a bit of context around the 64x48 door cell


def door_imgs(kind, anim="Closed"):
    if kind == "original":
        dc = "grid/door_01_burningbasement.png"
        d = Image.open(os.path.join(ORIG, dc)).convert("RGBA").resize((1122, 1402), Image.NEAREST)
        base = Image.open(os.path.join(ORIG, "grid/door_01_burningbasement.png")).convert("RGBA")
    else:
        p = RES if kind == "aligned" else BACK
        d = Image.open(os.path.join(p, "temple_door_atlas.png")).convert("RGBA")
        base = Image.new("RGBA", (192, 240), (0, 0, 0, 0))
    frames = {}
    for sid, sheet in (("0", d if kind == "original" else None), ("1", d)):
        if sheet is None:
            continue
        try:
            frames[sid] = render(os.path.join(RES, "native_door.anm2"), anim, sheet, sheet_id=sid, canvas=CANVAS)
        except Exception as e:  # noqa: BLE001
            print("  sheet", sid, "failed:", e)
    return frames


font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 18)
rows = []
for kind in ("original", "v1_egypt", "aligned"):
    f = door_imgs(kind)
    print(kind, {k: v.size for k, v in f.items()})
    comp = Image.new("RGBA", (CANVAS[2] - CANVAS[0], CANVAS[3] - CANVAS[1]), (24, 24, 28, 255))
    for sid in sorted(f):
        comp.alpha_composite(f[sid])
    rows.append((kind, comp))

SC = 4
W = len(rows) * (rows[0][1].width * SC + 20) + 20
H = rows[0][1].height * SC + 60
sheet = Image.new("RGB", (W, H), (24, 24, 28))
d = ImageDraw.Draw(sheet)
x = 20
for kind, im in rows:
    big = im.resize((im.width * SC, im.height * SC), Image.NEAREST)
    sheet.paste(big.convert("RGB"), (x, 40))
    d.text((x, 10), kind, fill=(255, 255, 120), font=font)
    x += big.width + 20
sheet.save(os.path.join(OUT, "door_closed_zoom.png"))
print("saved door_closed_zoom.png", sheet.size)
