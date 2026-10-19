import io, re
p = r"C:\Users\27828\Documents\My Games\Binding of Isaac Repentance+\log.txt"
d = io.open(p, encoding="utf-8", errors="replace").read().splitlines()
for i,l in enumerate(d):
    if i+1 >= 1700 and re.search(r"Entity Effect|Effect Initialized|Spawn Entity with Type\(1000\)|423|Halo|halo", l):
        print(i+1, l)
