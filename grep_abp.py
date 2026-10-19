import re
p = r"C:\Users\27828\Desktop\woork\abp_list.txt"
with open(p, "r", encoding="utf-8", errors="ignore") as f:
    for i, line in enumerate(f, 1):
        low = line.lower()
        if "halo" in low or "protect" in low or "circle" in low:
            print(i, line.strip()[:200])
