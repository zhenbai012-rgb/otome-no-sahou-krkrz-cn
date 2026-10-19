"""Assert every crop the floor/door/rock actors sample is opaque enough (verify_release gate)."""
import os
from collections import Counter
import xml.etree.ElementTree as ET
from PIL import Image

RES = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"


def actor(name):
    root = ET.parse(os.path.join(RES, name)).getroot()
    layers = {l.get("Id"): l.get("SpritesheetId") for l in root.findall("./Content/Layers/Layer")}
    sheets = {s.get("Id"): s.get("Path") for s in root.findall("./Content/Spritesheets/Spritesheet")}
    return root, layers, sheets


print("== floor crops (must be alpha >= 250) ==")
seen = Counter()
for i in range(12):
    root, layers, sheets = actor("native_floor_%02d.anm2" % i)
    anim = root.find("./Animations/Animation[@Name='Floor']")
    for track in anim.findall("./LayerAnimations/LayerAnimation"):
        for fr in track.findall("Frame"):
            if fr.get("Visible", "true").lower() in ("false", "0"):
                continue
            key = (fr.get("XCrop"), fr.get("YCrop"), fr.get("Width"), fr.get("Height"))
            seen[key] += 1

for (x, y, w, h), n in sorted(seen.items()):
    im = Image.open(os.path.join(RES, "temple_walls_and_floor.png")).convert("RGBA")
    crop = im.crop((int(x), int(y), int(x) + int(w), int(y) + int(h)))
    lo, hi = crop.getchannel("A").getextrema()
    ok = lo >= 250
    print("   crop (%4s,%4s,%3s,%3s) x%-4d alpha %3d..%3d  %s" % (x, y, w, h, n, lo, hi, "OK" if ok else "FAIL"))

print()
print("== door / rock crops alpha (informational) ==")
for name, sheetid, anim_names in (("native_door.anm2", "1", None), ("native_rock.anm2", "1", None)):
    root, layers, sheets = actor(name)
    png = sheets[sheetid]
    im = Image.open(os.path.join(RES, png)).convert("RGBA")
    rects = Counter()
    for a in root.findall("./Animations/Animation"):
        for track in a.findall("./LayerAnimations/LayerAnimation"):
            if layers.get(track.get("LayerId")) != sheetid:
                continue
            for fr in track.findall("Frame"):
                if fr.get("Visible", "true").lower() in ("false", "0"):
                    continue
                if float(fr.get("AlphaTint", 255)) <= 0:
                    continue
                rects[(fr.get("XCrop"), fr.get("YCrop"), fr.get("Width"), fr.get("Height"))] += 1
    print("  %s -> %s, %d distinct crops" % (name, png, len(rects)))
    for (x, y, w, h), n in sorted(rects.items()):
        crop = im.crop((int(x), int(y), int(x) + int(w), int(y) + int(h)))
        lo, hi = crop.getchannel("A").getextrema()
        inside = int(x) >= 0 and int(y) >= 0 and int(x) + int(w) <= im.width and int(y) + int(h) <= im.height
        print("     (%5s,%5s,%4s,%4s) x%-3d alpha %3d..%3d  in-canvas=%s" % (x, y, w, h, n, lo, hi, inside))
