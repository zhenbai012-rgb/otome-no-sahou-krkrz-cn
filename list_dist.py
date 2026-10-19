import os
p = r"C:\Users\27828\Desktop\以撒\dist"
for f in sorted(os.listdir(p)):
    print(f, os.path.getsize(os.path.join(p, f)))
