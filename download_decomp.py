import urllib.request, zipfile, io, os
url = "https://codeload.github.com/Xaiter/Binding-of-Isaac/zip/refs/heads/master"
out = r"C:\Users\27828\Desktop\woork\boi_decomp.zip"
urllib.request.urlretrieve(url, out)
print(out, os.path.getsize(out))
with zipfile.ZipFile(out) as z:
    z.extractall(r"C:\Users\27828\Desktop\woork\boi_decomp")
print("extracted")
