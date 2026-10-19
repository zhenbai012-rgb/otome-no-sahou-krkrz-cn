import os
root = r"C:\Users\27828\Desktop\woork\isaac_rainmaker\resources"
count=0
for dp, dn, fn in os.walk(root):
    for f in fn:
        low=f.lower()
        if any(k in low for k in ["shield","protect","halo","circle","ring"]):
            print(os.path.join(dp,f)); count+=1
            if count>100: raise SystemExit
print("done",count)
