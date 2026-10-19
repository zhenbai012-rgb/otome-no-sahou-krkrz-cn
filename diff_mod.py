import os, filecmp, hashlib
base1 = r"C:\Users\27828\Desktop\woork\extracted\toaru_lv5"
base2 = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\mods\toaru_lv5"
for dp, dn, fn in os.walk(base1):
    rel = os.path.relpath(dp, base1)
    for f in fn:
        p1 = os.path.join(dp,f)
        p2 = os.path.join(base2, rel, f)
        if not os.path.exists(p2):
            print("ONLY ZIP", rel, f); continue
        h1=hashlib.md5(open(p1,'rb').read()).hexdigest()
        h2=hashlib.md5(open(p2,'rb').read()).hexdigest()
        if h1!=h2:
            print("DIFF", rel, f)
for dp, dn, fn in os.walk(base2):
    rel = os.path.relpath(dp, base2)
    for f in fn:
        p1 = os.path.join(base1, rel, f)
        if not os.path.exists(p1):
            print("ONLY GAME", rel, f)
