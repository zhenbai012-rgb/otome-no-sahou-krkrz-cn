import os, re, json
import xml.etree.ElementTree as ET
from collections import Counter

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

print("== binding-manifest.json (head) ==")
with open(os.path.join(P, "binding-manifest.json"), encoding="utf-8") as f:
    txt = f.read()
print(txt[:1200])
print("... total chars", len(txt))

print("\n== anm2 spritesheets ==")
for fn in sorted(os.listdir(P)):
    if not fn.endswith(".anm2"):
        continue
    root = ET.parse(os.path.join(P, fn)).getroot()
    sheets = [(s.get("Path"), s.get("Id")) for s in root.findall("./Content/Spritesheets/Spritesheet")]
    print("%-24s %s" % (fn, sheets))

print("\n== environment.anm2 animations / layers ==")
root = ET.parse(os.path.join(P, "environment.anm2")).getroot()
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
    print("anim %-16s layers=%-4d unique=%-4d" % (a.get("Name"), len(frames), len(crops)))
    for k, n in crops.most_common(6):
        print("   ", k, "x", n)
