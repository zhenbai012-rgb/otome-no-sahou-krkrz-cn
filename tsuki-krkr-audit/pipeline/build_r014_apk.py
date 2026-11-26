"""Build, align, sign and verify the R014 complete playable single APK.

Peak disk is bounded: the accepted 4.2 GB data.xp3 is streamed straight into the
new unsigned APK on the marked E: workspace, aligned, the unsigned copy is
deleted, and only then signed. The formal 0.3.0 APK and the R013 failed
candidate are never opened for writing.
"""
from __future__ import annotations

import argparse
import hashlib
import io
import json
import os
import shutil
import struct
import subprocess
import sys
import zipfile
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))

import r014_accept as R  # noqa: E402
from xp3_reader import XP3Reader  # noqa: E402

WORK = AUDIT / "build/integrated-acceptance/r014"
PAYLOAD = AUDIT / "build/integrated-acceptance/r014-payload.json"
RECEIPT = AUDIT / "build/integrated-acceptance/R014-targeted-receipt.json"
PROJECT = Path("D:/Dev/TsukiAndroid/r013-android")
OUT = Path("E:/tsuki-r014-20261126-1")
BASE_GLOB = "build/android/app/outputs/apk/debug/*.apk"
ENV = Path("D:/Dev/TsukiAndroid")
JAVA = ENV / "jdk/jdk-21.0.13+9/bin/java.exe"
SIGNER = ENV / "sdk/build-tools/36.0.0/lib/apksigner.jar"
ALIGN = ENV / "sdk/build-tools/36.0.0/zipalign.exe"
AAPT = ENV / "sdk/build-tools/36.0.0/aapt2.exe"
KEYSTORE = Path("C:/Users/27828/.android/debug.keystore")
PART = 512 * 1024 * 1024
FORMAL_CERT_SHA256 = "15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686"
FORMAL_PACKAGE = "local.tsukiotome.probe"
NATIVE = ("libSDL3.so", "libc++_shared.so", "libkrkrz.so")


def sha(path: Path) -> str:
    return hashlib.file_digest(path.open("rb"), "sha256").hexdigest()


def sha_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def run(args, log: Path):
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open("wb") as out:
        subprocess.run([str(a) for a in args], stdout=out, stderr=subprocess.STDOUT, check=True)


def zip32(path: Path):
    with path.open("rb") as f:
        f.seek(-min(65557, path.stat().st_size), 2)
        tail = f.read()
    at = tail.rfind(b"PK\x05\x06")
    assert at >= 0, "No ZIP EOCD"
    assert at < 20 or tail[at - 20:at - 16] != b"PK\x06\x07", "ZIP64 APK is unsupported"
    disk, centraldisk, countdisk, count, size, offset, comment = struct.unpack_from("<4H2IH", tail, at + 4)
    assert disk == centraldisk == 0 and count == countdisk
    assert offset != 0xFFFFFFFF and size != 0xFFFFFFFF
    assert path.stat().st_size < 0xFFFFFFFF, "APK exceeds standard ZIP32 limit"


def base_apk() -> Path:
    candidates = sorted(PROJECT.glob(BASE_GLOB), key=lambda p: p.stat().st_mtime)
    if not candidates:
        raise SystemExit("candidate base APK missing; run gradle assembleDebug first")
    return candidates[-1]


def embed(base: Path, payload: dict, dest: Path):
    stage = R.STAGE
    data = payload["archives"]["data.xp3"]
    patch = payload["archives"]["patch.xp3"]
    if sha(stage / "data.xp3") != data["sha256"]:
        raise SystemExit("accepted data.xp3 changed")
    if sha(stage / "patch.xp3") != patch["sha256"]:
        raise SystemExit("staged patch.xp3 changed")

    manifest = dict(schema=1, game_id="tsukiotome-cn", version=R.VERSION_NAME,
                    scenarios=280, reading_units=41882, archives=[])
    old_limit = zipfile.ZIP64_LIMIT
    zipfile.ZIP64_LIMIT = 0xFFFFFFFF
    try:
        with zipfile.ZipFile(base) as src, zipfile.ZipFile(dest, "w", allowZip64=False) as out:
            for info in src.infolist():
                if info.filename.upper().startswith("META-INF/") or info.filename == "assets/data.xp3":
                    continue
                raw = src.read(info)
                if info.filename == "assets/build-info.json":
                    value = dict(schema=3, version=R.VERSION_NAME, version_code=R.VERSION_CODE,
                                 candidate="R014-playable-production",
                                 native_engine_build_info=json.loads(raw),
                                 targeted_receipt=str(RECEIPT),
                                 targeted_receipt_sha256=sha(RECEIPT),
                                 payload=payload)
                    raw = json.dumps(value, ensure_ascii=False).encode("utf8")
                out.writestr(info, raw)
            covered = io.BytesIO()
            with zipfile.ZipFile(covered, "w", compression=zipfile.ZIP_DEFLATED) as source:
                for name in ("pipeline/qlie_animation.py", "licenses/CrySirror-MPL-2.0.txt"):
                    source.writestr(name, (AUDIT / name).read_bytes())
            out.writestr("assets/licenses/Migration-Source.zip", covered.getvalue())

            number = 0
            for name, record in (("data.xp3", data), ("patch.xp3", patch)):
                arc = dict(name=name, **record, parts=[])
                with (stage / name).open("rb") as f:
                    left = record["bytes"]
                    while left:
                        part = f"part{number:02d}.bin"
                        number += 1
                        amount = min(left, PART)
                        info = zipfile.ZipInfo("assets/tsuki/" + part, (2026, 11, 26, 0, 0, 0))
                        info.file_size = amount
                        info.compress_type = zipfile.ZIP_STORED
                        print("embedding", part, amount, flush=True)
                        with out.open(info, "w") as target:
                            remaining = amount
                            while remaining:
                                chunk = f.read(min(4 * 1024 * 1024, remaining))
                                assert chunk
                                target.write(chunk)
                                remaining -= len(chunk)
                        arc["parts"].append(part)
                        left -= amount
                manifest["archives"].append(arc)
            out.writestr("assets/tsuki/manifest.json",
                         json.dumps(manifest, ensure_ascii=False, indent=2).encode("utf8"))
    finally:
        zipfile.ZIP64_LIMIT = old_limit
    return manifest


def manifest_from_payload(payload: dict) -> dict:
    manifest = dict(schema=1, game_id="tsukiotome-cn", version=R.VERSION_NAME,
                    scenarios=280, reading_units=41882, archives=[])
    number = 0
    for name in ("data.xp3", "patch.xp3"):
        record = payload["archives"][name]
        arc = dict(name=name, **record, parts=[])
        left = record["bytes"]
        while left:
            arc["parts"].append(f"part{number:02d}.bin")
            number += 1
            left -= min(left, PART)
        manifest["archives"].append(arc)
    return manifest


def verify(apk: Path, manifest: dict, payload: dict, receipt: dict, base: Path) -> dict:
    zip32(apk)
    result = dict(apk=str(apk), bytes=apk.stat().st_size, sha256=sha(apk),
                  android_device_verified=False)
    script_hashes = {}
    embedded = {}
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        if len(names) != len(set(names)):
            raise SystemExit("duplicate APK entries")
        embedded_manifest = json.loads(z.read("assets/tsuki/manifest.json"))
        if embedded_manifest["archives"] != manifest["archives"]:
            raise SystemExit("embedded manifest mismatch")
        for arc in embedded_manifest["archives"]:
            h = hashlib.sha256()
            size = 0
            script = bytearray() if arc["name"] == "patch.xp3" else None
            for part in arc["parts"]:
                info = z.getinfo("assets/tsuki/" + part)
                if info.compress_type != zipfile.ZIP_STORED or info.file_size > PART:
                    raise SystemExit("bad part " + part)
                with z.open(info) as f:
                    while True:
                        chunk = f.read(4 * 1024 * 1024)
                        if not chunk:
                            break
                        h.update(chunk)
                        size += len(chunk)
                        if script is not None:
                            script.extend(chunk)
            if size != arc["bytes"] or h.hexdigest() != arc["sha256"]:
                raise SystemExit("archive identity mismatch: " + arc["name"])
            if script is not None:
                reader = XP3Reader(script)
                script_hashes = {n: sha_bytes(reader.read(n)) for n in reader.files}
                embedded = dict(
                    startup=sha_bytes(reader.read("startup.tjs")),
                    AfterInit=sha_bytes(reader.read("AfterInit.tjs")),
                    accept_config=sha_bytes(reader.read("system/tsuki_accept_config.tjs")),
                    accept_fixture=sha_bytes(reader.read("system/tsuki_accept_fixture.tjs")),
                    runtime_config=sha_bytes(reader.read("system/qlie_runtime_config.ks")),
                    planned_switch=sha_bytes(reader.read("system/qlie_abmp.ks")),
                    first_ks=sha_bytes(reader.read("scenario/first.ks")),
                )
                startup_text = reader.read("startup.tjs").decode("utf-16")
                fonts = "".join(f'Font.addFont("fonts/{n}");\n' for n in
                                ("msyh.ttc", "simsun.ttc", "simhei.ttf"))
                if not startup_text.startswith(fonts + R.startup_prefix_text()):
                    raise SystemExit("packaged startup does not inline the production prefix")
                if "typeof global.TsukiLogToFile" not in startup_text:
                    raise SystemExit("packaged guarded typeof read missing")
                if "if(global.TsukiLogToFile===true)" in startup_text:
                    raise SystemExit("packaged startup still contains the old unguarded read")
        libs = {}
        for name in names:
            if name.startswith("lib/") and name.endswith(".so"):
                if not name.startswith("lib/arm64-v8a/"):
                    raise SystemExit("non-arm64 library: " + name)
                raw = z.read(name)
                if raw[:5] != b"\x7fELF\x02":
                    raise SystemExit("not ELF64: " + name)
                libs[Path(name).name] = dict(bytes=len(raw), sha256=sha_bytes(raw))
        if set(libs) != set(NATIVE):
            raise SystemExit(f"unexpected native library set: {sorted(libs)}")
        with zipfile.ZipFile(base) as b:
            for name in NATIVE:
                raw = b.read("lib/arm64-v8a/" + name)
                if sha_bytes(raw) != libs[name]["sha256"]:
                    raise SystemExit("native library changed: " + name)
    if script_hashes != payload["android_script_fingerprint"]:
        raise SystemExit("packaged script fingerprint differs from receipt")
    if embedded != receipt["embedded"]:
        raise SystemExit("packaged script bytes differ from the targeted receipt: " +
                         repr({k: (embedded.get(k), receipt["embedded"].get(k))
                               for k in set(embedded) | set(receipt["embedded"])
                               if embedded.get(k) != receipt["embedded"].get(k)}))

    run([ALIGN, "-c", "-P", "16", "4", apk], WORK / "align-check.log")
    run([JAVA, "-Xmx1024m", "-jar", SIGNER, "verify", "--verbose", "--print-certs", apk],
        WORK / "signature-verify.log")
    sig = (WORK / "signature-verify.log").read_text(encoding="utf8", errors="replace")
    if not sig.startswith("Verifies"):
        raise SystemExit("apksigner did not verify")
    # minSdk 29: apksigner verifies v3 and reports the lower, unused schemes as
# false. v3 covers every supported API (29-36); the formal 0.3.0 APK behaves
# the same way. Do not require v2 here.
    if "Verified using v3 scheme (APK Signature Scheme v3): true" not in sig:
        raise SystemExit("missing v3 signature")
    schemes = {name: (f"Verified using {name} scheme" in sig and
                      f"Verified using {name} scheme (APK Signature Scheme {name}): true" in sig)
               for name in ("v1", "v2", "v3")}
    if FORMAL_CERT_SHA256 not in sig:
        raise SystemExit("signing certificate differs from the formal APK")
    run([AAPT, "dump", "badging", apk], WORK / "badging.log")
    badging = (WORK / "badging.log").read_text(encoding="utf8", errors="replace")
    if f"name='{FORMAL_PACKAGE}'" not in badging:
        raise SystemExit("package name mismatch")
    if f"versionCode='{R.VERSION_CODE}'" not in badging:
        raise SystemExit("versionCode mismatch")
    if "targetSdkVersion:'36'" not in badging or "native-code: 'arm64-v8a'" not in badging:
        raise SystemExit("target SDK / ABI mismatch")

    result.update(
        zip64_eocd=False,
        alignment_16kb_verified=True,
        signature_verified=True,
        signature_schemes=schemes,
        signing_cert_sha256=FORMAL_CERT_SHA256,
        package=FORMAL_PACKAGE,
        version_code=R.VERSION_CODE,
        version_name=R.VERSION_NAME,
        target_sdk=36,
        native_libraries=libs,
        native_identity_matches_base=True,
        archives=manifest["archives"],
        scripts=len(script_hashes),
        script_fingerprint_matches_receipt=True,
        embedded=embedded,
        startup_prefix=dict(
            production_prefix=str(R.STARTUP_PREFIX),
            prefix_sha256=sha(R.STARTUP_PREFIX),
            inlined_verbatim=True,
            default=False,
        ),
        after_init_inert_without_request=True,
        single_self_contained_apk=True,
        android_device_verified=False,
        device_untested=["install", "launch", "titles", "touch", "thermal", "save/load", "phone A/B gain"],
    )
    WORK.mkdir(parents=True, exist_ok=True)
    (WORK / "apk-validation.json").write_text(json.dumps(result, ensure_ascii=False, indent=2),
                                              encoding="utf8")
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "SHA256.txt").write_text(result["sha256"] + "  " + apk.name + "\n", encoding="ascii")
    shutil.copy2(WORK / "apk-validation.json", OUT / "apk-validation.json")
    return result


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--verify", type=Path)
    args = parser.parse_args()
    payload = json.loads(PAYLOAD.read_text(encoding="utf8"))
    receipt = json.loads(RECEIPT.read_text(encoding="utf8"))
    if not payload.get("ok") or not receipt.get("ok"):
        raise SystemExit("stage receipt is not ok")
    if args.verify:
        manifest = json.loads((WORK / "apk-manifest.json").read_text(encoding="utf8"))
        verify(args.verify, manifest, payload, receipt, base_apk())
        return 0

    if shutil.disk_usage("E:/").free < 14 * 1024**3:
        raise SystemExit("E: free space below 14 GiB; refusing to start")
    OUT.mkdir(parents=True, exist_ok=True)
    WORK.mkdir(parents=True, exist_ok=True)
    marker = OUT / ".r014-candidate.json"
    marker.write_text(json.dumps(dict(schema="R014-apk-workspace-1", task="R014",
                                      created=str(Path(__file__).name)), indent=2), encoding="utf8")
    base = base_apk()
    print("base", base, base.stat().st_size, flush=True)
    unsigned = OUT / "unsigned.apk"
    aligned = OUT / "aligned.apk"
    final = OUT / f"TsukiOtome-Android-{R.VERSION_NAME}-Full.apk"
    if aligned.exists():
        aligned.unlink()
    if True:
        if unsigned.is_file() and unsigned.stat().st_size > 4 * 1024**3:
            # First attempt embedded every part and failed only while writing the
            # small receipt. Reuse that stream instead of copying 4.2 GB again.
            print("reusing embedded unsigned APK", unsigned.stat().st_size, flush=True)
            manifest = manifest_from_payload(payload)
        else:
            manifest = embed(base, payload, unsigned)
        (WORK / "apk-manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2),
                                                encoding="utf8")
        zip32(unsigned)
        print("aligning", flush=True)
        run([ALIGN, "-P", "16", "-f", "4", unsigned, aligned], WORK / "align-build.log")
        zip32(aligned)
        unsigned.unlink()  # Only two current-build APK files coexist at peak.
        print("signing", flush=True)
        run([JAVA, "-Xmx1024m", "-jar", SIGNER, "sign",
             "--ks", KEYSTORE, "--ks-key-alias", "androiddebugkey",
             "--ks-pass", "pass:android", "--key-pass", "pass:android",
             "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
             "--v3-signing-enabled", "true", "--v4-signing-enabled", "false",
             "--out", final, aligned], WORK / "sign-build.log")
    result = verify(final, manifest, payload, receipt, base)
    # Only after the signed APK verifies do we remove this task's own large temps.
    for temp in (unsigned, aligned):
        if temp.exists():
            temp.unlink()
    print("VERIFIED", final, result["bytes"], result["sha256"], flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
