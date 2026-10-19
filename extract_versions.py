import zipfile, os, shutil
base = r"C:\Users\27828\Desktop\以撒\dist"
out = r"C:\Users\27828\Desktop\woork\versions"
os.makedirs(out, exist_ok=True)
for name in ["toaru_accelerator_0.4.10.zip", "toaru_accelerator_0.4.9.zip", "toaru_accelerator_0.4.11 perfect.zip"]:
    path = os.path.join(base, name)
    dest = os.path.join(out, name.replace(" ", "_").replace(".zip", ""))
    if not os.path.isdir(dest):
        os.makedirs(dest, exist_ok=True)
        with zipfile.ZipFile(path) as z:
            z.extractall(dest)
    print(dest)
