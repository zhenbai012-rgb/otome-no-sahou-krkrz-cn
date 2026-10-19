import zipfile
p = r'C:\Users\27828\Desktop\woork\boi_decomp.zip'
with zipfile.ZipFile(p) as z:
    for n in z.namelist()[:100]:
        print(n)
