import os
p = r"C:\Users\27828\Desktop\以撒"
print(os.path.exists(os.path.join(p, ".git")))
for n in os.listdir(p):
    print(n)
