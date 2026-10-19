"""End-to-end verification and preview for the aligned temple textures.

Renders wall (+extra), floor, door and rock exactly as the installed .anm2 crop
them, for three sheet sets:
    original  - the vanilla Burning Basement PNGs upscaled to the binding size
    v1_egypt  - the art that was installed before this fix
    aligned   - the newly installed pixel-aligned art
"""
import os
import numpy as np
from PIL import Image

MOD = r"C:\Users\27828\Desktop\魔禁mod"
RES = os.path.join(MOD, "resources/gfx/nephthys/temple_v1")
BACK = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned")
ORIG = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/01_burning_basement/gfx")
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
os.makedirs(OUT, exist_ok=True)

import sys
sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
from render_binding import render  # noqa: E402

ORIG_PATHS = {
    "temple_walls_and_floor.png": (os.path.join(ORIG, "backdrop/13_the burning basement.png"), (1322, 1190)),
    "temple_door_atlas.png": (os.path.join(ORIG, "grid/door_01_burningbasement.png"), (1122, 1402)),
    "temple_rocks_atlas.png": (os.path.join(ORIG, "grid/rocks_burningbasement.png"), (1254, 1254)),
}


def sheet_set(kind):
    out = {}
    for name, (path, size) in ORIG_PATHS.items():
        im = Image.open(path).convert("RGBA")
        out[name] = im.resize(size, Image.NEAREST) if kind == "original" else Image.open(
            os.path.join(RES if kind == "aligned" else BACK, name)).convert("RGBA")
    return out


SETS = {k: sheet_set(k) for k in ("original", "v1_egypt", "aligned")}

wall_main = {k: render(os.path.join(RES, "native_wall.anm2"), "2x2", s["temple_walls_and_floor.png"])
             for k, s in SETS.items()}
wall_extra = {k: render(os.path.join(RES, "native_wall_extra.anm2"), "2x2X", s["temple_walls_and_floor.png"])
              for k, s in SETS.items()}
floor00 = {k: render(os.path.join(RES, "native_floor_00.anm2"), "Floor", s["temple_walls_and_floor.png"])
           for k, s in SETS.items()}

# a whole 2x2 floor: stack the 12 floor actors
def full_floor(k):
    out = Image.new("RGBA", (676, 364), (0, 0, 0, 0))
    for i in range(12):
        p = os.path.join(RES, "native_floor_%02d.anm2" % i)
        piece = render(p, "Floor", SETS[k]["temple_walls_and_floor.png"])
        out.alpha_composite(piece)
    return out


floors = {k: full_floor(k) for k in SETS}
door = {k: render(os.path.join(RES, "native_door.anm2"), "Closed", s["temple_door_atlas.png"], sheet_id="1")
        for k, s in SETS.items()}
rock = {k: render(os.path.join(RES, "native_rock.anm2"), "normal", s["temple_rocks_atlas.png"], sheet_id="1")
        for k, s in SETS.items()}

def compose_wall(k):
    a, b = wall_main[k], wall_extra[k]
    W = max(a.width, b.width)
    H = max(a.height, b.height)
    out = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    out.alpha_composite(a)
    out.alpha_composite(b)
    return out


for k in SETS:
    wall = compose_wall(k)
    wall.save(os.path.join(OUT, "final_wall_%s.png" % k))
    floors[k].save(os.path.join(OUT, "final_floor_%s.png" % k))
    door[k].save(os.path.join(OUT, "final_door_%s.png" % k))
    rock[k].save(os.path.join(OUT, "final_rock_%s.png" % k))
    print("%-10s wall %s floor %s door %s rock %s" % (k, wall.size, floors[k].size, door[k].size, rock[k].size))

# ---- labelled comparison sheet -------------------------------------------------
from PIL import ImageDraw
from PIL import ImageFont

try:
    font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 20)
except Exception:
    font = ImageFont.load_default()

BG = (26, 26, 30, 255)
PAD = 24
LABEL_H = 30
keys = ["original", "v1_egypt", "aligned"]
labels = {"original": "ORIGINAL (vanilla art, upscaled)",
          "v1_egypt": "V1 EGYPT ART (what was installed)",
          "aligned": "ALIGNED PYRAMID (this fix)"}

wall = {k: compose_wall(k) for k in keys}
rowh = max(wall[k].height for k in keys) + LABEL_H
W = max(sum(floors[k].width for k in keys) + PAD * (len(keys) + 1),
        sum(wall[k].width for k in keys) + PAD * (len(keys) + 1))
H = rowh * 2 + max(floors[keys[0]].height, 364) + 640 + PAD * 4 + 360
sheet = Image.new("RGBA", (W, H), BG)
d = ImageDraw.Draw(sheet)
y = PAD
xx = PAD
d.text((PAD, 4), "walls (native_wall + native_wall_extra, 780x468)", fill=(230, 230, 240), font=font)
y = PAD + 26
for k in keys:
    sheet.alpha_composite(wall[k], (xx, y))
    xx += wall[k].width + PAD
y += rowh
xx = PAD
d.text((PAD, y - 26), "floor (742 bricks, 676x364)", fill=(230, 230, 240), font=font)
for k in keys:
    sheet.alpha_composite(floors[k], (xx, y))
    xx += floors[k].width + PAD
y += max(floors[k].height for k in keys) + PAD

# door / rock rows at 4x
xx = PAD
for k in keys:
    d.text((xx, y - 26), "door Closed x4  |  rock normal x4  [%s]" % labels[k], fill=(230, 230, 240), font=font)
    dd = door[k].resize((door[k].width * 4, door[k].height * 4), Image.NEAREST)
    rr = rock[k].resize((rock[k].width * 4, rock[k].height * 4), Image.NEAREST)
    sheet.alpha_composite(dd, (xx, y))
    sheet.alpha_composite(rr, (xx + dd.width + 20, y))
    xx += 620
sheet.convert("RGB").save(os.path.join(OUT, "final_compare_all.png"))
print("saved final_compare_all.png", sheet.size)
