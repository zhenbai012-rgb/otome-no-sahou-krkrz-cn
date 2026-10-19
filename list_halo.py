import os
root = r"C:\Users\27828\Desktop\woork\halo_extract"
for dp, dn, fn in os.walk(root):
    for f in fn:
        print(os.path.join(dp, f))
