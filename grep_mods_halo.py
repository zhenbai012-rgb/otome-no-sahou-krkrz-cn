import os
root = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\mods"
for dp, dn, fn in os.walk(root):
    for f in fn:
        if not f.lower().endswith((".lua",".xml",".txt",".md")): continue
        p=os.path.join(dp,f)
        try:
            if os.path.getsize(p)>8_000_000: continue
            txt=open(p,"r",encoding="utf-8",errors="ignore").read()
        except Exception: continue
        low=txt.lower()
        if ("effectvariant.halo" in low or "circle_of_protection" in low or "保护之环" in txt
            or "circle of protection" in low):
            print("HIT",p)
            for i,line in enumerate(txt.splitlines(),1):
                ll=line.lower()
                if ("effectvariant.halo" in ll or "circle_of_protection" in ll or "保护之环" in line
                    or "circle of protection" in ll):
                    print("  ",i,line.strip()[:200])
