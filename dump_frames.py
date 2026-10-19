import os
import xml.etree.ElementTree as ET

P = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"
root = ET.parse(os.path.join(P, "native_wall.anm2")).getroot()
print("root anim attrs:", root.find("./Animations/Animation").attrib)
a = root.find("./Animations/Animation")
tracks = a.findall("./LayerAnimations/LayerAnimation")
for t in tracks[:14]:
    fr = t.find("Frame")
    print(t.get("LayerId"), dict(fr.attrib))
print("...")
for t in tracks[28:36]:
    fr = t.find("Frame")
    print(t.get("LayerId"), dict(fr.attrib))
print("root frame:", dict(a.find("./RootAnimation/Frame").attrib))
print()
# floor sample
root = ET.parse(os.path.join(P, "native_floor_00.anm2")).getroot()
a = root.find("./Animations/Animation")
for t in a.findall("./LayerAnimations/LayerAnimation")[:6]:
    print("floor", t.get("LayerId"), dict(t.find("Frame").attrib))
