import io, re
p = r"C:\Users\27828\Documents\My Games\Binding of Isaac Repentance+\log.txt"
d = io.open(p, encoding="utf-8", errors="replace").read().splitlines()
for i,l in enumerate(d):
    if re.search(r"Toaru|halo|circle|protect|appearance|error|exception", l, re.I):
        print(i+1, l)
