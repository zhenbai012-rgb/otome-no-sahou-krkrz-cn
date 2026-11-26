#!/usr/bin/env python3
"""R010: gather the delivered artifacts into one reviewable JSON manifest."""
from __future__ import annotations

import hashlib
import json
import subprocess
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
ROOT = Path(r"D:/Dev/TsukiAndroid/shutter-native-profile/R010-native-20261126-1")
DELIVERY = Path(r"D:/Dev/TsukiAndroid/shutter-native-profile/R010-android-20261126-1")
WORK = Path(r"D:/Projects/tsuki-otome/r010-android-20261126-1")
BJT = timezone(timedelta(hours=8))


def sha(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(4 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def info(path: Path) -> dict:
    return {"path": str(path), "bytes": path.stat().st_size, "sha256": sha(path)} if path.is_file() else {"path": str(path), "missing": True}


def load(path: Path, encoding="utf-8") -> dict:
    return json.loads(path.read_text(encoding=encoding))


def main() -> int:
    manifest = load(ROOT / "snapshot-manifest.json")
    identity = load(WORK / "diag-identity.json")
    validation = load(WORK / "apk-validation.json")
    selftest = load(Path(r"D:/Projects/tsuki-otome/r010-selftest.json"), encoding="utf-16")
    apk = DELIVERY / "TsukiOtome-ShutterProf-R010-debug.apk"

    def diff(a_path: Path, b_path: Path) -> dict:
        a, b = load(a_path), load(b_path)
        diff_keys = sorted(k for k in set(a) & set(b) if a[k]["sha256"] != b[k]["sha256"])
        return {"a": str(a_path), "b": str(b_path), "a_files": len(a), "b_files": len(b),
                "only_a": sorted(set(a) - set(b)), "only_b": sorted(set(b) - set(a)),
                "different": diff_keys}

    main_files = [
        "tsuki-krkr-audit/android/probe/shutter_android_fixture.tjs",
        "tsuki-krkr-audit/android/probe/R010-baseline.json",
        "tsuki-krkr-audit/android/probe/r010_probe_host_test.cpp",
        "tsuki-krkr-audit/android/shutterdiag/java/jp/wamsoft/krkrz/shutterdiag/ShutterDiagActivity.java",
        "tsuki-krkr-audit/pipeline/build_shutter_android_diag.py",
        "tsuki-krkr-audit/pipeline/run_shutter_android_host.py",
        "tsuki-krkr-audit/pipeline/r010_snapshot.py",
        "tsuki-krkr-audit/pipeline/verify_r010_profile.py",
        "tsuki-krkr-audit/docs/t3-collab/R010-native-probe.patch",
    ]
    out = {
        "schema": "R010-artifacts-1",
        "round": "R010",
        "generated_at": datetime.now(BJT).replace(microsecond=0).isoformat(),
        "task": info(AUDIT / "docs/t3-collab/R010-task-dsh-2026-11-26.md"),
        "report": info(AUDIT / "docs/t3-collab/R010-report-2026-11-26.md"),
        "baseline_commit": "b10b4f7",
        "task_commit": "725a400",
        "code_commit": "f219789",
        "main_repo_head_before_commit": "725a400",
        "provider": "deepseek-harness / acpRegistry",
        "requested_model": ["qw", "deepseek-v4.1-flash-1017"],
        "executed_model": "unknown",
        "snapshot": {
            "root": str(ROOT), "non_git": True, "marker": info(ROOT / "marker.json"),
            "manifest": info(ROOT / "snapshot-manifest.json"),
            "source_files": manifest.get("source_file_count"),
            "repositories": manifest.get("repositories"),
            "old_libkrkrz": manifest.get("old_libkrkrz"),
            "source_identity_limit": manifest.get("source_identity_limit"),
            "patch": info(ROOT / "patch/R010-native-probe.patch"),
            "patched_files": (manifest.get("patch") or {}).get("patched_files"),
        },
        "native_build": {
            "build_root": str(ROOT / "build/native"),
            "configure_log": info(ROOT / "build/configure-probe.log"),
            "build_log": info(ROOT / "build/build-probe.log"),
            "configure_command": (
                "cmake -S <snapshot>/source/krkrz_android/app/src/main/cpp -B <snapshot>/build/native "
                "-G Ninja -DCMAKE_SYSTEM_NAME=Android -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-29 "
                "-DANDROID_NDK=D:/Dev/TsukiAndroid/sdk/ndk/28.2.13676358 "
                "-DCMAKE_CXX_FLAGS=-std=c++17 -DCMAKE_BUILD_TYPE=Debug -DKRKRZ_DRAW_STATS=ON "
                "-DKRKRZ_QLIE_PROBE=ON -DKRKRZ_USE_A11Y=OFF "
                "-DVCPKG_INSTALLED_DIR=<snapshot>/deps/vcpkg_installed "
                "-DVCPKG_MANIFEST_DIR=<snapshot>/deps "
                "-DFETCHCONTENT_FULLY_DISCONNECTED=ON "
                "-DFETCHCONTENT_SOURCE_DIR_{SHEENBIDI,PICOJSON,KRKRZ_OGG,KRKRZ_VORBIS,HARFBUZZ_SOURCE}=<existing deps>"),
            "build_command": "ninja -C <snapshot>/build/native krkrz -j 8",
            "build_exit": 0,
            "unstripped_lib": info(ROOT / "build/native/out/libkrkrz.so"),
            "stripped_lib": info(ROOT / "libs-stripped/libkrkrz.so"),
            "strip_method": "Gradle stripDebugDebugSymbols on the first APK; the extracted stripped lib is the APK input and Gradle left it byte-identical on rebuild",
            "probe_symbols_in_stripped": [
                "TVPQLieProbeBegin", "TVPQLieProbeEnd", "TVPQLieProbeEmitEnter",
                "TVPQLieProbeEmitLeave", "TVPQLieProbeQuadEnter", "TVPQLieProbeQuadLeave",
                "TVPGetProfilerTickNs", "TVPResetRenderStats"],
            "gl_show_scopes_verified": ["AddShowClear", "AddShowTex", "AddShowOverlay",
                                        "AddShowPresent", "AddFrameShow"],
        },
        "default_off_check": {
            "configure_log": info(ROOT / "build/configure-off.log"),
            "objects_log": info(ROOT / "build/build-off-objects.log"),
            "configure_exit": 0,
            "objects_exit": 0,
            "objects": [
                "ThreadIntf.cpp.o", "LayerIntf.cpp.o", "SDLOGLDrawDevice.cpp.o", "SystemIntf.cpp.o"],
            "probe_class_symbols_present": False,
            "probe_strings_present": False,
            "tjs_unsupported_stubs_present": True,
            "note": "OFF still exposes getProfilerTick/qlieProbe* returning -1/0 and qlieProbeStats supported=0; no QLieProbe timing code or R010 strings are compiled.",
        },
        "apk": {
            "delivery": info(apk),
            "validation": info(DELIVERY / "apk-validation.json"),
            "identity": info(DELIVERY / "diag-identity.json"),
            "data_files": info(DELIVERY / "data-files.json"),
            "package": validation.get("package"),
            "version_code": validation.get("version_code"),
            "version_name": validation.get("version_name"),
            "target_sdk": validation.get("target_sdk"),
            "signature": "CN=R005 Shutter Diagnostic (independent diagnostic key)",
            "zipalign_16k_exit": validation.get("zipalign_16k_exit"),
            "apksigner_exit": validation.get("apksigner_exit"),
            "zip64_marker": validation.get("zip64_marker"),
            "native": identity.get("native"),
            "data_xp3_sha256": identity.get("data_xp3_sha256"),
            "data_xp3_bytes": identity.get("data_xp3_bytes"),
            "data_xp3_file_count": identity.get("data_xp3_file_count"),
            "profile": identity.get("profile"),
            "validation_ok": validation.get("ok"),
        },
        "baseline": {
            "json": info(AUDIT / "android/probe/R010-baseline.json"),
            "source": "R007 device run 20261126-135737, c1-advance-t1-ec01 sample 00 (t=0) and sample 06 (TIMES[6]=500)",
            "points": load(AUDIT / "android/probe/R010-baseline.json").get("points"),
            "a_b_png_bytes_identical": True,
        },
        "data_identity": {
            "r007_vs_r010": diff(Path(r"D:/Projects/tsuki-otome/.local/R007-android-20261126-2/data-files.json"),
                                 WORK / "data-files.json"),
            "r008_vs_r010": diff(Path(r"D:/Projects/tsuki-otome/r008-android-build-1/data-files.json"),
                                 WORK / "data-files.json"),
            "sentinel_render_functions_identical_r007_r010": [
                "newScreen", "clearScreen", "renderLive", "owner", "captureOwner",
                "beginCase", "saveCanvas"],
            "random_tables_identical": True,
            "images_identical": True,
            "qlie_abmp_identical": True,
        },
        "host_checks": {
            "probe_unit_test": {
                "source": info(AUDIT / "android/probe/r010_probe_host_test.cpp"),
                "command": "g++ -std=c++17 -O2 -I <snapshot>/source/krkrz_dev/src/core/common/utils "
                           "tsuki-krkr-audit/android/probe/r010_probe_host_test.cpp -o probe_host_test.exe -pthread",
                "exit": 0, "stdout": "R010_PROBE_TEST PASS"},
            "fixture_host_early_rejection": {
                "command": "py -3.14 -X utf8 pipeline/run_shutter_android_host.py --mode profile --round R010-host-syntax-3 --timeout 90",
                "engine_exit": 1, "timed_out": False,
                "result": "SD_CLEAN ok=0 errors=probe_unsupported; no TJS syntax exception (host engine has no probe).",
            },
            "validator_selftest": {
                "command": "py -3.14 -X utf8 pipeline/verify_r010_profile.py --selftest",
                "exit": 0, "cases": len(selftest.get("checks", {})),
                "all_pass": selftest.get("ok"),
                "summary": {k: {"expect_ok": v["expect_ok"], "ok": v["ok"], "pass": v["pass"]}
                            for k, v in selftest.get("checks", {}).items()},
            },
        },
        "device": {
            "status": "not_tested_no_device_attached",
            "adb_devices": "empty",
            "apk_not_installed": True,
            "android_pass_claimed": False,
            "single_steps": [
                "Install org.tsukiotome.shutterprof 5006 on Xiaomi14 Android16 (uninstall older shutterprof/prof only if prompted; do not touch shutterdiag or formal game).",
                "Open the app once; tap '运行 R010 分段诊断（2 哨兵 + 2×3 秒）'; keep foreground, do not touch.",
                "Wait for the app to close by itself (2 sentinels + two 3 s passes; not 3 s total).",
                "Reopen the app; tap '导出最近结果（ZIP）'; return the ZIP.",
            ],
            "expected_result_files": [
                "runs/<run>/result.trace.txt (UTF-16LE)",
                "runs/<run>/frames/sentinel_off_t0.png",
                "runs/<run>/frames/sentinel_on_t0.png",
                "runs/<run>/frames/sentinel_off_t500.png",
                "runs/<run>/frames/sentinel_on_t500.png",
                "console/console-source.json + console.logcat.txt",
                "console/app-exit-history.json / process-observation.json",
            ],
        },
        "main_repo_files": {p: info(Path(r"D:/Projects/tsuki-otome") / p) for p in main_files},
        "not_claimed": [
            "No Android run; no device pixel equivalence for the new native library.",
            "No S/R/C route selected; shares are reported only after a device profile is returned.",
            "The new library includes all current dirty source changes, not only timing changes.",
            "Old e024ff library cannot be exactly rebuilt from the current dirty trees.",
            "No full 62-frame/12-pass/Windows benchmark/old selftest rerun.",
        ],
    }
    out_path = AUDIT / "docs/t3-collab/R010-artifacts.json"
    out_path.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({"path": str(out_path), "bytes": out_path.stat().st_size,
                      "sha256": sha(out_path)}, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())