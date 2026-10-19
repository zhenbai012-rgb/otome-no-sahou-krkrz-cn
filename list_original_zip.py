import zipfile, os
p = r"C:\Users\27828\Desktop\以撒\dist\toaru_accelerator_0.4.11 perfect.zip"
with zipfile.ZipFile(p) as z:
    for info in z.infolist():
        print(f"{info.file_size:9d} {info.filename}")
