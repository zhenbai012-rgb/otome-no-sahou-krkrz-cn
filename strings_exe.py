import re, os
path = r"E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\isaac-ng.exe"
print(os.path.getsize(path))
data = open(path, "rb").read()
for m in re.finditer(rb"[ -~]{4,}", data):
    s = m.group().decode("latin1")
    if "halo" in s.lower() or "circle" in s.lower() or "protection" in s.lower():
        print(hex(m.start()), s)
