import io
p = r"C:\Users\27828\Documents\My Games\Binding of Isaac Repentance+\log.txt"
d = io.open(p, encoding="utf-8", errors="replace").read().splitlines()
for a,b in [(1710,1760),(2740,2820)]:
    print("="*20, a, b)
    for i in range(a-1,min(b,len(d))):
        print(i+1, d[i])
