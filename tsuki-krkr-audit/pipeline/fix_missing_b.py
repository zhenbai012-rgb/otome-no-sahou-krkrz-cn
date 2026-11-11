import os, json, shutil, subprocess
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
E = ROOT / "extracted"
TOOL = ROOT / "tools" / "msg-tool" / "msg_tool.exe"
IMG = {".png", ".jpg", ".jpeg", ".bmp"}

def main():
    rep = json.loads((ROOT / "b_convert_report.json").read_text(encoding="utf-8"))
    targets = [E / p for p in rep["no_image_list"]]
    print(f"补转 {len(targets)} 个容器", flush=True)
    work = ROOT / "_fix"
    ok = 0
    still = []
    for i, src in enumerate(targets, 1):
        if not src.exists():
            still.append(str(src))
            continue
        tmp = work / f"{i:03d}"
        tmp.mkdir(parents=True, exist_ok=True)
        out = tmp / "x.png"
        r = subprocess.run([str(TOOL), "export", "-t", "qlie-abmp10", str(src), str(out)],
                           capture_output=True, text=True, encoding="utf-8",
                           errors="replace", timeout=120)
        inner = tmp / "x"
        imgs = [f for f in sorted(inner.rglob("*")) if f.is_file() and f.suffix.lower() in IMG] if inner.is_dir() else []
        if not imgs:
            still.append(str(src))
            shutil.rmtree(tmp, ignore_errors=True)
            continue
        stem = src.stem
        for k, p in enumerate(imgs, 1):
            suffix = "" if len(imgs) == 1 else f"__{k}"
            dst = src.parent / f"{stem}{suffix}{p.suffix.lower()}"
            n = 1
            while dst.exists():
                dst = src.parent / f"{stem}{suffix}_{n}{p.suffix.lower()}"
                n += 1
            shutil.move(str(p), str(dst))
        ok += 1
        shutil.rmtree(tmp, ignore_errors=True)
        print(f"  [{i}/{len(targets)}] {src.name} -> {len(imgs)} 张", flush=True)
    shutil.rmtree(work, ignore_errors=True)
    print(f"成功 {ok}，仍无图 {len(still)}")
    for s in still:
        print("   无静态图:", s.replace(str(E), ""))

if __name__ == "__main__":
    main()
