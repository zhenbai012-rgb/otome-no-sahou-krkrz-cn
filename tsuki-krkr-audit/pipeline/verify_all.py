import os, re, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
EXTRACTED = ROOT / "extracted"
MERGED = ROOT / "scenario_merged"
IMG = (".png", ".jpg", ".jpeg", ".bmp")

def main():
    idx = set()
    for d in os.listdir(EXTRACTED):
        base = EXTRACTED / d / "立ち絵"
        if not base.is_dir():
            continue
        for ch in os.listdir(base):
            p = base / ch
            if not p.is_dir():
                continue
            for f in os.listdir(p):
                if f.lower().endswith(IMG):
                    idx.add((ch + "/" + f).lower())
    print("立绘索引条目:", len(idx))

    pat = re.compile(r"\^chara\d+,(.+)$")
    tested = hit = 0
    missing = []
    for root, dirs, fs in os.walk(MERGED):
        for fn in fs:
            if not fn.endswith(".s"):
                continue
            t = open(os.path.join(root, fn), "rb").read().decode("cp932", errors="replace")
            for ln in t.splitlines():
                m = pat.search(ln.strip())
                if not m:
                    continue
                kv = {}
                for part in m.group(1).split(","):
                    if ":" in part:
                        k, v = part.split(":", 1)
                        kv[k] = v
                if not all(k in kv for k in ("file0", "file1", "file2", "file3", "file4", "file5")):
                    continue
                name = (kv["file0"] + kv["file1"] + kv["file2"] + kv["file3"] + kv["file4"]
                        + kv["file5"] + ".png").lower()
                tested += 1
                if name in idx:
                    hit += 1
                elif len(missing) < 8:
                    missing.append(name)

    rate = hit / tested * 100 if tested else 0
    print(f"样本 {tested}  命中 {hit}  命中率 {rate:.2f}%")
    print("缺失示例:", missing)

    # 全局统计
    ext = {}
    total = 0
    for base, dirs, files in os.walk(EXTRACTED):
        for f in files:
            p = os.path.join(base, f)
            total += os.path.getsize(p)
            e = os.path.splitext(f)[1].lower() or "(none)"
            c = ext.setdefault(e, [0, 0])
            c[0] += 1
            c[1] += os.path.getsize(p)
    print(f"\nextracted 总计 {total/1073741824:.2f} GB")
    for e, (n, s) in sorted(ext.items(), key=lambda x: -x[1][1])[:10]:
        print(f"  {e:10} {n:7} 个  {s/1048576:9.1f} MB")

    (ROOT / "verify_report.json").write_text(json.dumps({
        "sprite_index": len(idx), "tested": tested, "hit": hit,
        "hit_rate_pct": round(rate, 2), "missing_samples": missing,
        "extracted_bytes": total,
        "by_ext": {e: {"count": v[0], "bytes": v[1]} for e, v in ext.items()},
    }, ensure_ascii=False, indent=1), encoding="utf-8")

if __name__ == "__main__":
    main()
