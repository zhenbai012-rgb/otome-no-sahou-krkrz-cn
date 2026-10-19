import os, struct, datetime

base = r"C:\Users\27828\Desktop\魔禁mod"
for sub in ["dist", "docs", "docs/asset-reference"]:
    p = os.path.join(base, sub.replace("/", os.sep))
    print("=" * 90)
    print(p)
    if not os.path.isdir(p):
        print("  (missing)")
        continue
    for name in sorted(os.listdir(p)):
        full = os.path.join(p, name)
        if os.path.isdir(full):
            n = sum(len(fn) for _, _, fn in os.walk(full))
            print("  <DIR>  %-70s %d files" % (name, n))
        else:
            print("  %8d  %-70s %s" % (os.path.getsize(full), name,
                  datetime.datetime.fromtimestamp(os.path.getmtime(full)).strftime("%Y-%m-%d %H:%M")))
