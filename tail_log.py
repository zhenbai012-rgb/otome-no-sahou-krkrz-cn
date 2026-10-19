import io
p = r"C:\Users\27828\Documents\My Games\Binding of Isaac Repentance+\log.txt"
d = io.open(p, encoding="utf-8", errors="replace").read().splitlines()
print(len(d))
print("\n".join(d[-300:]))
