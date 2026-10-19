import subprocess, os
os.chdir(r"C:\Users\27828\Desktop\以撒")
for args in [["git","status","--short"],["git","log","--oneline","-20"]]:
    print("$", " ".join(args))
    r = subprocess.run(args, capture_output=True, text=True, encoding="utf-8", errors="replace")
    print(r.stdout)
    print(r.stderr)
