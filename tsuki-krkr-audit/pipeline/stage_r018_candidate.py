"""Stage the R018 upgrade patch from the verified v34 patch plus the R018 allowlist.

Nothing from the current main-tree R016/R017 qlie_abmp.ks is used: every one of
the 849 v34 scripts is kept byte-identical unless it is listed here.
"""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import r018_host as H  # noqa: E402
from stage_integrated import write_compact  # noqa: E402
from xp3_reader import XP3Reader  # noqa: E402

OUT = H.AUDIT / "r018-work" / "out"
ASSETS = H.AUDIT / "r018-work" / "apk-assets" / "tsuki"
VERSION_NAME = "0.3.26-safe"
VERSION_CODE = 58
BUILD_ID = "R042-0.3.26-safe"


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def accept_config() -> bytes:
    files = H.v34_scripts()
    text = H.text(files["system/tsuki_accept_config.tjs"])
    old = ('"version_name" => "0.3.2-r014","version_code" => 34,'
           '"build_id" => "R014-0.3.2-r014"')
    new = (f'"version_name" => "{VERSION_NAME}","version_code" => {VERSION_CODE},'
           f'"build_id" => "{BUILD_ID}"')
    if text.count(old) != 1:
        raise SystemExit("v34 accept config identity block not found")
    text = text.replace(old, new)
    text = text.replace("// R014 acceptance identity/tables/times (generated).",
                        "// R018 acceptance identity/tables/times (generated).")
    return H.utf16(text)


def main() -> int:
    files, meta = H.build_patch()
    files["system/tsuki_accept_config.tjs"] = accept_config()
    v34 = H.v34_scripts()
    fingerprints = {n: sha(v) for n, v in files.items()}
    v34_fp = {n: sha(v) for n, v in v34.items()}
    added = sorted(set(fingerprints) - set(v34_fp))
    added_scripts = [n for n in added if n.endswith((".ks", ".tjs"))]
    added_media = [n for n in added if not n.endswith((".ks", ".tjs"))]
    changed = sorted(n for n in v34_fp if v34_fp[n] != fingerprints.get(n))
    allow = {
        "scenario/first.ks", "startup.tjs", "system/config.ks",
        "system/source_config.ks", "system/qlie_title.ks",
        "system/qlie_audio.ks", "system/qlie_reader.ks", "system/qlie_faces.ks",
        "system/qlie_routes.ks", "system/saveload.ks",
        "system/tsuki_accept_config.tjs",
    }
    if set(changed) != allow:
        raise SystemExit("unexpected changed scripts: " + repr(changed))
    if added_scripts != ["system/qlie_sysvoice.ks", "system/qlie_sysvoice_data.tjs"]:
        raise SystemExit("unexpected added scripts: " + repr(added_scripts))
    if len(added_media) != 24 or not all(n.startswith("data7/ボイス/") for n in added_media):
        raise SystemExit("unexpected added media: " + repr(added_media))
    if v34_fp["system/qlie_abmp.ks"] != fingerprints["system/qlie_abmp.ks"]:
        raise SystemExit("R017 qlie_abmp experiment leaked into the package")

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

    report = dict(
        schema="R018-patch-1",
        version_name=VERSION_NAME, version_code=VERSION_CODE, build_id=BUILD_ID,
        v34_apk=str(H.V34_APK),
        v34_patch_script_count=len(v34_fp),
        patch=dict(bytes=patch.stat().st_size, sha256=sha(patch.read_bytes()),
                   entries=len(files), scripts=len(fingerprints)),
        unchanged_scripts=sum(1 for n in v34_fp if n not in changed),
        changed=changed, added=added, added_scripts=added_scripts,
        added_media=added_media,
        v34_fingerprint=v34_fp, fingerprint=fingerprints,
        r017_abmp_excluded=v34_fp["system/qlie_abmp.ks"],
        voices=meta["voices"],
        voice_archive="patch.xp3",
        data_dependency=dict(
            name="data.xp3", bytes=4206065114,
            sha256="b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56",
            parts=[], requires_existing_media=True,
            origin="verified v34 data.xp3 (phone prepared media)"),
        first_ks_inserted='[call storage="system/qlie_sysvoice.ks"]',
        startup_voice_mounts=["data7/", "data7/ボイス/"],
    )
    (OUT / "R018-patch.json").write_text(json.dumps(report, ensure_ascii=False, indent=2),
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
                          voices=len(meta["voices"]), out=str(OUT)),
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())