import os, string, subprocess
# find isaac-ng.exe using Windows 'where' won't work for arbitrary. Use registry? Try known folders.
candidates = []
for drive in string.ascii_uppercase:
    root = f"{drive}:\\"
    if not os.path.exists(root):
        continue
    for path in [f"{root}SteamLibrary\\steamapps\\common\\The Binding of Isaac Rebirth",
                 f"{root}Steam\\steamapps\\common\\The Binding of Isaac Rebirth",
                 f"{root}Games\\The Binding of Isaac Rebirth",
                 f"{root}Program Files (x86)\\Steam\\steamapps\\common\\The Binding of Isaac Rebirth",
                 f"{root}Program Files\\Steam\\steamapps\\common\\The Binding of Isaac Rebirth"]:
        if os.path.exists(path):
            candidates.append(path)
print(candidates)
# also check mods folders in user docs
for p in [os.path.expanduser("~/Documents/My Games/Binding of Isaac Repentance+"),
          os.path.expanduser("~/Documents/My Games/Binding of Isaac Repentance"),
          os.path.expanduser("~/Documents/My Games/Binding of Isaac Afterbirth+")]:
    print(p, os.path.exists(p))
    if os.path.exists(p):
        for n in os.listdir(p):
            print("   ", n)
