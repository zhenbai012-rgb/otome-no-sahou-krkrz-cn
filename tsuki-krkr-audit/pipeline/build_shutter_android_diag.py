#!/usr/bin/env python3
"""R005: build the standalone arm64 shutter diagnostic APK.

This script is deliberately separate from build_android_probe.ps1 and
prepare_android_build.py. Those tools stage the full probe and can rewrite the
upstream application configuration. This builder:

  * stages its own PROJECT_DIR outside D:/Dev/TsukiAndroid/probe;
  * reuses the exact prebuilt arm64 libkrkrz.so / libSDL3.so / libc++_shared.so
    from the accepted probe build (no native rebuild, no CMake invocation);
  * copies only the small Gradle/Java glue into a standalone Gradle project;
  * writes a bounded, self-contained data.xp3 with the shutter animation and its
    direct dependencies;
  * never edits the formal app-config, resources, save data or delivered APK.

The APK uses applicationId org.tsukiotome.shutterdiag, a fresh debug signature,
versionCode 5001, targetSdk 36, arm64-v8a only.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import time
import zipfile
from datetime import datetime, timedelta, timezone
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
ENV = Path(r"D:/Dev/TsukiAndroid")
PC_DATA = AUDIT / "runtime/run/data"
UPSTREAM = ENV / "krkrz_android"
PREBUILT = ENV / "probe/build/android/app/intermediates/stripped_native_libs/debug/stripDebugDebugSymbols/out/lib/arm64-v8a"
PREBUILT_FALLBACK = ENV / "probe/build/android/app/intermediates/merged_native_libs/debug/mergeDebugNativeLibs/out/lib/arm64-v8a"
SDK = ENV / "sdk"
JDK = ENV / "jdk/jdk-21.0.13+9"
BUILD_TOOLS = SDK / "build-tools/36.0.0"
NDK_BIN = SDK / "ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin"
FIXTURE = AUDIT / "android/probe/shutter_android_fixture.tjs"
JAVA_SRC = AUDIT / "android/shutterdiag/java"
DIAG_TEMPLATE = AUDIT / "android/shutterdiag"
PRODUCTION_DEFAULT = "0cf64c6f80e492ea712de548a63952d642f8fd67c664ad48631c8139569666a5"
BJT = timezone(timedelta(hours=8))

sys.path.insert(0, str(AUDIT / "pipeline"))
from verify_shutter_ab import (  # noqa: E402
    TIMES, IMAGE_A, IMAGE_B, IDENTITY, MATRIX_TINT, TINT, ADD, bench_plan,
    cases, random_table, source_alphabet, table_sha,
)
from stage_android_probe import write_xp3  # noqa: E402
from portable_scripts import encode_unicode_scripts  # noqa: E402


def now_bj() -> str:
    return datetime.now(BJT).replace(microsecond=0).isoformat()


def sha256_path(path: Path) -> str:
    h = hashlib.sha256()
    with Path(path).open("rb") as f:
        for chunk in iter(lambda: f.read(4 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def decode_text(raw: bytes) -> str:
    if raw.startswith(b"\xff\xfe"):
        return raw[2:].decode("utf-16-le")
    if raw.startswith(b"\xfe\xff"):
        return raw[2:].decode("utf-16-be")
    return raw.decode("utf-8-sig")


def tjs_literal(value, indent=0):
    pad = "  " * indent
    if value is None:
        return "void"
    if value is True:
        return "true"
    if value is False:
        return "false"
    if isinstance(value, (int, float)):
        return str(value)
    if isinstance(value, str):
        return json.dumps(value, ensure_ascii=False)
    if isinstance(value, (list, tuple)):
        if not value:
            return "[]"
        return "[" + ",".join(tjs_literal(v, indent) for v in value) + "]"
    if isinstance(value, dict):
        if not value:
            return "%[]"
        parts = []
        for k, v in value.items():
            parts.append(json.dumps(str(k), ensure_ascii=False) + " => " + tjs_literal(v, indent + 1))
        return "%[" + ",".join(parts) + "]"
    raise TypeError(type(value))


def patch_first_ks(text: str, android: bool) -> str:
    anchor = '[call storage="system/qlie_system.ks"]'
    if text.count(anchor) != 1:
        raise ValueError("first.ks system-module anchor not unique")
    text = text.replace(anchor, anchor + '[eval exp="global.SHAB_SYSTEM_READY=true"]')
    main = '[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]'
    if text.count(main) != 1:
        raise ValueError("first.ks main-call anchor not unique")
    text = text.replace(main, "[s]")
    text = text.replace('[eval exp="global.QTitle.open(true)"]', "[s]")
    if android:
        text = text.replace('[loadplugin module="wuvorbis.dll"]',
                            "; Android engine contains the Vorbis decoder natively.")
    ready_at = text.index('[eval exp="global.SHAB_SYSTEM_READY=true"]')
    stop_at = text.find("[s]", ready_at)
    if stop_at < 0 or ready_at > stop_at:
        raise ValueError("readiness marker is not before the controlled stop")
    return text


def patch_startup(text: str, android: bool) -> str:
    prelude = ""
    if android:
        text = text.replace('Plugins.link("KAGParser.dll");', 'Plugins.link("KAGParserEx.dll");')
        text = text.replace('Plugins.link("menu.dll");',
                            'Scripts.execStorage("system/android_menu_state.tjs");')
        prelude = ("// R005 standalone shutter diagnostic; PC baseline unchanged.\n"
                   "global.TsukiTouchInput=true;\nSystem.drawThreadNum=4;\n"
                   "WaveSoundBuffer.globalVolume=0;\n"
                   "global.TsukiDiagMuted=true;\n"
                   "Debug.logLocation=System.dataPath;\nDebug.startLogToFile();\n")
    else:
        prelude = ("// R005 host protocol validation only.\n"
                   "global.TsukiHostMuted=true;\nWaveSoundBuffer.globalVolume=0;\n"
                   "if(WaveSoundBuffer.globalVolume!=0)throw \"Host audio mute failed\";\n")
    return prelude + text


def ui_media_closure() -> dict[str, Path]:
    """KAG/QReader start-up UI closure without portraits or the 1.4 GB qabmp set."""
    out: dict[str, Path] = {}
    image = PC_DATA / "image"
    for path in image.iterdir():
        if path.is_file() and not path.name.startswith("cfg_"):
            out["image/" + path.name] = path
    for folder in ("message-window", "qcfg", "qcfg_extra", "qreader", "qroute", "qtitle", "ui"):
        root = image / folder
        if not root.is_dir():
            continue
        for path in root.rglob("*"):
            if path.is_file():
                out["image/" + path.relative_to(image).as_posix()] = path
    for folder in ("rule", "others", "sound"):
        root = PC_DATA / folder
        if not root.is_dir():
            continue
        for path in root.rglob("*"):
            if path.is_file():
                out[folder + "/" + path.relative_to(root).as_posix()] = path
    return out


def media_closure() -> dict[str, Path]:
    """Direct media closure of motion/シャッター縦 plus the two A/B images.

    Derived by walking only the bundle keys reachable from the shutter alias in
    qlie_abmp_data.tjs; no full media tree is copied.
    """
    rel = [
        "image/qabmp/c9a68f7daba4cc8bc7aba50cd3c7cebbbd658c2254236ed068aac141890d279e.png",
        "image/qabmp/af596dff9f978c5ab649458c56553f6a4138e5b58f0b0839a970518b367a118c.png",
        "image/qabmp/7cf19134902a5a0ab5ea0c810a236544826474364bab50a8b0565fd60245c51d.png",
        "image/qabmp/d8526dbd9a4712d2b20e93c32725672837740642f02619f993fd14df09d87ad1.png",
        "image/qabmp/ed04509511070a6372ba3cd4449387696d6a976facfe017fa2e407739c7123a3.png",
        "sound/qabmp/0cd6c5f8d16df6923804458c48d7c7bababe71650060e9dbbfc5bc30fc25b9b8.ogg",
        "data2/画像/motion/シャッター縦.b",
        "data2/画像/motion/シャッター縦__1.png",
        "data2/画像/motion/シャッター縦__2.png",
        "data2/画像/motion/シャッター縦__3.jpg",
        IMAGE_A,
        IMAGE_B,
    ]
    out = {}
    missing = []
    for name in rel:
        path = PC_DATA / name
        if not path.is_file():
            missing.append(name)
        else:
            out[name] = path
    if missing:
        raise FileNotFoundError("shutter media closure missing: " + repr(missing))
    return out


def build_payload(platform: str) -> tuple[dict[str, bytes], dict]:
    if platform not in ("android", "host"):
        raise ValueError(platform)
    cfg_info = cases()
    all_cases, tables = cfg_info
    plan = bench_plan()
    for index, entry in enumerate(plan):
        entry["seq"] = index
        entry["duration"] = 1000 if entry["phase"] == "drift" else 3000
    table_hashes = {k: table_sha(v) for k, v in tables.items()}

    config = dict(
        schema="R005-android-1" if platform == "android" else "R005-host-proto-1",
        app_id="org.tsukiotome.shutterdiag",
        version_name="R005-0.1",
        build_id="",
        canvas=[1280, 720],
        abi="arm64-v8a" if platform == "android" else "host-x86_64",
        alphabet=source_alphabet(),
        tables=tables,
        table_sha=table_hashes,
        image_a=IMAGE_A,
        image_b=IMAGE_B,
        image_a_sha256=sha256_path(PC_DATA / IMAGE_A),
        image_b_sha256=sha256_path(PC_DATA / IMAGE_B),
        times=TIMES,
        frame_count=sum(len(c["times"]) + (1 if c["kind"] == "cancel" else 0) for c in all_cases),
        bench=dict(
            duration=3000,
            drift_duration=1000,
            plan=plan,
            table_id="T1",
            image=IMAGE_A,
            matrix=IDENTITY,
            rgba=[255, 255, 255, 255],
            add=[0, 0, 0],
        ),
        cases=[
            dict(case_id=c["case_id"], kind=c["kind"], table_id=c["table_id"],
                 image_a=c["image_a"], image_b=c["image_b"], times=c["times"],
                 rebind_index=c["rebind_index"], seek=c["seek"],
                 replace_all=c["replace_all"], matrix=c["matrix"], rgba=c["rgba"], add=c["add"])
            for c in all_cases
        ],
    )

    files: dict[str, bytes] = {}
    for path in sorted((PC_DATA / "system").rglob("*")):
        if path.is_file():
            files["system/" + path.relative_to(PC_DATA / "system").as_posix()] = path.read_bytes()
    files["system/android_menu_state.tjs"] = (AUDIT / "android/probe/kag_menu_state.tjs").read_bytes()
    files["scenario/first.ks"] = patch_first_ks(decode_text((PC_DATA / "scenario/first.ks").read_bytes()),
                                                platform == "android").encode("utf-8")
    files["scenario/ui_init.ks"] = (PC_DATA / "scenario/ui_init.ks").read_bytes()
    startup = patch_startup(decode_text((PC_DATA / "startup.tjs").read_bytes()), platform == "android")
    files["startup.tjs"] = startup.encode("utf-8")
    for name in ("simhei.ttf", "simsun.ttc", "msyh.ttc"):
        src = Path("C:/Windows/Fonts") / name
        files["fonts/" + name] = src.read_bytes()
    files["fonts.json"] = json.dumps(
        {"fonts": [{"file": "fonts/" + f, "family": n}
                   for f, n in [("simhei.ttf", "SimHei"), ("simsun.ttc", "SimSun"), ("msyh.ttc", "Microsoft YaHei")]]},
        ensure_ascii=False).encode("utf-8")
    for name, path in media_closure().items():
        files[name] = path.read_bytes()
    for name, path in ui_media_closure().items():
        files[name] = path.read_bytes()

    if platform == "android":
        main_window = decode_text(files["system/MainWindow.tjs"])
        main_window = main_window.replace("class KAGWindow extends Window\n{",
                                          "class KAGWindow extends Window\n{\n    var menu;")
        main_window = main_window.replace("super.Window();",
                                          "super.Window();\n        menu = new MenuItem(this);", 1)
        if "var menu;" not in main_window:
            raise RuntimeError("KAGWindow menu compatibility patch did not match")
        files["system/MainWindow.tjs"] = main_window.encode("utf-16")
    encode_unicode_scripts(files)

    config["fixture_sha256"] = sha256_path(FIXTURE)
    config["production_sha256"] = sha256_path(AUDIT / "krkr/system/qlie_abmp.ks")
    config["runtime_production_sha256"] = sha256_path(PC_DATA / "system/qlie_abmp.ks")
    lib_dir = PREBUILT if PREBUILT.is_dir() else PREBUILT_FALLBACK
    config["engine_sha256"] = sha256_path(lib_dir / "libkrkrz.so")
    config["data_xp3_sha256"] = "external_manifest_sha256"
    config["build_id"] = "PENDING"

    after_init = "global.SD_CFG=" + tjs_literal(config) + ";\n" + FIXTURE.read_text(encoding="utf-8")
    files["AfterInit.tjs"] = after_init.encode("utf-8")
    encode_unicode_scripts(files)

    info = dict(config=config, table_hashes=table_hashes, plan=plan,
                frame_count=config["frame_count"], media=sorted(media_closure()),
                ui_media=sorted(ui_media_closure()))
    return files, info


def write_data_xp3(files: dict[str, bytes], dest: Path) -> dict:
    dest.parent.mkdir(parents=True, exist_ok=True)
    write_xp3(dest, files)
    manifest = {name: {"bytes": len(data), "sha256": sha256_bytes(data)}
                for name, data in sorted(files.items())}
    return {"path": str(dest), "bytes": dest.stat().st_size, "sha256": sha256_path(dest),
            "file_count": len(files), "files": manifest}


def stage_project(work: Path, files: dict[str, bytes], xp3: dict, info: dict, identity: dict) -> Path:
    project = work / "project"
    if project.exists():
        shutil.rmtree(project)
    (project / "app/src/main").mkdir(parents=True)
    (project / "gradle").mkdir()
    for name in ("gradlew", "gradlew.bat"):
        shutil.copy2(UPSTREAM / name, project / name)
    shutil.copy2(UPSTREAM / "gradle/wrapper/gradle-wrapper.jar", project / "gradle/gradle-wrapper.jar")
    shutil.copy2(UPSTREAM / "gradle/wrapper/gradle-wrapper.properties", project / "gradle/gradle-wrapper.properties")
    (project / "local.properties").write_text(f"sdk.dir={SDK.as_posix()}\n", encoding="ascii")
    (project / "settings.gradle").write_text((DIAG_TEMPLATE / "gradle/settings.gradle").read_text(encoding="utf-8"),
                                             encoding="utf-8")
    (project / "gradle.properties").write_text((DIAG_TEMPLATE / "gradle/gradle.properties").read_text(encoding="utf-8"),
                                               encoding="utf-8")
    build_gradle = (DIAG_TEMPLATE / "gradle/app.build.gradle").read_text(encoding="utf-8")
    build_gradle = build_gradle.replace("{{UPSTREAM}}", UPSTREAM.as_posix())
    (project / "app/build.gradle").write_text(build_gradle, encoding="utf-8")
    (project / "app/src/main/AndroidManifest.xml").write_text(
        (DIAG_TEMPLATE / "AndroidManifest.xml").read_text(encoding="utf-8"), encoding="utf-8")
    shutil.copytree(JAVA_SRC, project / "app/src/main/java", dirs_exist_ok=True)
    shutil.copytree(DIAG_TEMPLATE / "res", project / "app/src/main/res", dirs_exist_ok=True)
    lib_dir = PREBUILT if PREBUILT.is_dir() else PREBUILT_FALLBACK
    jni = project / "app/src/main/jniLibs/arm64-v8a"
    jni.mkdir(parents=True)
    native = {}
    for name in ("libkrkrz.so", "libSDL3.so", "libc++_shared.so"):
        shutil.copy2(lib_dir / name, jni / name)
        native[name] = dict(bytes=(jni / name).stat().st_size, sha256=sha256_path(jni / name),
                            source=str(lib_dir / name))
    assets = project / "app/src/main/assets"
    assets.mkdir(parents=True)
    core_res = ENV / "krkrz_dev/src/core/resource"
    for path in core_res.rglob("*"):
        if path.is_file():
            rel = path.relative_to(core_res)
            (assets / rel).parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(path, assets / rel)
    diag_assets = assets / "tsuki-shutterdiag"
    diag_assets.mkdir()
    shutil.copy2(xp3["path"], diag_assets / "data.xp3")
    identity = dict(identity)
    identity["native"] = native
    identity["data_xp3_bytes"] = xp3["bytes"]
    identity["data_xp3_sha256"] = xp3["sha256"]
    identity["data_xp3_file_count"] = xp3["file_count"]
    (diag_assets / "diag-identity.json").write_text(json.dumps(identity, ensure_ascii=False, indent=2), encoding="utf-8")
    (work / "diag-identity.json").write_text(json.dumps(identity, ensure_ascii=False, indent=2), encoding="utf-8")
    (work / "data-files.json").write_text(json.dumps(xp3["files"], ensure_ascii=False, indent=2), encoding="utf-8")
    return project


def ensure_diag_keystore(project: Path) -> Path:
    """Project-local throwaway key: never uses or modifies ~/.android."""
    store = project / "diag-debug.jks"
    if store.is_file():
        return store
    keytool = JDK / "bin/keytool.exe"
    cmd = [str(keytool), "-genkeypair", "-keystore", str(store), "-storepass", "shutterdiag",
           "-keypass", "shutterdiag", "-alias", "shutterdiag", "-keyalg", "RSA",
           "-keysize", "2048", "-validity", "3650",
           "-dname", "CN=R005 Shutter Diagnostic, O=TsukiOtome, C=CN"]
    subprocess.run(cmd, check=True, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return store


def run_gradle(project: Path, gradle_home: Path, log: Path, task="assembleDebug") -> int:
    env = dict(os.environ)
    env.update({
        "JAVA_HOME": str(JDK),
        "ANDROID_HOME": str(SDK),
        "ANDROID_SDK_ROOT": str(SDK),
        "GRADLE_USER_HOME": str(gradle_home),
        "GRADLE_OPTS": "-Dorg.gradle.daemon=false -Dfile.encoding=UTF-8",
        "PATH": f"{JDK / 'bin'};{SDK / 'platform-tools'};{env.get('PATH', '')}",
    })
    cmd = ["cmd.exe", "/c", str(UPSTREAM / "gradlew.bat"), "-p", str(project), task,
           "--console=plain", "--stacktrace", "--max-workers=4"]
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open("w", encoding="utf-8", errors="replace") as out:
        out.write("COMMAND: " + " ".join(cmd) + "\n")
        out.write("JAVA_HOME=" + env["JAVA_HOME"] + "\nGRADLE_USER_HOME=" + env["GRADLE_USER_HOME"] + "\n")
        out.flush()
        proc = subprocess.Popen(cmd, cwd=str(project), stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                env=env, text=True, encoding="utf-8", errors="replace")
        assert proc.stdout is not None
        for line in proc.stdout:
            out.write(line)
            out.flush()
        return proc.wait()


def validate_apk(apk: Path, work: Path) -> dict:
    aapt = BUILD_TOOLS / "aapt2.exe"
    zipalign = BUILD_TOOLS / "zipalign.exe"
    apksigner = BUILD_TOOLS / "apksigner.bat"
    readelf = NDK_BIN / "llvm-readelf.exe"
    result: dict = {"apk": str(apk), "bytes": apk.stat().st_size, "sha256": sha256_path(apk)}
    badging = subprocess.check_output([str(aapt), "dump", "badging", str(apk)], text=True, encoding="utf-8",
                                      errors="replace")
    result["badging_head"] = "\n".join(badging.splitlines()[:12])
    result["package"] = re.search(r"package: name='([^']+)'", badging).group(1)
    result["version_code"] = int(re.search(r"versionCode='(\d+)'", badging).group(1))
    result["version_name"] = re.search(r"versionName='([^']+)'", badging).group(1)
    result["target_sdk"] = int(re.search(r"targetSdkVersion:'(\d+)'", badging).group(1))
    result["native_code"] = re.search(r"native-code: '([^']*)'", badging).group(1) if "native-code:" in badging else ""
    result["launchable"] = re.search(r"launchable-activity: name='([^']+)'", badging).group(1) \
        if "launchable-activity:" in badging else ""
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        result["zip_entries"] = len(names)
        result["has_data_xp3"] = "assets/tsuki-shutterdiag/data.xp3" in names
        result["has_identity"] = "assets/tsuki-shutterdiag/diag-identity.json" in names
        result["libs"] = sorted(n for n in names if n.startswith("lib/"))
        result["x86_entries"] = [n for n in names if "x86" in n or "armeabi" in n]
        result["data_xp3_entry"] = next(({"file_size": i.file_size, "compress_size": i.compress_size,
                                              "compress_type": i.compress_type}
                                         for i in z.infolist()
                                         if i.filename == "assets/tsuki-shutterdiag/data.xp3"), None)
        result["top_level_bytes"] = {}
        for i in z.infolist():
            top = i.filename.split("/")[0]
            result["top_level_bytes"][top] = result["top_level_bytes"].get(top, 0) + i.file_size
    align = subprocess.run([str(zipalign), "-c", "-P", "16", "4", str(apk)], capture_output=True, text=True,
                           encoding="utf-8", errors="replace")
    result["zipalign_16k_exit"] = align.returncode
    result["zipalign_16k_stdout"] = (align.stdout + align.stderr).strip()[-2000:]
    tool_env = dict(os.environ)
    tool_env["JAVA_HOME"] = str(JDK)
    tool_env["PATH"] = f"{JDK / 'bin'};{tool_env.get('PATH', '')}"
    sign = subprocess.run(["cmd.exe", "/c", str(apksigner), "verify", "--verbose", "--print-certs", str(apk)],
                          capture_output=True, text=True, encoding="utf-8", errors="replace", env=tool_env)
    result["apksigner_exit"] = sign.returncode
    result["apksigner_stdout"] = (sign.stdout + sign.stderr).strip()[-4000:]
    extract = work / "apk-libs"
    if extract.exists():
        shutil.rmtree(extract)
    extract.mkdir(parents=True)
    with zipfile.ZipFile(apk) as z:
        for n in result["libs"]:
            if n.endswith(".so"):
                target = extract / Path(n).name
                target.write_bytes(z.read(n))
    elf = {}
    for so in sorted(extract.glob("*.so")):
        text = subprocess.check_output([str(readelf), "-l", str(so)], text=True, encoding="utf-8", errors="replace")
        aligns = re.findall(r"^\s*LOAD\s+.*?(0x[0-9a-fA-F]+)\s*$", text, re.M)
        elf[so.name] = {"load_align": aligns, "all_16k": all(int(a, 16) >= 0x4000 for a in aligns) and bool(aligns),
                        "bytes": so.stat().st_size, "sha256": sha256_path(so)}
    result["elf"] = elf
    result["expected_package"] = "org.tsukiotome.shutterdiag"
    result["package_ok"] = result["package"] == "org.tsukiotome.shutterdiag"
    result["version_ok"] = result["version_code"] == 5001 and result["version_name"] == "R005-0.1"
    result["target_ok"] = result["target_sdk"] == 36
    result["abi_ok"] = sorted(result["libs"]) == sorted(["lib/arm64-v8a/libkrkrz.so", "lib/arm64-v8a/libSDL3.so",
                                                         "lib/arm64-v8a/libc++_shared.so"])
    result["alignment_ok"] = result["zipalign_16k_exit"] == 0 and all(v["all_16k"] for v in elf.values())
    result["ok"] = bool(result["package_ok"] and result["version_ok"] and result["target_ok"] and
                        result["abi_ok"] and result["has_data_xp3"] and result["has_identity"] and
                        result["alignment_ok"] and result["apksigner_exit"] == 0 and not result["x86_entries"])
    return result


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--work", default="")
    ap.add_argument("--round", default="")
    ap.add_argument("--gradle-home", default=str(Path("D:/Projects/tsuki-otome/.local/gradle-home")))
    ap.add_argument("--platform", choices=["android", "host"], default="android")
    ap.add_argument("--stage-only", action="store_true")
    ap.add_argument("--skip-build", action="store_true")
    ap.add_argument("--export-root", default=str(ENV / "shutter-android-diagnostic"))
    args = ap.parse_args()

    stamp = datetime.now(BJT).strftime("%Y%m%d-%H%M%S")
    rnd = args.round or f"R005-android-{stamp}"
    work = Path(args.work) if args.work else Path("D:/Projects/tsuki-otome/.local") / rnd
    work.mkdir(parents=True, exist_ok=True)
    print(f"[r005] work={work}")

    files, info = build_payload(args.platform)
    xp3_path = work / "data.xp3"
    xp3 = write_data_xp3(files, xp3_path)
    print(f"[r005] data.xp3 bytes={xp3['bytes']} files={xp3['file_count']}")
    config = info["config"]
    identity = {
        "schema": "R005-diagnostic-1",
        "app_id": "org.tsukiotome.shutterdiag",
        "version_name": "R005-0.1",
        "version_code": 5001,
        "target_sdk": 36,
        "min_sdk": 29,
        "abi": "arm64-v8a",
        "canvas": "1280x720",
        "build_id": f"R005-{stamp}",
        "built_at": now_bj(),
        "host_platform": args.platform,
        "source": {
            "fixture": str(FIXTURE),
            "fixture_sha256": config["fixture_sha256"],
            "production_module": str(AUDIT / "krkr/system/qlie_abmp.ks"),
            "production_sha256": config["production_sha256"],
            "runtime_production": str(PC_DATA / "system/qlie_abmp.ks"),
            "runtime_production_sha256": config["runtime_production_sha256"],
            "production_default_planned": False,
        },
        "tables": {k: {"seed": hex(seed), "count": len(table), "sha256": info["table_hashes"][k]}
                   for (k, seed), table in zip([("T1", 0x5A17E001), ("T2", 0x5A17E002)],
                                               [random_table(0x5A17E001), random_table(0x5A17E002)])},
        "images": {"A": {"storage": IMAGE_A, "sha256": config["image_a_sha256"]},
                   "B": {"storage": IMAGE_B, "sha256": config["image_b_sha256"]}},
        "benchmark": {"plan": info["plan"], "duration_ms": 3000, "drift_ms": 1000},
        "correctness": {"cases": len(config["cases"]), "frames": info["frame_count"]},
        "expected_media": info["media"],
        "device_result": "awaiting_device",
        "android_pass_claimed": False,
    }
    config["build_id"] = identity["build_id"]
    config["data_xp3_sha256"] = xp3["sha256"]
    # rebuild AfterInit now that the data hash/build id are known
    files, info = build_payload(args.platform)
    cfg2 = info["config"]
    for key in ("build_id", "data_xp3_sha256", "engine_sha256", "fixture_sha256",
                "production_sha256", "runtime_production_sha256"):
        cfg2[key] = config[key]
    files["AfterInit.tjs"] = ("global.SD_CFG=" + tjs_literal(cfg2) + ";\n" +
                              FIXTURE.read_text(encoding="utf-8")).encode("utf-8")
    encode_unicode_scripts(files)
    xp3 = write_data_xp3(files, xp3_path)
    identity["data_xp3_sha256"] = xp3["sha256"]
    identity["data_xp3_bytes"] = xp3["bytes"]
    identity["data_xp3_file_count"] = xp3["file_count"]
    print(f"[r005] data.xp3 final sha256={xp3['sha256']}")

    project = stage_project(work, files, xp3, info, identity)
    ensure_diag_keystore(project)
    (work / "stage.json").write_text(json.dumps({
        "generated": now_bj(), "work": str(work), "project": str(project),
        "data_xp3": xp3, "identity": identity}, ensure_ascii=False, indent=2), encoding="utf-8")
    print("[r005] staged project")
    if args.stage_only or args.platform != "android":
        print(str(work))
        return 0

    build_log = work / "build.log"
    if not args.skip_build:
        code = run_gradle(project, Path(args.gradle_home), build_log)
        print(f"[r005] gradle exit={code}")
        if code != 0:
            return code
    apk_candidates = sorted(project.glob("app/build/outputs/apk/debug/*.apk"), key=lambda p: p.stat().st_mtime)
    if not apk_candidates:
        print("[r005] no APK", file=sys.stderr)
        return 2
    apk = apk_candidates[-1]
    validation = validate_apk(apk, work)
    (work / "apk-validation.json").write_text(json.dumps(validation, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[r005] apk={apk} bytes={validation['bytes']} sha256={validation['sha256']} ok={validation['ok']}")
    if not validation["ok"]:
        return 3

    # Compact round export (copied to D:/Dev/TsukiAndroid by the operator step).
    out = work / "round"
    if out.exists():
        shutil.rmtree(out)
    out.mkdir()
    shutil.copy2(apk, out / "TsukiOtome-ShutterDiag-R005-debug.apk")
    shutil.copy2(work / "apk-validation.json", out / "apk-validation.json")
    shutil.copy2(work / "data.xp3", out / "data.xp3")
    shutil.copy2(work / "diag-identity.json", out / "diag-identity.json")
    shutil.copy2(work / "data-files.json", out / "data-files.json")
    if build_log.is_file():
        shutil.copy2(build_log, out / "build.log")
    shutil.copytree(project / "app/src", out / "src", dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns("assets", "jniLibs"))
    (out / "round.json").write_text(json.dumps({
        "round": rnd, "generated": now_bj(), "work": str(work),
        "apk": str(out / "TsukiOtome-ShutterDiag-R005-debug.apk"),
        "apk_sha256": validation["sha256"], "apk_bytes": validation["bytes"],
        "data_xp3_sha256": xp3["sha256"],
        "publication_note": "diagnostic APK; device outcome awaiting_user; not the formal delivery",
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[r005] round staged at {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())