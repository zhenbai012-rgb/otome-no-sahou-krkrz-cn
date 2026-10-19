import re
p = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\isaac-ng.exe"
data = open(p,"rb").read()
print(len(data))
for m in re.finditer(rb"[ -~]{5,}", data):
    s = m.group().decode("ascii", "ignore")
    low = s.lower()
    if "halo" in low or "circle of protection" in low or "protection" in low:
        print(m.start(), s[:200])
