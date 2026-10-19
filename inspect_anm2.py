import re
p = r"C:\Users\27828\Desktop\woork\extracted\toaru_lv5\resources\gfx\characters\accelerator_c.anm2"
data = open(p, "rb").read()
print(len(data))
# It's XML; print animation names and spritesheet paths
txt = data.decode("utf-8", "ignore")
for m in re.finditer(r'<Animation Name="([^"]+)"', txt):
    print("ANIM", m.group(1))
for m in re.finditer(r'<Layer Name="([^"]+)"', txt):
    pass
for m in re.finditer(r'<Spritesheet Path="([^"]+)"', txt):
    print("SHEET", m.group(1))
