import os
import xml.etree.ElementTree as ET

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

def extent(fn, anim=None):
    root = ET.parse(os.path.join(P, fn)).getroot()
    for a in root.findall("./Animations/Animation"):
        if anim and a.get("Name") != anim:
            continue
        xs, ys = [], []
        n = 0
        for la in a.findall("./LayerAnimations/LayerAnimation"):
            fr = la.find("Frame")
            if fr is None or fr.get("Visible") != "true":
                continue
            n += 1
            xs.append(float(fr.get("XPosition") or 0))
            ys.append(float(fr.get("YPosition") or 0))
        print("%-22s %-10s layers=%-4d x %s..%s (%d uniq)  y %s..%s (%d uniq)" % (
            fn, a.get("Name"), n, min(xs), max(xs), len(set(xs)), min(ys), max(ys), len(set(ys))))

for fn, anim in [("native_wall.anm2", "2x2"), ("native_wall_extra.anm2", "2x2X"),
                 ("native_floor.anm2", "2x2"), ("native_floor_00.anm2", "Floor"),
                 ("native_floor_11.anm2", "Floor")]:
    extent(fn, anim)

print()
# all floor anm2 extents
for i in range(12):
    extent("native_floor_%02d.anm2" % i, "Floor")

print()
# native_floor_00 full position grid
root = ET.parse(os.path.join(P, "native_floor_00.anm2")).getroot()
a = root.find("./Animations/Animation")
pos = []
for la in a.findall("./LayerAnimations/LayerAnimation"):
    fr = la.find("Frame")
    pos.append((float(fr.get("XPosition") or 0), float(fr.get("YPosition") or 0)))
print("native_floor_00 positions:", sorted(set(pos)))
