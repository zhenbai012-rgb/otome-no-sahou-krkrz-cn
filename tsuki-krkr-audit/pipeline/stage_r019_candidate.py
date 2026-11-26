"""Stage the R019 upgrade patch.

Base: the exact R018 reviewed APK's patch.xp3 (851 scripts + 24 original OGGs).
Allowlist:
  * system/qlie_title.ks       tracked R018 title + R019 preload hooks
  * system/qlie_preload.ks     new cooperative prefetch module
  * scenario/first.ks          R018 first.ks + one preload module call
  * system/tsuki_accept_config.tjs  identity 0.3.4-r019 / 36
The ABMP runtime stays the v34 CPU baseline (tracked commit 27c00dc text,
CRLF + UTF-16) and is re-verified byte-identically; the current main-tree R017
GPU experiment is never read or packaged.
"""
from __future__ import annotations

import hashlib
import json
import subprocess
import sys
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parent
sys.path.insert(0, str(HERE))
from xp3_reader import XP3Reader  # noqa: E402
from stage_integrated import write_compact  # noqa: E402

R018_APK = Path("E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk")
R018_PATCH_SHA = "f402d0aecbbc5aa076e97d304f6e65abcfda1e9351287b6ce7d5a3fe31778124"
ABMP_BASELINE_COMMIT = "27c00dc"
ABMP_V34_SHA = "cecee33df560eb736a982ddc26ae2d994531d8e4791819058c04fcabcf013e37"
OUT = AUDIT / "r019-work" / "out"
ASSETS = AUDIT / "r019-work" / "apk-assets" / "tsuki"
VERSION_NAME = "0.3.4-r019"
VERSION_CODE = 36
BUILD_ID = "R019-0.3.4-r019"


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def utf16(text: str) -> bytes:
    return b"\xff\xfe" + text.encode("utf-16-le")


def source_utf16(path: Path) -> bytes:
    return utf16(path.read_text(encoding="utf-8-sig", newline=""))


def r018_patch() -> dict[str, bytes]:
    with zipfile.ZipFile(R018_APK) as z:
        raw = z.read("assets/tsuki/part00.bin")
    if sha(raw) != R018_PATCH_SHA:
        raise SystemExit("R018 patch hash mismatch")
    r = XP3Reader(raw)
    return {n: r.read(n) for n in r.files}


def abmp_baseline() -> bytes:
    text = subprocess.check_output(
        ["git", "show", f"{ABMP_BASELINE_COMMIT}:tsuki-krkr-audit/krkr/system/qlie_abmp.ks"],
        cwd="D:/Projects/tsuki-otome").decode("utf-8-sig")
    text = text.replace("\r\n", "\n").replace("\n", "\r\n")
    raw = utf16(text)
    if sha(raw) != ABMP_V34_SHA:
        raise SystemExit("tracked v34 ABMP baseline does not reproduce the v34 bytes")
    return raw


def accept_config(files: dict[str, bytes]) -> bytes:
    text = files["system/tsuki_accept_config.tjs"].decode("utf-16")
    old = ('"version_name" => "0.3.3-r018","version_code" => 35,'
           '"build_id" => "R018-0.3.3-r018"')
    new = (f'"version_name" => "{VERSION_NAME}","version_code" => {VERSION_CODE},'
           f'"build_id" => "{BUILD_ID}"')
    if text.count(old) != 1:
        raise SystemExit("R018 acceptance identity block not found")
    text = text.replace(old, new)
    text = text.replace("// R018 acceptance identity/tables/times (generated).",
                        "// R019 acceptance identity/tables/times (generated).")
    return utf16(text)


def main() -> int:
    files = r018_patch()
    base_fp = {n: sha(v) for n, v in files.items()}
    if len(files) != 875:
        raise SystemExit(f"R018 base entry count changed: {len(files)}")

    # v34 CPU ABMP, tracked commit text, exact v34 bytes.
    abmp = abmp_baseline()
    if files["system/qlie_abmp.ks"] != abmp:
        raise SystemExit("R018 base ABMP differs from tracked v34 baseline")
    files["system/qlie_abmp.ks"] = abmp

    files["system/qlie_title.ks"] = source_utf16(AUDIT / "krkr/system/qlie_title.ks")
    files["system/qlie_preload.ks"] = source_utf16(AUDIT / "krkr/system/qlie_preload.ks")
    files["system/tsuki_accept_config.tjs"] = accept_config(files)

    first = files["scenario/first.ks"].decode("utf-16")
    anchor = '[call storage="system/qlie_abmp.ks"]'
    call = '[call storage="system/qlie_preload.ks"]'
    if first.count(anchor) != 1:
        raise SystemExit("first.ks ABMP anchor not unique")
    if call not in first:
        nl = "\r\n" if "\r\n" in first else "\n"
        first = first.replace(anchor + nl, anchor + nl + call + nl)
    files["scenario/first.ks"] = utf16(first)

    fp = {n: sha(v) for n, v in files.items()}
    added = sorted(set(fp) - set(base_fp))
    changed = sorted(n for n in base_fp if base_fp[n] != fp.get(n))
    allow_changed = {"scenario/first.ks", "system/qlie_title.ks",
                     "system/tsuki_accept_config.tjs"}
    if set(changed) != allow_changed:
        raise SystemExit("unexpected changed scripts: " + repr(changed))
    if added != ["system/qlie_preload.ks"]:
        raise SystemExit("unexpected added scripts: " + repr(added))
    media = [n for n in files if not n.endswith((".ks", ".tjs"))]
    if len(media) != 24 or not all(n.startswith("data7/ボイス/") for n in media):
        raise SystemExit("R018 voice media identity changed")
    for n in media:
        if fp[n] != base_fp[n]:
            raise SystemExit("voice media changed: " + n)

    OUT.mkdir(parents=True, exist_ok=True)
    patch = OUT / "patch.xp3"
    manifest, _ = write_compact(patch, files, compress_scripts=True)
    reader = XP3Reader(patch.read_bytes())
    if set(reader.files) != set(files):
        raise SystemExit("patch entry set mismatch")
    for name, expected in manifest.items():
        raw = reader.read(name)
        if len(raw) != expected["bytes"] or sha(raw) != expected["sha256"]:
            raise SystemExit("patch entry mismatch: " + name)
    if reader.read("system/qlie_abmp.ks") != abmp:
        raise SystemExit("packaged ABMP is not the v34 baseline")
    if sha(reader.read("system/qlie_preload.ks")) != fp["system/qlie_preload.ks"]:
        raise SystemExit("preload module payload mismatch")

    report = dict(
        schema="R019-patch-1", version_name=VERSION_NAME, version_code=VERSION_CODE,
        build_id=BUILD_ID,
        base=dict(apk=str(R018_APK), patch_sha256=R018_PATCH_SHA, entries=len(base_fp),
                  scripts=851, voices=24),
        abmp_baseline=dict(commit=ABMP_BASELINE_COMMIT,
                           path="tsuki-krkr-audit/krkr/system/qlie_abmp.ks",
                           bytes=len(abmp), sha256=sha(abmp),
                           v34_identity=True,
                           note="v34 CPU text; CRLF/UTF-16 reproduces the R018/v34 packaged bytes"),
        patch=dict(bytes=patch.stat().st_size, sha256=sha(patch.read_bytes()),
                   entries=len(files), scripts=len(fp) - len(media),
                   voices=len(media)),
        changed=changed, added=added, added_scripts=added,
        unchanged_scripts=sum(1 for n in base_fp if n not in changed),
        media_unchanged_sha256={n: fp[n] for n in media},
        fingerprint=fp, base_fingerprint=base_fp,
        first_ks_inserted=call,
        r017_abmp_excluded=True,
        r017_abmp_current_tree_sha256=sha((AUDIT / "krkr/system/qlie_abmp.ks").read_bytes()),
        data_dependency=dict(
            name="data.xp3", bytes=4206065114,
            sha256="b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56",
            parts=[], requires_existing_media=True,
            origin="verified v34 data.xp3 (phone prepared media)"),
    )
    (OUT / "R019-patch.json").write_text(json.dumps(report, ensure_ascii=False, indent=2),
                                         encoding="utf8")

    ASSETS.mkdir(parents=True, exist_ok=True)
    (ASSETS / "part00.bin").write_bytes(patch.read_bytes())
    apk_manifest = dict(
        schema=1, game_id="tsukiotome-cn", version=VERSION_NAME,
        scenarios=280, reading_units=41882, requires_existing_media=True,
        archives=[
            dict(name="data.xp3", bytes=report["data_dependency"]["bytes"],
                 sha256=report["data_dependency"]["sha256"], parts=[],
                 requires_existing=True),
            dict(name="patch.xp3", bytes=patch.stat().st_size,
                 sha256=report["patch"]["sha256"], parts=["part00.bin"]),
        ],
    )
    (ASSETS / "manifest.json").write_text(
        json.dumps(apk_manifest, ensure_ascii=False, indent=2), encoding="utf8")
    print(json.dumps(dict(patch=report["patch"], changed=changed, added=added,
                          abmp=report["abmp_baseline"], out=str(OUT)),
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())