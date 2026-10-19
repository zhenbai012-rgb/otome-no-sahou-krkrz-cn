import os, zipfile, sys
src = r"C:\Users\27828\Desktop\以撒\dist\toaru_accelerator_0.4.11 perfect.zip"
dst = r"C:\Users\27828\Desktop\woork\extracted"
os.makedirs(dst, exist_ok=True)
with zipfile.ZipFile(src) as z:
    names = z.namelist()
    print(len(names))
    for n in names:
        try:
            print(n)
        except Exception as e:
            print("ERR", e)
    z.extractall(dst)
