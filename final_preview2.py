"""Corrected end-to-end preview: floor actors are rendered on a fixed 676x364 canvas.

Each native_floor_XX actor only covers a band of rows, so its own bounding box starts
at that band's y. Passing an explicit canvas keeps every band at its real position.
"""
import os
import sys
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
from render_binding import render  # noqa: E402

MOD = r"C:\Users\27828\Desktop\魔禁mod"
RES = os.path.join(MOD, "resources/gfx/nephthys/temple_v1")
BACK = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned")
ORIG = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx")
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"

ORIG_PATHS = {
    "walls": (os.path.join(ORIG, "backdrop/13_the burning basement.png"), (1322, 1190)),
    "door": (os.path.join(ORIG, "grid/door_01_burningbasement.png"), (1122, 1402)),
    "rocks": (os.path.join(ORIG, "grid/rocks_burningbasement.png"), (1254, 1254)),
}

WALL_CANVAS = (0, 0, 780, 468)
FLOOR_CANVAS = (0, 0, 676, 364)


def sheet_set(kind):
    out = {}
    for key, (path, size) in ORIG_PATHS.items():
        if kind == "original":
            out[key] = Image.open(path).convert("RGBA").resize(size, Image.NEAREST)
        else:
            base = RES if kind == "aligned" else BACK
            name = {"walls": "temple_walls_and_floor.png", "door": "temple_door_atlas.png",
                    "rocks": "temple_rocks_atlas.png"}[key]
            out[key] = Image.open(os.path.join(base, name)).convert("RGBA")
    return out


SETS = {k: sheet_set(k) for k in ("original", "v1_egypt", "aligned")}


def wall_of(k):
    s = SETS[k]["walls"]
    out = Image.new("RGBA", (780, 468), (0, 0, 0, 0))
    out.alpha_composite(render(os.path.join(RES, "native_wall.anm2"), "2x2", s, canvas=WALL_CANVAS))
    out.alpha_composite(render(os.path.join(RES, "native_wall_extra.anm2"), "2x2X", s, canvas=WALL_CANVAS))
    return out


def floor_of(k):
    s = SETS[k]["walls"]
    out = Image.new("RGBA", (676, 364), (0, 0, 0, 0))
    for i in range(12):
        p = os.path.join(RES, "native_floor_%02d.anm2" % i)
        out.alpha_composite(render(p, "Floor", s, canvas=FLOOR_CANVAS))
    return out


def door_of(k):
    return render(os.path.join(RES, "native_door.anm2"), "Closed", SETS[k]["door"], sheet_id="1")


def rock_of(k):
    return render(os.path.join(RES, "native_rock.anm2"), "normal", SETS[k]["rocks"], sheet_id="1")


walls = {k: wall_of(k) for k in SETS}
floors = {k: floor_of(k) for k in SETS}
doors = {k: door_of(k) for k in SETS}
rocks = {k: rock_of(k) for k in SETS}

for k in SETS:
    walls[k].save(os.path.join(OUT, "final_wall_%s.png" % k))
    floors[k].save(os.path.join(OUT, "final_floor_%s.png" % k))
    doors[k].save(os.path.join(OUT, "final_door_%s.png" % k))
    rocks[k].save(os.path.join(OUT, "final_rock_%s.png" % k))
    print("%-10s wall %s floor %s" % (k, walls[k].size, floors[k].size))

# ---- comparison sheet -----------------------------------------------------------
font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 20)
keys = ["original", "v1_egypt", "aligned"]
TITLES = {"original": "ORIGINAL (vanilla art, upscaled)",
          "v1_egypt": "V1 EGYPT ART (what was installed -> crops sample wrong content)",
          "aligned": "V3 ALIGNED PYRAMID (this fix)"}
PAD, LBL = 20, 28

W = 780 * 3 + PAD * 4
H = LBL + 468 + PAD + LBL + 364 + PAD + LBL + 4 * 33 * 2 + 120
sheet = Image.new("RGBA", (W, H), (24, 24, 28, 255))
d = ImageDraw.Draw(sheet)

y = 8
d.text((PAD, y), "walls: native_wall.anm2 2x2 + native_wall_extra.anm2 2x2X  ->  780x468", fill=(235, 235, 245), font=font)
y += LBL
for i, k in enumerate(keys):
    x = PAD + i * (780 + PAD)
    sheet.alpha_composite(walls[k], (x, y))
    d.text((x + 4, y + 4), TITLES[k], fill=(255, 255, 120), font=font)
y += 468 + PAD
d.text((PAD, y), "floor: 12 native_floor_XX.anm2, 742 bricks  ->  676x364", fill=(235, 235, 245), font=font)
y += LBL
for i, k in enumerate(keys):
    x = PAD + i * (780 + PAD)
    sheet.alpha_composite(floors[k], (x, y))
    d.text((x + 4, y + 4), TITLES[k], fill=(255, 255, 120), font=font)
y += 364 + PAD
d.text((PAD, y), "door Closed x2 (top) and rock normal x2 (bottom)", fill=(235, 235, 245), font=font)
y += LBL
for i, k in enumerate(keys):
    x = PAD + i * (780 + PAD)
    dd = doors[k].resize((doors[k].width * 2, doors[k].height * 2), Image.NEAREST)
    rr = rocks[k].resize((rocks[k].width * 2, rocks[k].height * 2), Image.NEAREST)
    sheet.alpha_composite(dd, (x, y))
    sheet.alpha_composite(rr, (x + 140, y))
    d.text((x + 4, y + 92), TITLES[k], fill=(255, 255, 120), font=font)
sheet.convert("RGB").save(os.path.join(OUT, "final_compare_all.png"))
print("saved final_compare_all.png", sheet.size)

# ---- in-game look --------------------------------------------------------------
def room(k):
    out = Image.new("RGBA", (780, 468), (0, 0, 0, 0))
    out.alpha_composite(floors[k], (52, 52))
    out.alpha_composite(rocks[k], (52 + 120, 52 + 150))
    out.alpha_composite(rocks[k], (52 + 430, 52 + 70))
    out.alpha_composite(doors[k], (52 + 318, 4))
    out.alpha_composite(walls[k])
    return out


SC = 2
imgs = {k: room(k).resize((780 * SC, 468 * SC), Image.NEAREST) for k in keys}
font2 = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 22)
LBL2 = 36
sheet2 = Image.new("RGB", (780 * SC, (468 * SC + LBL2) * 2 + 16), (22, 22, 26))
d2 = ImageDraw.Draw(sheet2)
d2.text((10, 6), "BEFORE (v1 Egypt art) - wall = flat gray bands, door = tan block, floor = water/plain",
        fill=(240, 130, 130), font=font2)
sheet2.paste(imgs["v1_egypt"].convert("RGB"), (0, LBL2))
d2.text((10, LBL2 + 468 * SC + 10), "AFTER (v3 aligned pyramid) - same crops, correct content, wall darker than floor",
        fill=(140, 230, 150), font=font2)
sheet2.paste(imgs["aligned"].convert("RGB"), (0, LBL2 + 468 * SC + LBL2 + 10))
sheet2.save(os.path.join(OUT, "ingame_look_before_after.png"))
print("saved ingame_look_before_after.png", sheet2.size)
