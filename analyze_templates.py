import os, re
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

def summarize(fn):
    root = ET.parse(os.path.join(P, fn)).getroot()
    anims = root.findall("./Animations/Animation")
    print("=" * 100)
    print(fn, "| animations:", len(anims))
    for a in anims[:2]:
        print("  anim", a.get("Name"), "FrameNum", a.get("FrameNum"))
        ra = a.find("./RootAnimation/Frame")
        if ra is not None:
            print("    root pos", ra.get("XPosition"), ra.get("YPosition"),
                  "scale", ra.get("XScale"), ra.get("YScale"))
        frames = a.findall("./LayerAnimations/LayerAnimation")
        print("    layers:", len(frames))
        crops = Counter()
        sizes = Counter()
        scales = Counter()
        positions = []
        for la in frames:
            fr = la.find("Frame")
            if fr is None or fr.get("Visible") != "true":
                continue
            c = (fr.get("XCrop"), fr.get("YCrop"), fr.get("Width"), fr.get("Height"))
            crops[c] += 1
            sizes[(fr.get("Width"), fr.get("Height"))] += 1
            scales[(fr.get("XScale"), fr.get("YScale"))] += 1
            positions.append((float(fr.get("XPosition") or 0), float(fr.get("YPosition") or 0)))
        print("    unique crops:", len(crops))
        for c, n in crops.most_common(8):
            print("      crop", c, "x", n)
        print("    crop sizes:", dict(sizes))
        print("    scales:", dict(scales))
        if positions:
            xs = sorted({p[0] for p in positions})
            ys = sorted({p[1] for p in positions})
            print("    x positions:", xs[:12], "..." if len(xs) > 12 else "", "count", len(xs))
            print("    y positions:", ys[:12], "..." if len(ys) > 12 else "", "count", len(ys))
            print("    world extent:", min(xs), min(ys), "->", max(xs), max(ys))

for f in ["native_wall.anm2", "native_wall_extra.anm2", "native_floor.anm2",
          "native_floor_00.anm2", "native_door.anm2", "native_rock.anm2", "rocks.anm2"]:
    summarize(f)
