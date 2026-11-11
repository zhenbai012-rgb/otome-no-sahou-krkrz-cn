import os, json, sys
from pathlib import Path
from PIL import Image

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
EXTRACTED = ROOT / "extracted"

def main():
    targets = []
    for base, dirs, files in os.walk(EXTRACTED):
        for f in files:
            if f.lower().endswith(".bmp"):
                targets.append(Path(base) / f)
    print(f"发现 {len(targets)} 个 .bmp", flush=True)

    before = sum(p.stat().st_size for p in targets)
    after = 0
    ok = fail = removed = 0
    fails = []
    biggest = []

    for i, src in enumerate(targets, 1):
        dst = src.with_suffix(".png")
        try:
            with Image.open(src) as im:
                size = im.size
                im.save(dst, "PNG", optimize=True)
            with Image.open(dst) as chk:
                if chk.size != size:
                    raise ValueError(f"尺寸不符 {chk.size} != {size}")
            sz = dst.stat().st_size
            after += sz
            ok += 1
            biggest.append((sz, src.stat().st_size, str(src.relative_to(EXTRACTED))))
            if dst.exists() and src.exists():
                src.unlink()
                removed += 1
        except Exception as e:
            fail += 1
            fails.append([str(src), str(e)[:160]])
            if dst.exists():
                dst.unlink()
        if i % 100 == 0:
            print(f"  {i}/{len(targets)}  ok={ok} fail={fail}", flush=True)

    biggest.sort(reverse=True)
    report = {
        "total": len(targets), "ok": ok, "fail": fail, "bmp_removed": removed,
        "bytes_before": before, "bytes_after_png": after,
        "saved_mb": round((before - after) / 1048576, 1),
        "ratio": round(after / before, 3) if before else None,
        "top10_largest": biggest[:10],
        "fails": fails,
    }
    (ROOT / "bmp_convert_report.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=1), encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k not in ("fails", "top10_largest")},
                     ensure_ascii=False))
    for f in fails[:5]:
        print("  FAIL", f[0], f[1])

if __name__ == "__main__":
    main()
