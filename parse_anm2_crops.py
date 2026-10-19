import os, re, xml.etree.ElementTree as ET

p = r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1"

def summarize(fn, max_anims=3):
    tree = ET.parse(os.path.join(p, fn))
    root = tree.getroot()
    print("=" * 100)
    print(fn)
    anims = root.findall("./Animations/Animation")
    print("  animations:", len(anims), [a.get("Name") for a in anims][:12])
    for a in anims[:max_anims]:
        print("  --", a.get("Name"), "FrameNum", a.get("FrameNum"))
        ra = a.find("./RootAnimation/Frame")
        if ra is not None:
            print("     root:", {k: ra.get(k) for k in ("XPosition", "YPosition", "XScale", "YScale")})
        for la in a.findall("./LayerAnimations/LayerAnimation"):
            fr = la.find("Frame")
            if fr is None:
                continue
            vis = fr.get("Visible")
            crop = (fr.get("XCrop"), fr.get("YCrop"), fr.get("Width"), fr.get("Height"))
            pos = (fr.get("XPosition"), fr.get("YPosition"))
            sc = (fr.get("XScale"), fr.get("YScale"))
            piv = (fr.get("XPivot"), fr.get("YPivot"))
            print("     layer %-3s vis=%-5s crop=%-24s pos=%-12s scale=%-14s pivot=%s" % (
                la.get("LayerId"), vis, crop, pos, sc, piv))

for f in ["native_wall.anm2", "native_wall_extra.anm2", "native_floor.anm2", "native_floor_00.anm2",
          "native_door.anm2", "native_rock.anm2", "rocks.anm2"]:
    summarize(f, 2)
