#!/usr/bin/env python3
"""R010: copy the reviewed probe sources into the snapshot and export a patch.

The workspace copies are compared against the read-only original dirty tree, so
the exported patch is exactly the diagnostic delta and never touches the
original tree. The snapshot manifest gains patched hashes; the pristine hashes
recorded at snapshot creation remain intact.
"""
from __future__ import annotations

import argparse
import difflib
import hashlib
import json
import shutil
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path

ORIGINAL = Path(r"D:/Dev/TsukiAndroid/krkrz_dev/src/core")
BJT = timezone(timedelta(hours=8))
FILES = [
    "CMakeLists.txt",
    "common/base/SystemIntf.cpp",
    "common/utils/ThreadIntf.h",
    "common/utils/ThreadIntf.cpp",
    "common/utils/QLieProbe.h",
    "common/visual/LayerIntf.cpp",
    "sdl3/visual/SDLOGLDrawDevice.cpp",
]


def sha256_path(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def read_text(path: Path) -> str:
    raw = path.read_bytes()
    for enc in ("utf-8-sig", "utf-8", "cp932"):
        try:
            return raw.decode(enc)
        except UnicodeDecodeError:
            continue
    return raw.decode("utf-8", "replace")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default=r"D:/Projects/tsuki-otome/r010-native-work")
    ap.add_argument("--root", required=True)
    args = ap.parse_args()
    work = Path(args.work)
    root = Path(args.root)
    target = root / "source/krkrz_dev/src/core"
    patch_dir = root / "patch"
    patch_dir.mkdir(parents=True, exist_ok=True)

    chunks = []
    patched = {}
    for rel in FILES:
        src = work / rel
        if not src.is_file():
            print(f"missing workspace file {src}", file=sys.stderr)
            return 2
        dst = target / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
        patched[rel] = {"bytes": dst.stat().st_size, "sha256": sha256_path(dst)}
        orig = ORIGINAL / rel
        if orig.is_file():
            old_lines = read_text(orig).splitlines(keepends=True)
            from_name = "a/" + rel
        else:
            old_lines = []
            from_name = "/dev/null"
        new_lines = read_text(src).splitlines(keepends=True)
        diff = list(difflib.unified_diff(old_lines, new_lines, fromfile=from_name,
                                         tofile="b/" + rel, n=3))
        if not diff:
            continue
        chunks.append(f"diff --git a/{rel} b/{rel}\n")
        if not orig.is_file():
            chunks.append("new file mode 100644\n")
        chunks.extend(diff)
        if diff and not diff[-1].endswith("\n"):
            chunks.append("\n")

    patch_text = "".join(chunks)
    patch_path = work / "R010-native-probe.patch"
    patch_path.write_text(patch_text, encoding="utf-8", newline="")
    shutil.copy2(patch_path, patch_dir / "R010-native-probe.patch")

    manifest_path = root / "snapshot-manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    manifest["patch"] = {
        "path": str(patch_dir / "R010-native-probe.patch"),
        "sha256": sha256_path(patch_path),
        "bytes": patch_path.stat().st_size,
        "applied_at": datetime.now(BJT).replace(microsecond=0).isoformat(),
        "apply_from": str(target),
        "apply_command": "git apply -p1 R010-native-probe.patch",
        "patched_files": patched,
    }
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    marker = root / "marker.json"
    marker_data = json.loads(marker.read_text(encoding="utf-8"))
    marker_data["manifest_sha256"] = sha256_path(manifest_path)
    marker_data["patch_sha256"] = manifest["patch"]["sha256"]
    marker.write_text(json.dumps(marker_data, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({"patch": str(patch_path), "bytes": patch_path.stat().st_size,
                      "sha256": manifest["patch"]["sha256"],
                      "files": list(patched)}, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())