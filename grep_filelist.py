import sys
p = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt"
needles = sys.argv[1:] or ["rainmaker", "902"]
with open(p, encoding="utf-8", errors="ignore") as f:
    for line in f:
        low = line.lower()
        if any(n.lower() in low for n in needles):
            print(line.rstrip())
