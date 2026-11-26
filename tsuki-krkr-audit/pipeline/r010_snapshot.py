#!/usr/bin/env python3
"""R010: create a non-git build-source snapshot from the dirty native trees.

The three upstream trees under D:/Dev/TsukiAndroid have pre-existing local
changes (including the qlieQuad registration).  This script only READS them:

  * copies the current worktree content (tracked + untracked, dirty included)
    into a new marker directory, excluding .git / build caches / .cxx;
  * copies the exact dependency inputs (prefab SDL3 descriptor and the vcpkg
    installed tree) so the build never writes to the original trees;
  * records every source file SHA-256, each repository HEAD, the full dirty
    diff and the untracked list in a manifest.

It never runs stash/reset/checkout and never writes below the source roots.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path

ENV = Path(r"D:/Dev/TsukiAndroid")
MAIN = Path(r"D:/Projects/tsuki-otome")
BJT = timezone(timedelta(hours=8))
EXCLUDE_DIRS = {".git", ".cxx", "build", "build-1", "vcpkg_installed", ".gradle", ".cache", "__pycache__"}
SKIP_FILE_SUFFIX = (".pyc", ".pdb", ".ilk", ".obj")


def now_bj() -> str:
    return datetime.now(BJT).replace(microsecond=0).isoformat()


def sha256_path(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(4 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def run(cmd: list[str], cwd: Path | None = None) -> tuple[int, str, str]:
    proc = subprocess.run(cmd, cwd=str(cwd) if cwd else None, capture_output=True,
                          text=True, encoding="utf-8", errors="replace")
    return proc.returncode, proc.stdout, proc.stderr


def copy_tree(src: Path, dst: Path) -> list[dict]:
    """Copy source tree excluding VCS/build caches. Returns per-file records."""
    records = []
    for root, dirs, files in os.walk(src):
        dirs[:] = sorted(d for d in dirs if d not in EXCLUDE_DIRS)
        root_path = Path(root)
        rel_root = root_path.relative_to(src)
        for name in sorted(files):
            if name.endswith(SKIP_FILE_SUFFIX):
                continue
            source = root_path / name
            rel = (rel_root / name).as_posix()
            target = dst / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, target)
            records.append({"path": rel, "bytes": target.stat().st_size,
                            "sha256": sha256_path(target),
                            "origin": str(source)})
    return records


def repo_state(repo: Path, diff_dir: Path, label: str) -> dict:
    state: dict = {"path": str(repo), "label": label}
    if not (repo / ".git").exists() and not (repo / ".git").is_file():
        state["is_git"] = False
        return state
    state["is_git"] = True
    code, out, _ = run(["git", "rev-parse", "HEAD"], repo)
    state["head"] = out.strip() if code == 0 else None
    code, out, _ = run(["git", "rev-parse", "--abbrev-ref", "HEAD"], repo)
    state["branch"] = out.strip() if code == 0 else None
    code, out, _ = run(["git", "status", "--porcelain"], repo)
    state["status_porcelain"] = out.splitlines() if code == 0 else []
    code, out, _ = run(["git", "diff", "--binary"], repo)
    diff_path = diff_dir / f"{label}-tracked.diff"
    diff_path.parent.mkdir(parents=True, exist_ok=True)
    diff_path.write_text(out, encoding="utf-8", errors="replace")
    state["tracked_diff"] = {"path": str(diff_path), "bytes": diff_path.stat().st_size,
                             "sha256": sha256_path(diff_path)}
    code, out, _ = run(["git", "ls-files", "--others", "--exclude-standard"], repo)
    untracked = []
    for rel in (out.splitlines() if code == 0 else []):
        p = repo / rel
        if p.is_file():
            untracked.append({"path": rel, "bytes": p.stat().st_size, "sha256": sha256_path(p)})
        else:
            untracked.append({"path": rel, "type": "missing_or_dir"})
    state["untracked"] = untracked
    return state


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root", required=True)
    ap.add_argument("--marker", default="")
    args = ap.parse_args()
    root = Path(args.root).resolve()
    marker = args.marker or root.name
    if root.exists() and any(root.iterdir()):
        print(f"refusing to reuse non-empty snapshot root: {root}", file=sys.stderr)
        return 2

    source = root / "source"
    source.mkdir(parents=True, exist_ok=True)
    manifest_dir = root / "manifest"
    manifest_dir.mkdir(parents=True, exist_ok=True)

    # --- copy the dirty native sources (read-only originals) -----------------
    core_records = copy_tree(ENV / "krkrz_dev", source / "krkrz_dev")
    android_cpp = copy_tree(ENV / "krkrz_android/app/src/main/cpp",
                            source / "krkrz_android/app/src/main/cpp")

    # --- copy the exact dependency inputs (never write originals) ------------
    deps = root / "deps"
    prefab_src = ENV / "krkrz_android/app/.cxx/Debug/2d3y3a5c/prefab"
    prefab_records = copy_tree(prefab_src, deps / "prefab")
    vcpkg_src = ENV / "krkrz_android/app/.cxx/Debug/2d3y3a5c/arm64-v8a/vcpkg_installed"
    vcpkg_records = copy_tree(vcpkg_src, deps / "vcpkg_installed")
    (deps / "vcpkg.json").write_bytes(
        (ENV / "krkrz_android/app/.cxx/Debug/2d3y3a5c/arm64-v8a/vcpkg.json").read_bytes())

    # --- regenerate myapp.cmake with snapshot-relative plugin paths ----------
    myapp = (
        "# R010 isolated build (generated by r010_snapshot.py; not the app-config source).\n"
        "LIST(APPEND TVP_PLUGIN_FOLDERS\n"
        f"  {source.as_posix()}/krkrz_android/app/src/main/cpp\n"
        f"  {source.as_posix()}/krkrz_dev/src/plugins\n"
        "  )\n\n"
        "LIST(APPEND TVP_PLUGINS\n  KAGParserEx\n  license\n  androidconfig\n  virtualpad\n  )\n\n"
        "LIST(APPEND TVP_PLUGINS_STATIC\n  KAGParserEx\n  license\n  androidconfig\n  virtualpad\n  )\n")
    inputs = root / "inputs"
    inputs.mkdir(exist_ok=True)
    (inputs / "myapp.cmake").write_text(myapp, encoding="utf-8")

    # --- original repository state (only read) -------------------------------
    repos = {
        "krkrz_dev": repo_state(ENV / "krkrz_dev", manifest_dir, "krkrz_dev"),
        "krkrz_dev_core": repo_state(ENV / "krkrz_dev/src/core", manifest_dir, "krkrz_dev_core"),
        "krkrz_android": repo_state(ENV / "krkrz_android", manifest_dir, "krkrz_android"),
    }
    code, out, _ = run(["git", "rev-parse", "HEAD"], MAIN)
    main_head = out.strip() if code == 0 else None

    old_lib = ENV / "probe/build/android/app/intermediates/stripped_native_libs/debug/stripDebugDebugSymbols/out/lib/arm64-v8a/libkrkrz.so"
    old_lib_info = None
    if old_lib.is_file():
        old_lib_info = {"path": str(old_lib), "bytes": old_lib.stat().st_size,
                        "sha256": sha256_path(old_lib)}

    manifest = {
        "schema": "R010-native-snapshot-1",
        "marker": marker,
        "created_at": now_bj(),
        "non_git": True,
        "main_repo_head": main_head,
        "implementation_baseline": "b10b4f7",
        "task_commit": "725a400",
        "source_roots": {
            "krkrz_dev": str(ENV / "krkrz_dev"),
            "krkrz_android_cpp": str(ENV / "krkrz_android/app/src/main/cpp"),
        },
        "excluded": sorted(EXCLUDE_DIRS),
        "source_file_count": len(core_records) + len(android_cpp),
        "source_files": core_records + android_cpp,
        "dependencies": {
            "prefab": {"source": str(prefab_src), "files": prefab_records},
            "vcpkg_installed": {"source": str(vcpkg_src), "file_count": len(vcpkg_records),
                                 "manifest": str(deps / "vcpkg.json")},
            "harfbuzz_source": str(ENV / "krkrz_android/app/.cxx/Debug/2d3y3a5c/arm64-v8a/_deps/harfbuzz_source-src"),
            "sheenbidi_source": str(ENV / "krkrz_android/app/.cxx/Debug/2d3y3a5c/arm64-v8a/_deps/sheenbidi-src"),
            "sdl3_prefab": "gradle-cache transformed SDL3-3.4.4 (referenced by prefab config, read-only)",
        },
        "repositories": repos,
        "old_libkrkrz": old_lib_info,
        "source_identity_limit": (
            "The exact source revision of e024ff... cannot be reconstructed from the current "
            "dirty worktrees. This snapshot includes every current tracked modification and "
            "untracked source file; therefore a new library is NOT 'old library + timing only' "
            "and pixel equivalence is claimed only at the two R010 sentinel samples."),
        "repro": "py -3.14 -X utf8 tsuki-krkr-audit/pipeline/r010_snapshot.py --root <root> --marker <marker>",
    }
    (root / "snapshot-manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    (root / "marker.json").write_text(json.dumps({
        "schema": "R010-marker-1", "marker": marker, "created_at": manifest["created_at"],
        "kind": "native-source-snapshot", "non_git": True,
        "main_repo_head": main_head,
        "files": manifest["source_file_count"],
        "manifest_sha256": sha256_path(root / "snapshot-manifest.json"),
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({"root": str(root), "marker": marker,
                      "files": manifest["source_file_count"],
                      "vcpkg_files": len(vcpkg_records),
                      "manifest_sha256": sha256_path(root / "snapshot-manifest.json")},
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())