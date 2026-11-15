import os, re, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
KRKR = ROOT / "krkr"
SCEN = KRKR / "scenario"

STORAGE_RE = re.compile(r'(?:jump|call)\s+[^\]\n]*?storage="([^"]+)"')
TARGET_RE = re.compile(r'target="\*([^"]+)"')
LINE_RE = re.compile(r"^\[(jump|call)\b(.*)\]$")


def norm(storage):
    s = storage.replace("\\", "/")
    if not s.lower().endswith(".ks"):
        s += ".ks"
    return s.lower()


def main():
    existing = {}
    for base, dirs, fs in os.walk(KRKR):
        for f in fs:
            if f.endswith(".ks"):
                rel = str((Path(base) / f).relative_to(KRKR)).replace("\\", "/").lower()
                existing[rel] = Path(base) / f

    labels = {}
    for rel, path in existing.items():
        labs = set()
        for ln in path.read_text(encoding="utf-8", errors="replace").splitlines():
            t = ln.strip()
            if t.startswith("*"):
                labs.add(t[1:].strip())
            elif t.startswith("[]"):
                labs.add(t[2:].strip())
        labels[rel] = labs

    missing_storage = {}
    missing_label = {}
    total_storage = total_label = 0

    for base, dirs, fs in os.walk(SCEN):
        for f in fs:
            if not f.endswith(".ks"):
                continue
            path = Path(base) / f
            cur = str(path.relative_to(KRKR)).replace("\\", "/").lower()
            for ln in path.read_text(encoding="utf-8", errors="replace").splitlines():
                m = LINE_RE.match(ln.strip())
                if not m:
                    continue
                kind, rest = m.group(1), m.group(2)
                sm = re.search(r'storage="([^"]+)"', rest)
                tm = re.search(r'target="\*([^"]+)"', rest)
                st = norm(sm.group(1)) if sm else cur
                total_storage += 1
                if st not in existing:
                    missing_storage.setdefault(sm.group(1) if sm else "(self)", 0)
                    missing_storage[sm.group(1) if sm else "(self)"] += 1
                    continue
                if tm:
                    total_label += 1
                    if tm.group(1) not in labels.get(st, set()):
                        key = f"{st}#{tm.group(1)}"
                        missing_label[key] = missing_label.get(key, 0) + 1

    print(f"跳转/调用总数 {total_storage}，带标签目标 {total_label}")
    print(f"\n目标文件不存在: {len(missing_storage)} 种")
    for k, v in sorted(missing_storage.items(), key=lambda x: -x[1])[:15]:
        print(f"  {v:5}  {k}")
    print(f"\n目标标签不存在: {len(missing_label)} 种")
    for k, v in sorted(missing_label.items(), key=lambda x: -x[1])[:15]:
        print(f"  {v:5}  {k}")

    json.dump({"missing_storage": missing_storage, "missing_label": missing_label,
               "total_jumps": total_storage},
              open(ROOT / "jump_check.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    if missing_storage or missing_label:raise SystemExit(1)


if __name__ == "__main__":
    main()
