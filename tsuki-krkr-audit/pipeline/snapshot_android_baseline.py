"""Preserve the PC baseline and the external Chinese source before Android work."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parents[1]
DEST = Path(r"D:\Dev\TsukiAndroid\baseline\2026-11-12")


def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def local_files(directory):
    for current, dirs, files in os.walk(directory, followlinks=False):
        dirs[:] = [d for d in dirs if not (Path(current) / d).is_junction()
                   and not (Path(current) / d).is_symlink()]
        for name in files:
            p = Path(current) / name
            if not p.is_symlink():
                yield p


def main():
    DEST.mkdir(parents=True, exist_ok=True)
    head = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT,
                                   text=True).strip()
    archive = DEST / f"source-head-{head[:7]}.zip"
    if not archive.exists():
        subprocess.run(["git", "archive", "--format=zip", f"--output={archive}",
                        head, "tsuki-krkr-audit"], cwd=ROOT.parent, check=True)
    cn_source = ROOT.parent / "dialogue_extract/chinese-texts.json"
    cn_backup = DEST / "chinese-texts.json"
    if cn_backup.exists() and digest(cn_backup) != digest(cn_source):
        raise RuntimeError("Existing Chinese-source backup differs; refusing overwrite")
    if not cn_backup.exists():
        shutil.copy2(cn_source, cn_backup)

    runtime = ROOT / "runtime/run"
    runtime_zip = DEST / "pc-runtime-scripts-ui-saves.zip"
    if not runtime_zip.exists():
        with zipfile.ZipFile(runtime_zip, "w", zipfile.ZIP_DEFLATED) as z:
            for relative in ("data/system", "data/scenario", "data/image", "savedata"):
                folder = runtime / relative
                if folder.is_dir():
                    for p in local_files(folder):
                        z.write(p, p.relative_to(runtime).as_posix())
            for p in (runtime / "data").glob("*"):
                if p.is_file() and not p.is_symlink():
                    z.write(p, p.relative_to(runtime).as_posix())
    artifacts = []
    for p in (archive, cn_backup, runtime_zip):
        artifacts.append({"file": p.name, "bytes": p.stat().st_size,
                          "sha256": digest(p)})
    report = {"git_head": head, "source_game_untouched": True,
              "external_assets_included": False, "artifacts": artifacts,
              "pc_runtime_test": "not rerun; existing reports preserved"}
    (DEST / "baseline.json").write_text(json.dumps(report, ensure_ascii=False, indent=2),
                                         encoding="utf-8")
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
