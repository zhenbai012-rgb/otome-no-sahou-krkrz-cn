import os
import xml.etree.ElementTree as ET
from collections import Counter

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

for fn in ["native_wall_extra.anm2", "native_floor.anm2", "native_floor_00.anm2",
           "native_door.anm2", "native_rock.anm2", "rocks.anm2"]:
    root = ET.parse(os.path.join(P, fn)).getroot()
    print("=" * 90)
    print(fn)
    print("  content:", [(c.tag, c.get("Name"), c.get("Id")) for c in root.findall("./Content/Spritesheets/Spritesheet")])
    for a in root.findall("./Animations/Animation"):
        frames = a.findall("./LayerAnimations/LayerAnimation")
        crops = Counter()
        for la in frames:
            fr = la.find("Frame")
            if fr is None:
                continue
            crops[(fr.get("SpritesheetId"), fr.get("XCrop"), fr.get("YCrop"),
                   fr.get("Width"), fr.get("Height"),
                   fr.get("XScale"), fr.get("YScale"),
                   fr.get("XPosition"), fr.get("YPosition"))] += 1
        print("  anim %-12s layers=%-4d unique=%-4d" % (a.get("Name"), len(frames), len(crops)))
        for k, n in crops.most_common(10):
            print("     ", k, "x", n)
