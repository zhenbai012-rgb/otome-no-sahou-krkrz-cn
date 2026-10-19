import os
roots = [r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\scripts",
         r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\mods\toaru_lv5",
         r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\mods\toaru_imagine_breaker",
         r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\mods\toaru_railgun"]
for root in roots:
    print("ROOT", root, os.path.exists(root))
    for dp, dn, fn in os.walk(root):
        for f in fn:
            if not f.lower().endswith((".lua",".xml",".txt",".md")):
                continue
            p=os.path.join(dp,f)
            try:
                if os.path.getsize(p)>3_000_000: continue
                txt=open(p,"r",encoding="utf-8",errors="ignore").read()
            except Exception: continue
            low=txt.lower()
            if "halo" in low or "circle_of_protection" in low or "保护之环" in txt:
                print("  HIT", p)
                for i,line in enumerate(txt.splitlines(),1):
                    ll=line.lower()
                    if "halo" in ll or "circle_of_protection" in ll or "保护之环" in line:
                        print("    ",i,line.strip()[:180])
