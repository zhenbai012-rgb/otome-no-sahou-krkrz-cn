import os, time
base = os.path.expanduser(r"~\Documents\My Games")
for root, dirs, files in os.walk(base):
    for f in files:
        if f.lower() == "log.txt":
            p=os.path.join(root,f)
            print(p, time.strftime('%Y-%m-%d %H:%M:%S', time.localtime(os.path.getmtime(p))), os.path.getsize(p))
