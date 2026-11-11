import os, hashlib, json, shutil
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
EXTRACTED = ROOT / "extracted"
OUT = ROOT / "scenario_merged"

HALF = set(chr(c) for c in range(0xFF61, 0xFFA0))


def fix_name(n):
    """还原被错编码的日文名。

    两类脏名都要处理：
      1) 原名不是合法 Shift-JIS（GBK 字节写进 SJIS 文件名）
      2) 原名虽是合法 SJIS，但含半角片假名（典型的 GBK->SJIS 误转产物）
    正常日文名不含半角片假名，所以这条判据是安全的。
    """
    needs = False
    try:
        n.encode("cp932")
        if any(ch in HALF for ch in n):
            needs = True
    except Exception:
        needs = True
    if not needs:
        return n
    try:
        cand = n.encode("gbk").decode("cp932")
        if any(ch in HALF for ch in cand) and not any(ch in HALF for ch in n):
            return n
        return cand
    except Exception:
        return n

def norm_rel(p: Path, scen_root: Path):
    rel = p.relative_to(scen_root)
    return "/".join(fix_name(part) for part in rel.parts)

def main():
    records = []
    for base, dirs, files in os.walk(EXTRACTED):
        b = Path(base)
        scen_root = None
        for anc in [b] + list(b.parents):
            if anc == EXTRACTED or EXTRACTED not in anc.parents and anc != EXTRACTED:
                pass
            if anc.name.lower() == "scenario":
                scen_root = anc
        if scen_root is None:
            continue
        try:
            pack = b.relative_to(EXTRACTED).parts[0]
        except Exception:
            continue
        for f in files:
            if not f.lower().endswith(".s"):
                continue
            src = b / f
            key = norm_rel(src, scen_root)
            data = src.read_bytes()
            records.append({
                "pack": pack,
                "key": key,
                "src": str(src),
                "size": len(data),
                "md5": hashlib.md5(data).hexdigest(),
                "mtime": src.stat().st_mtime,
            })

    print(f"scenario 下 .s 总数: {len(records)}")
    groups = {}
    for r in records:
        groups.setdefault(r["key"], []).append(r)

    dup_keys = {k: v for k, v in groups.items() if len(v) > 1}
    print(f"唯一路径: {len(groups)}   出现重复的路径: {len(dup_keys)}")

    if OUT.exists():
        shutil.rmtree(OUT)
    manifest = []
    for key, items in sorted(groups.items()):
        # 取字节最大、其次修改时间最新的版本（补丁版通常更大更晚）
        items.sort(key=lambda x: (x["size"], x["mtime"]), reverse=True)
        win = items[0]
        dst = OUT / key
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(win["src"], dst)
        manifest.append({
            "key": key,
            "chosen_pack": win["pack"],
            "size": win["size"],
            "md5": win["md5"],
            "candidates": [{"pack": i["pack"], "size": i["size"], "md5": i["md5"]} for i in items],
            "conflict": len({i["md5"] for i in items}) > 1,
        })

    conflicts = [m for m in manifest if m["conflict"]]
    (ROOT / "scenario_dedup.json").write_text(
        json.dumps({"total_unique": len(manifest), "conflicts": len(conflicts),
                    "manifest": manifest}, ensure_ascii=False, indent=1), encoding="utf-8")

    print(f"写出 {len(manifest)} 个文件到 scenario_merged/")
    print(f"其中内容不同的冲突: {len(conflicts)}")
    per_pack = {}
    for m in manifest:
        per_pack[m["chosen_pack"]] = per_pack.get(m["chosen_pack"], 0) + 1
    print("各包被采用的条数:", dict(sorted(per_pack.items())))
    for c in conflicts[:8]:
        print("  冲突:", c["key"], [(x["pack"], x["size"]) for x in c["candidates"]])

if __name__ == "__main__":
    main()
