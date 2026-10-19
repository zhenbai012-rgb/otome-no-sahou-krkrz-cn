import os, hashlib, json

mod = r"C:\Users\27828\Desktop\魔禁mod"
for dp, dn, fn in os.walk(mod):
    if ".git" in dp or "node_modules" in dp:
        continue
    for f in fn:
        if f.lower() in ("temple_walls_and_floor.png", "temple_door_atlas.png",
                         "temple_rocks_atlas.png", "native_door_fallback.png",
                         "native_rock_fallback.png"):
            p = os.path.join(dp, f)
            h = hashlib.sha256(open(p, "rb").read()).hexdigest()[:16]
            print("%9d  %s  %s" % (os.path.getsize(p), h, os.path.relpath(p, mod)))
