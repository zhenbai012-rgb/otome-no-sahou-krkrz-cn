"""Render the actual in-game look: wall frame + tiled floor + door + rock, before (v1) vs after (aligned).

The wall actor draws the room interior as a 676x364 hole at (52,52) inside a 780x468
frame, so compositing floor -> wall reproduces what the engine puts on screen.
"""
import os
import sys
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, r"C:\Users\27828\Desktop\woork")
from render_binding import render  # noqa: E402

MOD = r"C:\Users\27828\Desktop\魔禁mod"
RES = os.path.join(MOD, "resources/gfx/nephthys/temple_v1")
BACK = os.path.join(MOD, "docs/asset-reference/isaac-environment-textures-20261019/backup_v2_before_aligned")
OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"


def sheets(kind):
    base = RES if kind == "aligned" else BACK
    return {
        "walls": Image.open(os.path.join(base, "temple_walls_and_floor.png")).convert("RGBA"),
        "door": Image.open(os.path.join(base, "temple_door_atlas.png")).convert("RGBA"),
        "rocks": Image.open(os.path.join(base, "temple_rocks_atlas.png")).convert("RGBA"),
    }


def room(kind):
    s = sheets(kind)
    wall = Image.new("RGBA", (780, 468), (0, 0, 0, 0))
    wall.alpha_composite(render(os.path.join(RES, "native_wall.anm2"), "2x2", s["walls"]))
    wall.alpha_composite(render(os.path.join(RES, "native_wall_extra.anm2"), "2x2X", s["walls"]))

    floor = Image.new("RGBA", (676, 364), (0, 0, 0, 0))
    for i in range(12):
        floor.alpha_composite(render(os.path.join(RES, "native_floor_%02d.anm2" % i), "Floor", s["walls"]))

    door = render(os.path.join(RES, "native_door.anm2"), "Closed", s["door"], sheet_id="1")
    rock = render(os.path.join(RES, "native_rock.anm2"), "normal", s["rocks"], sheet_id="1")

    out = Image.new("RGBA", (780, 468), (0, 0, 0, 0))
    out.alpha_composite(floor, (52, 52))
    out.alpha_composite(rock, (52 + 120, 52 + 150))
    out.alpha_composite(rock, (52 + 420, 52 + 60))
    out.alpha_composite(door, (52 + 318, 6))
    out.alpha_composite(wall)
    return out


before = room("v1_egypt")
after = room("aligned")

SC = 2
before = before.resize((before.width * SC, before.height * SC), Image.NEAREST)
after = after.resize((after.width * SC, after.height * SC), Image.NEAREST)

font = ImageFont.truetype("C:/Windows/Fonts/consola.ttf", 22)
LABEL = 40
sheet = Image.new("RGB", (before.width, before.height * 2 + LABEL * 2 + 30), (22, 22, 26))
d = ImageDraw.Draw(sheet)
d.text((10, 8), "BEFORE  (v1 Egypt art: wall = flat gray, door = tan block, floor tile = water)", fill=(240, 120, 120), font=font)
sheet.paste(before.convert("RGB"), (0, LABEL))
d.text((10, LABEL + before.height + 10), "AFTER  (v3 aligned pyramid: wall/door/rock/floor all sample the right content)", fill=(140, 230, 150), font=font)
sheet.paste(after.convert("RGB"), (0, LABEL + before.height + LABEL + 10))
sheet = sheet.resize((sheet.width * 2 // 2, sheet.height * 2 // 2), Image.LANCZOS)
sheet.save(os.path.join(OUT, "ingame_look_before_after.png"))
print("saved", sheet.size)
