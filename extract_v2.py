import os, zipfile

z = r"C:\Users\27828\Desktop\魔禁mod\dist\egypt-temple-environment-textures-v2-native.zip"
out = r"C:\Users\27828\AppData\Local\Temp\opencode\egypt_v2"
os.makedirs(out, exist_ok=True)
with zipfile.ZipFile(z) as zf:
    zf.extractall(out)
for dp, dn, fn in os.walk(out):
    for f in sorted(fn):
        print(os.path.join(dp, f))
