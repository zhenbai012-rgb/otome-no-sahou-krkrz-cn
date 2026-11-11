import os, subprocess, shutil, sys, json, tempfile
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
EXTRACTED = ROOT / "extracted"
TOOL = ROOT / "tools" / "msg-tool" / "msg_tool.exe"

IMG_EXT = {".png", ".jpg", ".jpeg", ".bmp"}

def find_b():
    out = []
    for base, dirs, files in os.walk(EXTRACTED):
        names = set(files)
        for f in files:
            if f.lower().endswith(".b"):
                src = Path(base) / f
                if (Path(base) / (src.stem + ".png")).exists():
                    continue
                if any((Path(base) / (src.stem + ext)).exists() for ext in IMG_EXT):
                    continue
                out.append(src)
    return out

def main():
    targets = find_b()
    print(f"found {len(targets)} .b files", flush=True)
    work = ROOT / "_btmp"
    report = {"total": len(targets), "ok": 0, "png": 0, "fail": 0, "extra_ogg": 0, "fails": []}
    for i, src in enumerate(targets, 1):
        stem = src.stem
        safe = "".join(c if c.isalnum() or c in "-_" else "_" for c in stem)
        tmp = work / f"{i:04d}"
        if tmp.exists():
            shutil.rmtree(tmp, ignore_errors=True)
        tmp.mkdir(parents=True, exist_ok=True)
        outarg = tmp / (safe + ".png")
        try:
            r = subprocess.run(
                [str(TOOL), "export", "-t", "qlie-abmp10", str(src), str(outarg)],
                capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=120,
            )
        except Exception as e:
            report["fail"] += 1
            report["fails"].append([str(src), f"exception {e}"])
            continue
        inner = tmp / safe
        imgs = []
        oggs = []
        others = []
        if inner.is_dir():
            for f in sorted(inner.rglob("*")):
                if not f.is_file():
                    continue
                s_low = f.suffix.lower()
                if s_low in IMG_EXT:
                    imgs.append(f)
                elif s_low == ".ogg":
                    oggs.append(f)
                else:
                    others.append(f)
        pngs = imgs
        if not imgs:
            if oggs or any(f.suffix.lower() in (".ogv", ".dat", ".b") for f in others):
                report["no_image"] = report.get("no_image", 0) + 1
                report["extra_ogg"] += len(oggs)
                shutil.rmtree(tmp, ignore_errors=True)
                continue
            report["fail"] += 1
            report["fails"].append([str(src), ((r.stdout or "") + (r.stderr or "")).strip()[:200]])
            shutil.rmtree(tmp, ignore_errors=True)
            continue
        report["ok"] += 1
        report["extra_ogg"] += len(oggs)
        dst_dir = src.parent
        if len(imgs) == 1:
            dst = dst_dir / (stem + imgs[0].suffix.lower())
            shutil.move(str(imgs[0]), str(dst))
            report["png"] += 1
        else:
            for k, p in enumerate(imgs, 1):
                dst = dst_dir / f"{stem}__{k}{p.suffix.lower()}"
                shutil.move(str(p), str(dst))
                report["png"] += 1
        shutil.rmtree(tmp, ignore_errors=True)
        if i % 25 == 0:
            print(f"  {i}/{len(targets)}  png={report['png']} fail={report['fail']}", flush=True)
    shutil.rmtree(work, ignore_errors=True)
    (ROOT / "b_convert_report.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=1), encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k != "fails"}, ensure_ascii=False))
    for f in report["fails"][:10]:
        print("  FAIL", f[0], "|", f[1][:120])

if __name__ == "__main__":
    main()
