import os, glob
roots = [r"C:\Program Files (x86)\Steam\steamapps\common",
         r"C:\Program Files\Steam\steamapps\common",
         r"D:\SteamLibrary\steamapps\common",
         r"E:\SteamLibrary\steamapps\common",
         r"D:\Steam\steamapps\common",
         r"E:\Steam\steamapps\common",
         r"F:\SteamLibrary\steamapps\common"]
for r in roots:
    if os.path.isdir(r):
        print("ROOT", r)
        for n in os.listdir(r):
            if "isaac" in n.lower():
                print("  ", n)
# search drives quickly for isaac-ng.exe in common dirs
for drive in "CDEFGH":
    p = f"{drive}:\\"
    if os.path.exists(p):
        for base in [f"{p}SteamLibrary\\steamapps\\common", f"{p}Steam\\steamapps\\common", f"{p}Games\\Steam\\steamapps\\common"]:
            if os.path.isdir(base):
                for n in os.listdir(base):
                    if "isaac" in n.lower():
                        print("FOUND", os.path.join(base, n))
