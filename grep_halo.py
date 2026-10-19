import os
root = r"C:\Users\27828\Desktop\woork\isaac_rainmaker"
for dp, dn, fn in os.walk(root):
    for f in fn:
        if f.lower().endswith((".xml", ".txt", ".lua")):
            p = os.path.join(dp, f)
            try:
                with open(p, "r", encoding="utf-8", errors="ignore") as fh:
                    txt = fh.read()
            except Exception:
                continue
            low = txt.lower()
            if "halo" in low or "protection" in low:
                for i, line in enumerate(txt.splitlines(), 1):
                    if "halo" in line.lower() or "protection" in line.lower():
                        print(p, i, line.strip()[:180])
