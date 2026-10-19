import os
roots = [r"C:\Users\27828\Desktop\以撒"]
keys = ["闪烁","闪光","光环","halo","HALO","423","Circle"]
for root in roots:
    for dp, dn, fn in os.walk(root):
        for f in fn:
            if not f.lower().endswith((".lua",".md",".txt",".json",".log",".xml",".py",".js",".ps1")): continue
            p=os.path.join(dp,f)
            try:
                if os.path.getsize(p)>8_000_000: continue
                txt=open(p,"r",encoding="utf-8",errors="ignore").read()
            except Exception: continue
            if any(k in txt for k in keys):
                for i,line in enumerate(txt.splitlines(),1):
                    if any(k in line for k in keys):
                        print(p, i, line.strip()[:200])
