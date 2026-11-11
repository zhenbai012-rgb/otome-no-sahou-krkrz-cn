import os, re, collections
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
MERGED = ROOT / "scenario_merged"

WANT = ["if", "cal", "scp", "gvar", "svar", "var", "a", "ans", "for", "vexs",
        "del", "vtn", "init", "case", "s", "p", "l", "t", "v", "wait", "clk",
        "draw", "i", "vexs"]

def main():
    pats = {k: [] for k in WANT}
    cnt = collections.Counter()
    seen = collections.defaultdict(set)
    for root, dirs, fs in os.walk(MERGED):
        for fn in fs:
            if not fn.endswith(".s"):
                continue
            t = open(os.path.join(root, fn), "rb").read().decode("cp932", errors="replace")
            for ln in t.splitlines():
                s = ln.strip()
                m = re.match(r"^[\\^]([A-Za-z_][A-Za-z0-9_]*)\s*,?(.*)$", s)
                if not m:
                    continue
                name, rest = m.group(1), m.group(2)
                if name not in pats:
                    continue
                cnt[name] += 1
                key = re.sub(r"[0-9]+", "N", rest)[:90]
                if key not in seen[name] and len(seen[name]) < 14:
                    seen[name].add(key)
                    pats[name].append(rest[:120])

    for k in WANT:
        if not cnt[k]:
            continue
        print(f"\n===== \\{k}  ({cnt[k]} 次) =====")
        for s in pats[k]:
            print("   ", repr(s))

if __name__ == "__main__":
    main()
