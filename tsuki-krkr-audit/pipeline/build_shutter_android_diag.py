#!/usr/bin/env python3
"""R008: build the standalone arm64 shutter diagnostic APK.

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
versionCode 5005, targetSdk 36, arm64-v8a only.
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
R010_BASELINE = AUDIT / "android/probe/R010-baseline.json"
PROFILE_APP_ID = "org.tsukiotome.shutterprof"
PROFILE_ASSET_ROOT = "tsuki-shutterprof"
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
        prelude = ("// R008 standalone shutter diagnostic; PC baseline unchanged.\n"
                   "global.TsukiTouchInput=true;\nSystem.drawThreadNum=4;\n"
                   "WaveSoundBuffer.globalVolume=0;\n"
                   "global.TsukiDiagMuted=true;\n"
                   "Debug.logLocation=System.dataPath;\nDebug.startLogToFile();\n")
    else:
        prelude = ("// R008 host protocol validation only.\n"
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


def console_engine_probe(lib_dir: Path) -> dict:
    """R008: prove whether this exact Android libkrkrz.so can write a console file.

    The Android build compiles sdl3/utils/LogImpl.cpp with TVP_USE_LOGCORE off.
    In that configuration TVPStartLogToFile / TVPSetLogLocation / TVPOnError are
    empty stubs and the LogCore file writer is not linked at all.  This probe is
    recorded in the APK assets and repeated in console-source.json so the device
    export never claims a file the engine cannot create.
    """
    so = lib_dir / "libkrkrz.so"
    if not so.is_file():
        raise FileNotFoundError(f"missing native library: {so}")
    data = so.read_bytes()
    has_filename = (b"krkr.console.log" in data
                    or "krkr.console.log".encode("utf-16-le") in data)
    has_logging_to = b"Logging to " in data or "Logging to ".encode("utf-16-le") in data
    objdump = NDK_BIN / "llvm-objdump.exe"
    readelf = NDK_BIN / "llvm-readelf.exe"
    dyn = subprocess.check_output([str(readelf), "--dyn-syms", str(so)],
                                  text=True, encoding="utf-8", errors="replace")
    found: dict[str, tuple[int, int, str]] = {}
    for line in dyn.splitlines():
        match = re.match(r"\s*\d+:\s+([0-9a-fA-F]+)\s+(\d+)\s+FUNC\s+GLOBAL\s+DEFAULT\s+\d+\s+(\S+)", line)
        if not match:
            continue
        address, size, name = int(match.group(1), 16), int(match.group(2)), match.group(3)
        for wanted in ("TVPStartLogToFile", "TVPSetLogLocation", "TVPOnError"):
            if wanted in name:
                found[wanted] = (address, size, name)
    symbols = {}
    for name in ("TVPStartLogToFile", "TVPSetLogLocation", "TVPOnError"):
        if name not in found:
            symbols[name] = {"present": False, "stub_ret": False, "instructions": 0}
            continue
        address, size, mangled = found[name]
        text = subprocess.check_output(
            [str(objdump), "-d", f"--start-address={hex(address)}",
             f"--stop-address={hex(address + max(4, size))}", str(so)],
            text=True, encoding="utf-8", errors="replace")
        body = [line for line in text.splitlines()
                if re.match(r"^\s*[0-9a-fA-F]+:\s+[0-9a-fA-F]{8}\s", line)]
        stub_ret = len(body) == 1 and "ret" in body[0]
        symbols[name] = {"present": True, "size": size, "mangled": mangled,
                         "instructions": len(body), "stub_ret": stub_ret}
    file_logging = has_filename and not all(v["stub_ret"] for v in symbols.values())
    if file_logging:
        reason = "LogCore file writer strings/symbols are present"
    else:
        reason = ("libkrkrz.so has no krkr.console.log/Logging-to strings and "
                  "TVPStartLogToFile/TVPSetLogLocation/TVPOnError are single-ret stubs; "
                  "TVP_USE_LOGCORE is mobile-off. Android engine logs go to logcat.")
    return {
        "schema": "R008-console-engine-probe-1",
        "platform": "android",
        "libkrkrz_sha256": sha256_path(so),
        "libkrkrz_bytes": so.stat().st_size,
        "has_console_filename_string": has_filename,
        "has_logging_to_string": has_logging_to,
        "symbols": symbols,
        "file_logging_supported": bool(file_logging),
        "reason": reason,
        "source": {
            "engine": str(so),
            "log_impl": str(ENV / "krkrz_dev/src/core/sdl3/utils/LogImpl.cpp"),
            "logcore": str(ENV / "krkrz_dev/src/core/common/utils/LogCore.cpp"),
            "probe_command": (f"{readelf} --dyn-syms {so}; {objdump} -d "
                          "--start-address=<sym> --stop-address=<sym+size>"),
        },
    }


def build_payload(platform: str, version_code: int = 5005,
                  version_name: str = "R008-0.1", schema: str = "",
                  small: bool = False, only_case: str = "", max_frames: int = 0, *,
                  profile: bool = False, fixture_path: str = "", app_id: str = "",
                  asset_root: str = "", lib_dir: str = "",
                  baseline: dict | None = None) -> tuple[dict[str, bytes], dict]:
    if platform not in ("android", "host"):
        raise ValueError(platform)
    fixture = Path(fixture_path) if fixture_path else FIXTURE
    app_id = app_id or (PROFILE_APP_ID if profile else "org.tsukiotome.shutterdiag")
    asset_root = asset_root or (PROFILE_ASSET_ROOT if profile else "tsuki-shutterdiag")
    cfg_info = cases()
    all_cases, tables = cfg_info
    profile_cfg = None
    if profile:
        picked = [dict(c) for c in all_cases if c["case_id"] == "c1-advance-t1-ec01"]
        if not picked:
            raise ValueError("R010 sentinel case missing")
        sentinel_case = dict(picked[0])
        # Sample 00 is t=0 and sample 06 is t=499/500 boundary; R007's c1 TIMES[6]
        # is exactly 500. Render 0..6 so the clock state at t=500 matches R007.
        sentinel_case["times"] = list(TIMES[:7])
        all_cases = [sentinel_case]
        plan = []
        if baseline is None:
            if not R010_BASELINE.is_file():
                raise FileNotFoundError("R010 sentinel baseline metadata missing: " + str(R010_BASELINE))
            baseline = json.loads(R010_BASELINE.read_text(encoding="utf-8"))
        profile_cfg = dict(
            schema="R010-profile-1",
            duration_ms=3000,
            passes=2,
            table_id="T1",
            image=IMAGE_A,
            rgba=[255, 255, 255, 255],
            add=[0, 0, 0],
            calibration_pairs=2000,
            sentinel=dict(case=sentinel_case, points=baseline["points"]),
        )
    else:
        if small:
            # One case, two frames: used only to prove the real host lifecycle and a
            # real write failure without waiting for the full 62-frame fixture.
            first = dict(all_cases[0])
            first["times"] = list(first["times"][:2])
            all_cases = [first]
        elif only_case:
            picked = [dict(c) for c in all_cases if c["case_id"] == only_case]
            if not picked:
                raise ValueError("unknown case " + only_case)
            all_cases = picked
        if max_frames > 0:
            all_cases = [dict(all_cases[0], times=list(all_cases[0]["times"])[:max_frames])]
        plan = bench_plan()
        for index, entry in enumerate(plan):
            entry["seq"] = index
            entry["duration"] = 1000 if entry["phase"] == "drift" else 3000
    table_hashes = {k: table_sha(v) for k, v in tables.items()}
    if not schema:
        if profile:
            schema = "R010-android-profile-1" if platform == "android" else "R010-host-profile-1"
        else:
            schema = ("R008-android-1" if platform == "android" else "R008-host-proto-1")
    if small:
        schema = schema + "-small"

    config = dict(
        schema=schema,
        app_id=app_id,
        version_name=version_name,
        version_code=version_code,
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
    if profile_cfg is not None:
        config["profile"] = profile_cfg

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
    if platform == "host":
        # The APK gets these from assets/; the Windows host reads them from the
        # test XP3 instead of copying a full data directory.
        core_res = ENV / "krkrz_dev/src/core/resource"
        for path in core_res.rglob("*"):
            if path.is_file():
                files[path.relative_to(core_res).as_posix()] = path.read_bytes()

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

    config["fixture_sha256"] = sha256_path(fixture)
    config["production_sha256"] = sha256_path(AUDIT / "krkr/system/qlie_abmp.ks")
    config["runtime_production_sha256"] = sha256_path(PC_DATA / "system/qlie_abmp.ks")
    active_lib_dir = None
    if platform == "android":
        active_lib_dir = Path(lib_dir) if lib_dir else (PREBUILT if PREBUILT.is_dir() else PREBUILT_FALLBACK)
        config["engine_sha256"] = sha256_path(active_lib_dir / "libkrkrz.so")
    else:
        config["engine_sha256"] = sha256_path(AUDIT / "runtime/run/tvpwin32.exe")
    config["data_xp3_sha256"] = "external_manifest_sha256"
    config["build_id"] = "PENDING"

    after_init = "global.SD_CFG=" + tjs_literal(config) + ";\n" + fixture.read_text(encoding="utf-8")
    files["AfterInit.tjs"] = after_init.encode("utf-8")
    encode_unicode_scripts(files)

    info = dict(config=config, table_hashes=table_hashes, plan=plan,
                frame_count=config["frame_count"], media=sorted(media_closure()),
                ui_media=sorted(ui_media_closure()), profile=profile_cfg,
                fixture=str(fixture), fixture_sha256=config["fixture_sha256"],
                app_id=app_id, asset_root=asset_root,
                native_lib_dir=str(active_lib_dir) if active_lib_dir else "")
    return files, info


def write_data_xp3(files: dict[str, bytes], dest: Path) -> dict:
    dest.parent.mkdir(parents=True, exist_ok=True)
    write_xp3(dest, files)
    manifest = {name: {"bytes": len(data), "sha256": sha256_bytes(data)}
                for name, data in sorted(files.items())}
    return {"path": str(dest), "bytes": dest.stat().st_size, "sha256": sha256_path(dest),
            "file_count": len(files), "files": manifest}


def prepare_payload(platform: str, work: Path, build_id: str, *,
                    version_code: int = 5005, version_name: str = "R008-0.1",
                    schema: str = "", small: bool = False,
                    only_case: str = "", max_frames: int = 0,
                    profile: bool = False, fixture_path: str = "", app_id: str = "",
                    asset_root: str = "", lib_dir: str = "",
                    baseline: dict | None = None) -> tuple[dict[str, bytes], dict, dict, dict]:
    """Build the XP3 twice so AfterInit carries the final build id.

    The XP3 container hash cannot be embedded in its own bytes. The launcher /
    host runner writes the final hash into diag/request.tjs as
    TSUKI_DIAG_DATA_SHA; the fixture emits that runtime value in SD_INPUT.
    """
    files, info = build_payload(platform, version_code=version_code,
                                version_name=version_name, schema=schema, small=small,
                                only_case=only_case, max_frames=max_frames,
                                profile=profile, fixture_path=fixture_path, app_id=app_id,
                                asset_root=asset_root, lib_dir=lib_dir, baseline=baseline)
    config = info["config"]
    app_id = info["app_id"]
    asset_root = info["asset_root"]
    fixture = Path(info["fixture"])
    config["build_id"] = build_id
    config["data_xp3_sha256"] = "pending_external_request"
    files["AfterInit.tjs"] = ("global.SD_CFG=" + tjs_literal(config) + ";\n" +
                              fixture.read_text(encoding="utf-8")).encode("utf-8")
    encode_unicode_scripts(files)
    xp3 = write_data_xp3(files, work / "data.xp3")
    identity = {
        "schema": "R010-diagnostic-1" if profile else "R008-diagnostic-1",
        "app_id": app_id,
        "asset_root": asset_root,
        "version_name": version_name,
        "version_code": version_code,
        "target_sdk": 36,
        "min_sdk": 29,
        "abi": "arm64-v8a" if platform == "android" else "host-x86_64",
        "canvas": "1280x720",
        "build_id": build_id,
        "built_at": now_bj(),
        "host_platform": platform,
        "fixture_sha256": config["fixture_sha256"],
        "source": {
            "fixture": str(fixture),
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
        "native": {"libkrkrz.so": {"sha256": config["engine_sha256"]}}
                  if platform == "host" else {},
        "expected_media": info["media"],
        "device_result": "awaiting_device",
        "android_pass_claimed": False,
        "data_xp3_sha256": xp3["sha256"],
        "data_xp3_bytes": xp3["bytes"],
        "data_xp3_file_count": xp3["file_count"],
    }
    if profile:
        identity["profile"] = {
            "schema": "R010-profile-1",
            "duration_ms": int(info["profile"]["duration_ms"]),
            "passes": int(info["profile"]["passes"]),
            "table_id": info["profile"]["table_id"],
            "image": info["profile"]["image"],
            "calibration_pairs": int(info["profile"]["calibration_pairs"]),
            "sentinel_points": info["profile"]["sentinel"]["points"],
            "sentinel_case": info["profile"]["sentinel"]["case"]["case_id"],
            "sentinel_times": info["profile"]["sentinel"]["case"]["times"],
            "planned_enabled": False,
            "capture": "none",
            "overlay": False,
        }
    else:
        identity["benchmark"] = {"plan": info["plan"], "duration_ms": 3000, "drift_ms": 1000}
        identity["correctness"] = {"cases": len(config["cases"]), "frames": info["frame_count"]}
    (work / "diag-identity.json").write_text(json.dumps(identity, ensure_ascii=False, indent=2),
                                            encoding="utf-8")
    (work / "data-files.json").write_text(json.dumps(xp3["files"], ensure_ascii=False, indent=2),
                                         encoding="utf-8")
    return files, info, xp3, identity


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
    build_gradle = build_gradle.replace("applicationId 'org.tsukiotome.shutterdiag'",
                                        f"applicationId '{identity['app_id']}'")
    build_gradle = build_gradle.replace("versionCode 5005", f"versionCode {identity['version_code']}")
    build_gradle = build_gradle.replace("versionName 'R008-0.1'",
                                        f"versionName '{identity['version_name']}'")
    (project / "app/build.gradle").write_text(build_gradle, encoding="utf-8")
    (project / "app/src/main/AndroidManifest.xml").write_text(
        (DIAG_TEMPLATE / "AndroidManifest.xml").read_text(encoding="utf-8"), encoding="utf-8")
    shutil.copytree(JAVA_SRC, project / "app/src/main/java", dirs_exist_ok=True)
    shutil.copytree(DIAG_TEMPLATE / "res", project / "app/src/main/res", dirs_exist_ok=True)
    lib_dir = Path(info["native_lib_dir"]) if info.get("native_lib_dir") else (PREBUILT if PREBUILT.is_dir() else PREBUILT_FALLBACK)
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
    diag_assets = assets / identity["asset_root"]
    diag_assets.mkdir()
    shutil.copy2(xp3["path"], diag_assets / "data.xp3")
    identity = dict(identity)
    identity["native"] = native
    identity["data_xp3_bytes"] = xp3["bytes"]
    identity["data_xp3_sha256"] = xp3["sha256"]
    identity["data_xp3_file_count"] = xp3["file_count"]
    # R008: record exactly why the Android engine cannot create a console file,
    # and what the real console source is (app-scoped logcat).
    console_probe = console_engine_probe(lib_dir)
    identity["console_engine"] = console_probe
    (diag_assets / "console-engine.json").write_text(
        json.dumps(console_probe, ensure_ascii=False, indent=2), encoding="utf-8")
    (work / "console-engine.json").write_text(
        json.dumps(console_probe, ensure_ascii=False, indent=2), encoding="utf-8")
    (diag_assets / "diag-identity.json").write_text(json.dumps(identity, ensure_ascii=False, indent=2), encoding="utf-8")
    (work / "diag-identity.json").write_text(json.dumps(identity, ensure_ascii=False, indent=2), encoding="utf-8")
    (work / "data-files.json").write_text(json.dumps(xp3["files"], ensure_ascii=False, indent=2), encoding="utf-8")
    return project


def ensure_diag_keystore(project: Path) -> Path:
    """Reuse one project-external debug key so R006 updates the R005 install.

    The key never lives in ~/.android and is never the formal game signature.
    """
    store = project / "diag-debug.jks"
    if store.is_file():
        return store
    stable = Path("D:/Projects/tsuki-otome/.local/shutterdiag-signing/diag-debug.jks")
    r005 = Path("D:/Projects/tsuki-otome/.local/R005-android-20261126-1/project/diag-debug.jks")
    if stable.is_file():
        store.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(stable, store)
        return store
    if r005.is_file():
        stable.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(r005, stable)
        shutil.copy2(stable, store)
        return store
    stable.parent.mkdir(parents=True, exist_ok=True)
    keytool = JDK / "bin/keytool.exe"
    cmd = [str(keytool), "-genkeypair", "-keystore", str(stable), "-storepass", "shutterdiag",
           "-keypass", "shutterdiag", "-alias", "shutterdiag", "-keyalg", "RSA",
           "-keysize", "2048", "-validity", "3650",
           "-dname", "CN=R005 Shutter Diagnostic, O=TsukiOtome, C=CN"]
    subprocess.run(cmd, check=True, capture_output=True, text=True, encoding="utf-8", errors="replace")
    shutil.copy2(stable, store)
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
           "--console=plain", "--stacktrace", "--max-workers=4", "--no-watch-fs"]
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


def _formal_stat(path: Path) -> dict:
    if not path.is_file():
        return dict(exists=False, bytes=None, mtime=None, sha256=None)
    size = path.stat().st_size
    return dict(exists=True, bytes=size, mtime=path.stat().st_mtime,
                sha256=sha256_path(path) if size < 50 * 1024 * 1024 else None)


def _has_zip64_marker(path: Path) -> bool:
    with path.open("rb") as handle:
        handle.seek(0, 2)
        size = handle.tell()
        handle.seek(max(0, size - 4096))
        tail = handle.read()
    return b"PK\x06\x06" in tail or b"PK\x06\x07" in tail


def validate_apk(apk: Path, work: Path) -> dict:
    aapt = BUILD_TOOLS / "aapt2.exe"
    zipalign = BUILD_TOOLS / "zipalign.exe"
    apksigner = BUILD_TOOLS / "apksigner.bat"
    readelf = NDK_BIN / "llvm-readelf.exe"
    identity_path = work / "diag-identity.json"
    identity = json.loads(identity_path.read_text(encoding="utf-8")) if identity_path.is_file() else {}
    asset_root = identity.get("asset_root", "tsuki-shutterdiag")
    asset_prefix = f"assets/{asset_root}/"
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
        result["has_data_xp3"] = asset_prefix + "data.xp3" in names
        result["has_identity"] = asset_prefix + "diag-identity.json" in names
        result["has_console_engine"] = asset_prefix + "console-engine.json" in names
        if result["has_console_engine"]:
            try:
                probe = json.loads(z.read(asset_prefix + "console-engine.json"))
                result["console_engine_file_logging_supported"] = bool(
                    probe.get("file_logging_supported"))
                result["console_engine_stubs"] = {
                    k: bool((v or {}).get("stub_ret"))
                    for k, v in (probe.get("symbols") or {}).items()}
                result["console_engine_ok"] = (
                    not probe.get("file_logging_supported")
                    and all(result["console_engine_stubs"].values())
                    and (probe.get("libkrkrz_sha256")
                         == (identity.get("native", {}).get("libkrkrz.so", {}) or {}).get("sha256")))
            except (ValueError, KeyError) as exc:
                result["console_engine_error"] = str(exc)
                result["console_engine_ok"] = False
        else:
            result["console_engine_ok"] = False
        result["libs"] = sorted(n for n in names if n.startswith("lib/"))
        result["x86_entries"] = [n for n in names if "x86" in n or "armeabi" in n]
        result["data_xp3_entry"] = next(({"file_size": i.file_size, "compress_size": i.compress_size,
                                              "compress_type": i.compress_type}
                                         for i in z.infolist()
                                         if i.filename == asset_prefix + "data.xp3"), None)
        data_bytes = z.read(asset_prefix + "data.xp3") if result["has_data_xp3"] else b""
        result["data_xp3_actual_sha256"] = sha256_bytes(data_bytes)
        result["data_identity_ok"] = bool(identity.get("data_xp3_sha256")
                                          and result["data_xp3_actual_sha256"] == identity["data_xp3_sha256"])
        try:
            from xp3_reader import XP3Reader
            inner = XP3Reader(data_bytes)
            result["after_init_present"] = "AfterInit.tjs" in inner.files
            after = decode_text(inner.read("AfterInit.tjs")) if result["after_init_present"] else ""
            fixture_path = Path(identity.get("source", {}).get("fixture") or FIXTURE)
            fixture = fixture_path.read_text(encoding="utf-8")
            result["fixture_embedded"] = fixture in after
            result["fixture_identity_ok"] = bool(identity.get("source", {}).get("fixture_sha256")
                                                and sha256_path(fixture_path) == identity["source"]["fixture_sha256"])
        except Exception as exc:
            result["xp3_read_error"] = str(exc)
            result["after_init_present"] = False
            result["fixture_embedded"] = False
            result["fixture_identity_ok"] = False
        native_identity = identity.get("native", {})
        result["native_identity_ok"] = all(
            native_identity.get(name, {}).get("sha256") == sha256_bytes(z.read("lib/arm64-v8a/" + name))
            for name in ("libkrkrz.so", "libSDL3.so", "libc++_shared.so")
            if "lib/arm64-v8a/" + name in names)
        result["zip64_marker"] = _has_zip64_marker(apk)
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
    result["expected_package"] = identity.get("app_id", "org.tsukiotome.shutterdiag")
    result["package_ok"] = result["package"] == result["expected_package"]
    result["version_ok"] = (result["version_code"] == identity.get("version_code", 5005)
                            and result["version_name"] == identity.get("version_name", "R008-0.1"))
    result["target_ok"] = result["target_sdk"] == 36
    result["cert_ok"] = "CN=R005 Shutter Diagnostic" in result["apksigner_stdout"]
    result["v2_ok"] = "APK Signature Scheme v2): true" in result["apksigner_stdout"]
    result["abi_ok"] = sorted(result["libs"]) == sorted(["lib/arm64-v8a/libkrkrz.so", "lib/arm64-v8a/libSDL3.so",
                                                         "lib/arm64-v8a/libc++_shared.so"])
    result["alignment_ok"] = result["zipalign_16k_exit"] == 0 and all(v["all_16k"] for v in elf.values())
    prof = identity.get("profile")
    if prof:
        pts = prof.get("sentinel_points") or []
        result["profile_identity_ok"] = bool(
            prof.get("schema") == "R010-profile-1"
            and int(prof.get("duration_ms", 0)) == 3000
            and int(prof.get("passes", 0)) == 2
            and prof.get("planned_enabled") is False
            and prof.get("capture") == "none"
            and prof.get("overlay") is False
            and len(pts) == 2
            and all(len(str(p.get("sha256", ""))) == 64 and p.get("source") for p in pts)
            and [int(p.get("time_ms", -1)) for p in pts] == [0, 500])
    else:
        result["profile_identity_ok"] = True
    result["ok"] = bool(result["package_ok"] and result["version_ok"] and result["target_ok"] and
                        result["abi_ok"] and result["has_data_xp3"] and result["has_identity"] and
                        result["has_console_engine"] and result["console_engine_ok"] and
                        result["data_identity_ok"] and result["fixture_identity_ok"] and
                        result["fixture_embedded"] and result["native_identity_ok"] and
                        result["profile_identity_ok"] and
                        not result["zip64_marker"] and result["cert_ok"] and result["v2_ok"] and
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
    ap.add_argument("--version-code", type=int, default=None)
    ap.add_argument("--version-name", default="")
    ap.add_argument("--schema", default="")
    ap.add_argument("--small", action="store_true")
    ap.add_argument("--only-case", default="")
    ap.add_argument("--max-frames", type=int, default=0)
    ap.add_argument("--profile", action="store_true")
    ap.add_argument("--fixture", default="")
    ap.add_argument("--app-id", default="")
    ap.add_argument("--asset-root", default="")
    ap.add_argument("--lib-dir", default="")
    ap.add_argument("--baseline-json", default="")
    args = ap.parse_args()

    baseline = None
    if args.baseline_json:
        baseline = json.loads(Path(args.baseline_json).read_text(encoding="utf-8"))
    if args.profile:
        version_code = 5006 if args.version_code is None else args.version_code
        version_name = args.version_name or "R010-0.1"
        app_id = args.app_id or PROFILE_APP_ID
        asset_root = args.asset_root or PROFILE_ASSET_ROOT
    else:
        version_code = 5005 if args.version_code is None else args.version_code
        version_name = args.version_name or "R008-0.1"
        app_id = args.app_id
        asset_root = args.asset_root

    stamp = datetime.now(BJT).strftime("%Y%m%d-%H%M%S")
    tag = "R010" if args.profile else "R008"
    rnd = args.round or f"{tag}-android-{stamp}"
    work = Path(args.work) if args.work else Path("D:/Projects/tsuki-otome/.local") / rnd
    work.mkdir(parents=True, exist_ok=True)
    print(f"[{tag.lower()}] work={work}")

    files, info, xp3, identity = prepare_payload(
        args.platform, work, f"{tag}-{stamp}", version_code=version_code,
        version_name=version_name, schema=args.schema, small=args.small,
        only_case=args.only_case, max_frames=args.max_frames, profile=args.profile,
        fixture_path=args.fixture, app_id=app_id, asset_root=asset_root,
        lib_dir=args.lib_dir, baseline=baseline)
    xp3_path = work / "data.xp3"
    print(f"[{tag.lower()}] data.xp3 bytes={xp3['bytes']} files={xp3['file_count']} sha256={xp3['sha256']}")

    project = stage_project(work, files, xp3, info, identity)
    ensure_diag_keystore(project)
    (work / "stage.json").write_text(json.dumps({
        "generated": now_bj(), "work": str(work), "project": str(project),
        "data_xp3": xp3, "identity": identity}, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[{tag.lower()}] staged project")
    if args.stage_only or args.platform != "android":
        print(str(work))
        return 0

    formal_paths = [ENV / "probe/app-config.json", UPSTREAM / "app-config.json",
                    Path("D:/Game/TsukiOtome_Android_Full/0.3.0-integrated/TsukiOtome-Android-0.3.0-Full.apk")]
    formal_before = {str(path): _formal_stat(path) for path in formal_paths}

    build_log = work / "build.log"
    if not args.skip_build:
        code = run_gradle(project, Path(args.gradle_home), build_log)
        print(f"[{tag.lower()}] gradle exit={code}")
        if code != 0:
            return code
    apk_candidates = sorted(project.glob("app/build/outputs/apk/debug/*.apk"), key=lambda p: p.stat().st_mtime)
    if not apk_candidates:
        print(f"[{tag.lower()}] no APK", file=sys.stderr)
        return 2
    apk = apk_candidates[-1]
    validation = validate_apk(apk, work)
    formal_after = {str(path): _formal_stat(path) for path in formal_paths}
    validation["formal_before"] = formal_before
    validation["formal_after"] = formal_after
    validation["formal_untouched"] = all(
        formal_before[key].get("sha256") == formal_after[key].get("sha256")
        and formal_before[key].get("mtime") == formal_after[key].get("mtime")
        for key in formal_before)
    validation["ok"] = bool(validation["ok"] and validation["formal_untouched"])
    (work / "apk-validation.json").write_text(json.dumps(validation, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[{tag.lower()}] apk={apk} bytes={validation['bytes']} sha256={validation['sha256']} ok={validation['ok']}")
    if not validation["ok"]:
        return 3

    # Compact round export (copied to D:/Dev/TsukiAndroid by the operator step).
    out = work / "round"
    if out.exists():
        shutil.rmtree(out)
    out.mkdir()
    apk_name = (f"TsukiOtome-ShutterProf-{tag}-debug.apk" if args.profile
                else "TsukiOtome-ShutterDiag-R008-debug.apk")
    shutil.copy2(apk, out / apk_name)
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
        "apk": str(out / apk_name),
        "apk_sha256": validation["sha256"], "apk_bytes": validation["bytes"],
        "data_xp3_sha256": xp3["sha256"],
        "publication_note": "diagnostic APK; device outcome awaiting_user; not the formal delivery",
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[{tag.lower()}] round staged at {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())