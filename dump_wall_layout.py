import os
import xml.etree.ElementTree as ET

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

for fn, anim in [("native_wall.anm2", "2x2"), ("native_wall_extra.anm2", "2x2X")]:
    root = ET.parse(os.path.join(P, fn)).getroot()
    a = root.find("./Animations/Animation[@Name='%s']" % anim)
    print("=" * 80)
    print(fn, anim)
    rows = {}
    for t in a.findall("./LayerAnimations/LayerAnimation"):
        fr = t.find("Frame")
        key = (fr.get("YPosition"), fr.get("YScale"), fr.get("YCrop"), fr.get("XPivot"))
        rows.setdefault(key, []).append((fr.get("XPosition"), fr.get("XScale"), fr.get("XCrop")))
    for k in sorted(rows, key=lambda r: (float(r[0]), float(r[1]))):
        xs = sorted(rows[k], key=lambda v: float(v[0]))
        print("  y=%-6s ys=%-8s cropY=%-4s py=%-4s  n=%2d  x=%s" % (
            k[0], k[1][:7] if k[1] else k[1], k[2], k[3], len(xs),
            " ".join("%s%s/%s" % (x[0], "/" + x[1][:5] if x[1] != "39.393939393939" else "", x[2]) for x in xs[:30])))
