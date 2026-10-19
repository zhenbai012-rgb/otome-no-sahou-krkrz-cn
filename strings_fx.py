import re
p = r"C:\Users\27828\Desktop\woork\isaac-ng.exe"
data = open(p, "rb").read()
for m in re.finditer(rb"[ -~]{4,}", data):
    s = m.group().decode("latin1")
    if "1000." in s or "gfx/effects" in s.lower() or "halo" in s.lower() or "shield" in s.lower():
        print(hex(m.start()), s[:200])
