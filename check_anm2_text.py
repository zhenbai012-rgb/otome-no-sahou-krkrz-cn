import pathlib, re

RES = pathlib.Path(r"C:\Users\27828\Desktop\魔禁mod\resources\gfx\nephthys\temple_v1")
t = (RES / "native_floor_00.anm2").read_text(encoding="utf-8")
m = re.search(r'XCrop="214"', t)
print(repr(t[m.start() - 300:m.start() + 140]))
print()
for i in range(12):
    s = (RES / ("native_floor_%02d.anm2" % i)).read_text(encoding="utf-8")
    print(i, "XCrop=214/YCrop=892:", len(re.findall(r'XCrop="214" YCrop="892"', s)),
          " XCrop=281/YCrop=892:", len(re.findall(r'XCrop="281" YCrop="892"', s)),
          " any 892:", s.count('YCrop="892"'))
print()
print("head:", repr(t[:400]))
