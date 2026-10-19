"""Minimal ANM2 frame renderer for the temple wall / floor bindings.

Renders one animation of an .anm2 using a chosen spritesheet image, so the
crop binding can be inspected without launching the game.
"""
import os
import math
import xml.etree.ElementTree as ET
import numpy as np
from PIL import Image

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"


def render(anm2_path, anim_name, sheet, sheet_id="0", canvas=None):
    root = ET.parse(anm2_path).getroot()
    sheets = {s.get("Id"): s.get("Path") for s in root.findall("./Content/Spritesheets/Spritesheet")}
    layer_sheet = {l.get("Id"): l.get("SpritesheetId") for l in root.findall("./Content/Layers/Layer")}
    anim = root.find("./Animations/Animation[@Name='%s']" % anim_name)
    assert anim is not None, anim_name
    frames = []
    for track in anim.findall("./LayerAnimations/LayerAnimation"):
        fr = track.find("Frame")
        if fr is None or fr.get("Visible", "true").lower() in ("false", "0"):
            continue
        if float(fr.get("AlphaTint", 255)) <= 0:
            continue
        sid = fr.get("SpritesheetId") or layer_sheet.get(track.get("LayerId"), "0")
        if str(sid) != str(sheet_id):
            continue
        frames.append(fr)

    if canvas is None:
        minx = miny = 1e9
        maxx = maxy = -1e9
        for fr in frames:
            xs = float(fr.get("XScale", 100)) / 100
            ys = float(fr.get("YScale", 100)) / 100
            w = float(fr.get("Width"))
            h = float(fr.get("Height"))
            px = float(fr.get("XPivot", 0))
            py = float(fr.get("YPivot", 0))
            x = float(fr.get("XPosition", 0))
            y = float(fr.get("YPosition", 0))
            for u, v in ((0, 0), (w, 0), (0, h), (w, h)):
                minx = min(minx, x + (u - px) * xs)
                miny = min(miny, y + (v - py) * ys)
                maxx = max(maxx, x + (u - px) * xs)
                maxy = max(maxy, y + (v - py) * ys)
        canvas = (int(math.floor(minx)), int(math.floor(miny)), int(math.ceil(maxx)), int(math.ceil(maxy)))

    x0, y0, x1, y1 = canvas
    out = Image.new("RGBA", (x1 - x0, y1 - y0), (0, 0, 0, 0))
    for fr in frames:
        xs = float(fr.get("XScale", 100)) / 100
        ys = float(fr.get("YScale", 100)) / 100
        w = int(fr.get("Width"))
        h = int(fr.get("Height"))
        cx = int(fr.get("XCrop"))
        cy = int(fr.get("YCrop"))
        px = float(fr.get("XPivot", 0))
        py = float(fr.get("YPivot", 0))
        x = float(fr.get("XPosition", 0)) - x0
        y = float(fr.get("YPosition", 0)) - y0
        part = sheet.crop((cx, cy, cx + w, cy + h))
        if xs < 0:
            part = part.transpose(Image.FLIP_LEFT_RIGHT)
        if ys < 0:
            part = part.transpose(Image.FLIP_TOP_BOTTOM)
        dw = max(1, int(round(w * abs(xs))))
        dh = max(1, int(round(h * abs(ys))))
        part = part.resize((dw, dh), Image.NEAREST)
        # signed pivot offset -> bbox left/top
        left = x - min(px * xs, (w - px) * xs) if xs >= 0 else x - max(px * xs, (w - px) * xs)
        top = y - min(py * ys, (h - py) * ys) if ys >= 0 else y - max(py * ys, (h - py) * ys)
        left = int(round(x - (px * xs if xs >= 0 else (w - px) * xs)))
        top = int(round(y - (py * ys if ys >= 0 else (h - py) * ys)))
        out.alpha_composite(part, (left, top))
    return out


if __name__ == "__main__":
    ORIG = r"C:\Users\27828\Desktop\魔禁mod\docs\asset-reference\isaac-environment-textures-20261019\01_burning_basement\gfx\backdrop\13_the burning basement.png"
    ALIGNED = r"C:\Users\27828\Desktop\woork\pyramid_aligned\binding_source\temple_walls_and_floor.png"
    V1 = os.path.join(P, "temple_walls_and_floor.png")
    OUT = r"C:\Users\27828\Desktop\woork\pyramid_aligned\preview"
    os.makedirs(OUT, exist_ok=True)

    sheets = {
        "orig_upscaled": Image.open(ORIG).convert("RGBA").resize((1322, 1190), Image.NEAREST),
        "v1_egypt": Image.open(V1).convert("RGBA"),
        "aligned": Image.open(ALIGNED).convert("RGBA"),
    }

    wall = {k: render(os.path.join(P, "native_wall.anm2"), "2x2", s) for k, s in sheets.items()}
    for k, v in wall.items():
        print("wall", k, v.size)
        v.save(os.path.join(OUT, "renderwall_%s.png" % k))

    floor = {k: render(os.path.join(P, "native_floor_00.anm2"), "Floor", s) for k, s in sheets.items()}
    for k, v in floor.items():
        print("floor00", k, v.size)
        v.save(os.path.join(OUT, "renderfloor00_%s.png" % k))

    # comparison sheet
    keys = ["orig_upscaled", "v1_egypt", "aligned"]
    gap = 20
    W = sum(wall[k].width for k in keys) + gap * 2
    H = max(wall[k].height for k in keys) + max(floor[k].height for k in keys) + gap * 3
    comp = Image.new("RGBA", (W, H), (24, 24, 28, 255))
    xx = 0
    for k in keys:
        comp.alpha_composite(wall[k], (xx, gap))
        xx += wall[k].width + gap
    xx = 0
    yy = gap * 2 + max(wall[k].height for k in keys)
    for k in keys:
        comp.alpha_composite(floor[k], (xx, yy))
        xx += floor[k].width + gap
    comp.convert("RGB").save(os.path.join(OUT, "render_wall_floor_compare.png"))
    print("saved render_wall_floor_compare.png", comp.size)
