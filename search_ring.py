import os, re
root = r"C:\Users\27828\Desktop\woork\extracted"
pat = re.compile(r"(保护|环|ring|halo|shield|circle)", re.I)
for dirpath, dirs, files in os.walk(root):
    for fn in files:
        p = os.path.join(dirpath, fn)
        if os.path.getsize(p) > 5_000_000:
            continue
        try:
            with open(p, "r", encoding="utf-8", errors="ignore") as f:
                txt = f.read()
        except Exception:
            continue
        hits = []
        for i, line in enumerate(txt.splitlines(), 1):
            if pat.search(line):
                hits.append((i, line.strip()[:200]))
        if hits:
            print("=====", p)
            for i, line in hits[:30]:
                print(i, line)
