import os
for root in [r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth",
             r"C:\Users\27828\Desktop\以撒\.tools",
             r"C:\Users\27828\Desktop\woork"]:
    for dp,dn,fn in os.walk(root):
        for f in fn:
            if f.lower() in ("filelist.txt","filelist"):
                print(os.path.join(dp,f))
