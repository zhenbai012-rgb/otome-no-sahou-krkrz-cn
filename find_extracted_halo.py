import os
roots = [r"C:\Users\27828\Desktop\以撒\.tools", r"C:\Users\27828\Desktop\以撒\assets", r"C:\Users\27828\Desktop\以撒\backups"]
for root in roots:
    for dp,dn,fn in os.walk(root):
        for f in fn:
            low=f.lower()
            if "halo" in low or "1000.123" in f or "static_halo" in low:
                print(os.path.join(dp,f))
