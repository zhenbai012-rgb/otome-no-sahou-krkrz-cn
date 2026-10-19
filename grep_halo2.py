import os
roots = [r"C:\Users\27828\Desktop\以撒"]
keys = ["halo","circle of protection","保护之环","423","CIRCLE"]
for root in roots:
    for dp, dn, fn in os.walk(root):
        if ".git" in dp: continue
        for f in fn:
            if not f.lower().endswith((".lua",".md",".txt",".json",".log",".xml",".py",".js",".ps1")):
                continue
            p = os.path.join(dp,f)
            try:
                if os.path.getsize(p) > 8_000_000: continue
                with open(p,"r",encoding="utf-8",errors="ignore") as fh:
                    txt=fh.read()
            except Exception:
                continue
            low=txt.lower()
            if "保护之环" in txt or "halo" in low or "circle_of_protection" in low or "circle of protection" in low:
                hits=[]
                for i,line in enumerate(txt.splitlines(),1):
                    ll=line.lower()
                    if "保护之环" in line or "halo" in ll or "circle of protection" in ll or "circle_of_protection" in ll:
                        hits.append((i,line.strip()[:200]))
                if hits:
                    print("=====",p)
                    for i,line in hits[:15]:
                        print(" ",i,line)
