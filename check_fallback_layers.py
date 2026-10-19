"""Which spritesheet does each door/rock animation paint from, and in what order?"""
import os
from collections import Counter
import xml.etree.ElementTree as ET

RES = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

for fn in ("native_door.anm2", "native_rock.anm2"):
    root = ET.parse(os.path.join(RES, fn)).getroot()
    sheets = [(s.get("Id"), s.get("Path")) for s in root.findall("./Content/Spritesheets/Spritesheet")]
    layers = [(l.get("Id"), l.get("Name"), l.get("SpritesheetId")) for l in root.findall("./Content/Layers/Layer")]
    print("=" * 90)
    print(fn, "sheets:", sheets)
    print("  layers:", layers)
    for a in root.findall("./Animations/Animation"):
        per_sheet = Counter()
        alphas = {}
        for track in a.findall("./LayerAnimations/LayerAnimation"):
            lid = track.get("LayerId")
            sid = dict((l[0], l[2]) for l in layers).get(lid)
            for fr in track.findall("Frame"):
                if fr.get("Visible", "true").lower() in ("false", "0"):
                    continue
                if float(fr.get("AlphaTint", 255)) <= 0:
                    continue
                per_sheet[sid] += 1
                alphas.setdefault(sid, set()).add(fr.get("AlphaTint", "255"))
        print("  %-16s %s" % (a.get("Name"), dict(per_sheet)))
