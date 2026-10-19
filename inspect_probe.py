import struct, os, glob
for p in glob.glob(r"C:\Users\27828\Desktop\woork\isaac_rainmaker\_probe\*"):
    d = open(p, "rb").read()
    print("==", os.path.basename(p), len(d))
    if d[:8] == b"\x89PNG\r\n\x1a\n":
        w, h = struct.unpack_from(">II", d, 16)
        print("PNG %dx%d" % (w, h))
    else:
        txt = d.decode("utf-8", "ignore")
        print(txt[:400].replace("\r", ""))
        for key in ["Rainmaker", "rainmaker", "902"]:
            if key in txt:
                print("CONTAINS", key)
