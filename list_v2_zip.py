import os, zipfile, struct

z = r"C:\Users\27828\Desktop\魔禁mod\dist\egypt-temple-environment-textures-v2-native.zip"
with zipfile.ZipFile(z) as zf:
    for n in zf.namelist():
        info = zf.getinfo(n)
        print("%9d  %s" % (info.file_size, n))
