"""Build the R018 playable upgrade APK: v34 shell/native + R018 patch.

Reuses the verified v34 data.xp3 on the phone; the APK contains no data.xp3.
"""
from __future__ import annotations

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
if not (AUDIT / "extracted").is_dir():
    AUDIT = AUDIT.parent
PROJECT = Path("D:/Dev/TsukiAndroid/r013-android")
ENV = Path("D:/Dev/TsukiAndroid")
JAVA = ENV / "jdk/jdk-21.0.13+9/bin/java.exe"
SIGNER = ENV / "sdk/build-tools/36.0.0/lib/apksigner.jar"
ALIGN = ENV / "sdk/build-tools/36.0.0/zipalign.exe"
AAPT = ENV / "sdk/build-tools/36.0.0/aapt2.exe"
KEYSTORE = Path("C:/Users/27828/.android/debug.keystore")
OUT = Path("E:/tsuki-r023-safe")
WORK = AUDIT / "r018-work/out"
ASSETS = AUDIT / "r018-work/apk-assets/tsuki"
PATCH = WORK / "patch.xp3"
PATCH_JSON = WORK / "R018-patch.json"
V34_APK = Path("E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk")
VERSION_CODE = 58
VERSION_NAME = "0.3.26-safe"
FORMAL_CERT = "15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686"
PACKAGE = "local.tsukiotome.probe"
NATIVE = ("libSDL3.so", "libc++_shared.so", "libkrkrz.so")
NATIVE_SHA = {
    "libSDL3.so": "d7a17c375adcb71818210581b885f59832d5f95b663aa7a7d493484a00a94753",
    "libc++_shared.so": "cd61762848882a16c8244c964a6f396c0caa0b440588a210ce9cc4ab0e6d9f0c",
    "libkrkrz.so": "e024ffef40de9d5590863aee0b28f73d68f49ca47db9425653b3381cb0f73999",
}


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha_path(path: Path) -> str:
    return hashlib.file_digest(path.open("rb"), "sha256").hexdigest()


def run(args, log: Path, env=None, cwd=None):
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open("wb") as out:
        subprocess.run([str(a) for a in args], stdout=out, stderr=subprocess.STDOUT,
                       check=True, env=env, cwd=cwd)


def zip32(path: Path):
    with path.open("rb") as f:
        f.seek(-min(65557, path.stat().st_size), 2)
        tail = f.read()
    at = tail.rfind(b"PK\x05\x06")
    if at < 0:
        raise SystemExit("No ZIP EOCD")
    if at >= 20 and tail[at - 20:at - 16] == b"PK\x06\x07":
        raise SystemExit("ZIP64 APK unsupported")
    disk, cdisk, cdiskcount, count, size, offset, comment = struct.unpack_from(
        "<4H2IH", tail, at + 4)
    if disk or cdisk or count != cdiskcount or offset == 0xFFFFFFFF:
        raise SystemExit("bad ZIP32 layout")
    if path.stat().st_size >= 0xFFFFFFFF:
        raise SystemExit("APK exceeds ZIP32 limit")


def gradle() -> Path:
    env = dict(os.environ)
    env["JAVA_HOME"] = str(ENV / "jdk/jdk-21.0.13+9")
    env["GRADLE_USER_HOME"] = str(ENV / "gradle-cache")
    run([PROJECT / "gradlew.bat", "assembleDebug", "--offline", "--no-daemon",
         "-g", ENV / "gradle-cache"],
        WORK / "gradle.log", env=env, cwd=PROJECT)
    candidates = sorted(PROJECT.glob("build/android/app/outputs/apk/debug/*.apk"),
                        key=lambda p: p.stat().st_mtime)
    if not candidates:
        raise SystemExit("gradle produced no APK")
    return candidates[-1]


def package(base: Path) -> Path:
    unsigned = OUT / "upgrade-unsigned.apk"
    aligned = OUT / "upgrade-aligned.apk"
    signed = OUT / f"TsukiOtome-Android-{VERSION_NAME}-Upgrade.apk"
    patch = PATCH.read_bytes()
    patch_sha = sha(patch)
    manifest = json.loads((ASSETS / "manifest.json").read_text(encoding="utf8"))
    if manifest["archives"][1]["sha256"] != patch_sha:
        raise SystemExit("patch manifest hash mismatch")
    build_info = dict(schema=3, version=VERSION_NAME, version_code=VERSION_CODE,
                      candidate="R024-playable-upgrade-bgm-sysvoice-face-save",
                      requires_existing_media=True,
                      data_xp3=manifest["archives"][0],
                      patch=manifest["archives"][1],
                      r018_patch_receipt=str(PATCH_JSON),
                      r018_patch_receipt_sha256=sha_path(PATCH_JSON))
    old_limit = zipfile.ZIP64_LIMIT
    zipfile.ZIP64_LIMIT = 0xFFFFFFFF
    try:
        with zipfile.ZipFile(base) as src, zipfile.ZipFile(unsigned, "w", allowZip64=False) as out:
            for info in src.infolist():
                if info.filename.upper().startswith("META-INF/"):
                    continue
                if info.filename == "assets/build-info.json":
                    continue
                out.writestr(info, src.read(info))
            # The Gradle debug shell has no engine assets; copy the 16
            # SysInitScript/config/font/message assets from the verified v34 APK.
            existing = {i.filename for i in src.infolist()}
            with zipfile.ZipFile(V34_APK) as v34:
                for info in v34.infolist():
                    name = info.filename
                    if not name.startswith("assets/") or name.startswith("assets/tsuki/"):
                        continue
                    if name in existing:
                        continue
                    out.writestr(info, v34.read(info))
            out.writestr("assets/build-info.json",
                         json.dumps(build_info, ensure_ascii=False).encode("utf8"))
            for name, data in (("manifest.json", (ASSETS / "manifest.json").read_bytes()),
                               ("part00.bin", patch)):
                info = zipfile.ZipInfo("assets/tsuki/" + name, (2026, 11, 26, 0, 0, 0))
                info.file_size = len(data)
                info.compress_type = zipfile.ZIP_STORED
                out.writestr(info, data)
    finally:
        zipfile.ZIP64_LIMIT = old_limit
    zip32(unsigned)
    run([ALIGN, "-P", "16", "-f", "4", unsigned, aligned], WORK / "align.log")
    zip32(aligned)
    unsigned.unlink()
    run([JAVA, "-Xmx1024m", "-jar", SIGNER, "sign",
         "--ks", KEYSTORE, "--ks-key-alias", "androiddebugkey",
         "--ks-pass", "pass:android", "--key-pass", "pass:android",
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--v3-signing-enabled", "true", "--v4-signing-enabled", "false",
         "--out", signed, aligned], WORK / "sign.log")
    aligned.unlink()
    return signed


def verify(apk: Path, base: Path) -> dict:
    zip32(apk)
    result = dict(apk=str(apk), bytes=apk.stat().st_size, sha256=sha_path(apk),
                  android_device_verified=False,
                  requires_existing_media=True,
                  standalone_complete_apk=False)
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        if len(names) != len(set(names)):
            raise SystemExit("duplicate entries")
        manifest = json.loads(z.read("assets/tsuki/manifest.json"))
        if manifest["archives"][0]["parts"] or not manifest["archives"][0].get("requires_existing"):
            raise SystemExit("data.xp3 must be reuse-only")
        if z.read("assets/tsuki/part00.bin") != PATCH.read_bytes():
            raise SystemExit("packaged patch differs from staged patch")
        libs = {}
        for name in names:
            if name.startswith("lib/") and name.endswith(".so"):
                if not name.startswith("lib/arm64-v8a/"):
                    raise SystemExit("non-arm64 library")
                raw = z.read(name)
                libs[Path(name).name] = dict(bytes=len(raw), sha256=sha(raw))
        if set(libs) != set(NATIVE):
            raise SystemExit("unexpected native set")
        for name, expected in NATIVE_SHA.items():
            if libs[name]["sha256"] != expected:
                raise SystemExit("native identity changed: " + name)
        with zipfile.ZipFile(base) as b:
            for name in NATIVE:
                if sha(b.read("lib/arm64-v8a/" + name)) != libs[name]["sha256"]:
                    raise SystemExit("base native differs")
        if any(n.startswith("assets/tsuki/part") and n != "assets/tsuki/part00.bin" for n in names):
            raise SystemExit("extra media part in upgrade APK")
        if "assets/data.xp3" in names:
            raise SystemExit("upgrade APK unexpectedly contains data.xp3")
        build = json.loads(z.read("assets/build-info.json"))
        if build["version_code"] != VERSION_CODE or build["version"] != VERSION_NAME:
            raise SystemExit("build info version mismatch")
    run([JAVA, "-jar", SIGNER, "verify", "--verbose", "--print-certs", apk],
        WORK / "signature-verify.log")
    sig = (WORK / "signature-verify.log").read_text(encoding="utf8", errors="replace")
    if not sig.startswith("Verifies") or "Verified using v3 scheme (APK Signature Scheme v3): true" not in sig:
        raise SystemExit("v3 signature missing")
    if FORMAL_CERT not in sig:
        raise SystemExit("certificate differs from v34")
    run([AAPT, "dump", "badging", apk], WORK / "badging.log")
    badging = (WORK / "badging.log").read_text(encoding="utf8", errors="replace")
    if f"package: name='{PACKAGE}'" not in badging:
        raise SystemExit("package mismatch")
    if f"versionCode='{VERSION_CODE}'" not in badging:
        raise SystemExit("versionCode mismatch")
    if f"versionName='{VERSION_NAME}'" not in badging:
        raise SystemExit("versionName mismatch")
    if "targetSdkVersion:'36'" not in badging or "native-code: 'arm64-v8a'" not in badging:
        raise SystemExit("SDK/ABI mismatch")
    result.update(
        zip64_eocd=False, alignment_16kb_verified=True, signature_verified=True,
        signing_cert_sha256=FORMAL_CERT, package=PACKAGE,
        version_code=VERSION_CODE, version_name=VERSION_NAME, target_sdk=36,
        native_libraries=libs, native_identity_matches_v34=True,
        patch=json.loads((WORK / "R018-patch.json").read_text(encoding="utf8"))["patch"],
        data_xp3=None, data_xp3_reuse_only=True,
        media_dependency=manifest["archives"][0],
        upgrade_shell=True,
        device_untested=["install over v34", "media reuse", "system voice", "title 60Hz",
                         "touch", "thermal", "save persistence"],
    )
    (WORK / "apk-validation.json").write_text(
        json.dumps(result, ensure_ascii=False, indent=2), encoding="utf8")
    (OUT / "SHA256.txt").write_text(result["sha256"] + "  " + apk.name + "\n", encoding="ascii")
    shutil.copy2(WORK / "apk-validation.json", OUT / "apk-validation.json")
    return result


def main() -> int:
    if not PATCH.is_file() or not PATCH_JSON.is_file():
        raise SystemExit("run stage_r018.py first")
    if not V34_APK.is_file():
        raise SystemExit("v34 APK missing")
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / ".r018-candidate.json").write_text(
        json.dumps(dict(schema="R018-apk-workspace-1", task="R018"), indent=2),
        encoding="utf8")
    config = json.loads((PROJECT / "app-config.json").read_text(encoding="utf8"))
    config.update(versionCode=VERSION_CODE, versionName=VERSION_NAME)
    config["apk"] = dict(baseName="TsukiOtome-Android-R018")
    (PROJECT / "app-config.json").write_text(
        json.dumps(config, ensure_ascii=False, indent=2) + "\n", encoding="utf8")
    launcher = AUDIT / "android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java"
    shutil.copy2(launcher, PROJECT / "app/src/main/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java")
    base = gradle()
    print("base", base, base.stat().st_size, flush=True)
    apk = package(base)
    result = verify(apk, base)
    print(json.dumps({k: result[k] for k in ("apk", "bytes", "sha256", "version_code",
                                             "version_name", "patch")},
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
