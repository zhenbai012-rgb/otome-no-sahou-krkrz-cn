"""Shared build inputs for the R013 playable production candidate.

Production sources (git):
  krkr/system/qlie_abmp.ks          R012 planned switch + setter (byte-identical algorithm)
  krkr/system/qlie_runtime_config.ks R013 narrow startup config loader (default false)
  pipeline/stage_run.py             emits first.ks module call + acceptance guard

Acceptance assets (git, only active with accept/request.tjs):
  android/probe/accept_afterinit.tjs   dispatcher installed as AfterInit.tjs
  android/probe/tsuki_accept_fixture.tjs  generated fixed-trajectory/correctness fixture
  (generated) system/tsuki_accept_config.tjs  identity/tables/times, written by this module
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
RUNTIME = AUDIT / "runtime/run/data"
PC_DATA = AUDIT / "runtime/run/data"
STAGE = Path("D:/Dev/TsukiAndroid/probe/integrated")
WORK = AUDIT / "build/integrated-acceptance"

APP_ID = "local.tsukiotome.probe"
VERSION_CODE = 33
VERSION_NAME = "0.3.1-r013"
BUILD_ID = "R013-0.3.1-r013"
ENGINE_LIB = Path("D:/Dev/TsukiAndroid/r013-android/app/src/main/jniLibs/arm64-v8a/libkrkrz.so")
FIXTURE = AUDIT / "android/probe/tsuki_accept_fixture.tjs"
DISPATCHER = AUDIT / "android/probe/accept_afterinit.tjs"

PRODUCTION_SOURCE = AUDIT / "krkr/system/qlie_abmp.ks"
PRODUCTION_RUNTIME = RUNTIME / "system/qlie_abmp.ks"
CONFIG_SOURCE = AUDIT / "krkr/system/qlie_runtime_config.ks"
CONFIG_RUNTIME = RUNTIME / "system/qlie_runtime_config.ks"

# The exact R012 fixed arrays; hashes must match the accepted R012 evidence.
R012_TIMES_SHA256 = "e1afa6c4ff14906278c37999701226051a4514303c5e5028c74476157cdb1fac"
R012_DRIFT_SHA256 = "f974c96d7863c3a7e3f7cc04064f193357a09ae7349b2947e5c1c0f213fadb01"


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_path(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(4 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def tjs_literal(value, indent: int = 0) -> str:
    pad = " " * indent
    if value is None:
        return "void"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (int, float)):
        return repr(value)
    if isinstance(value, str):
        # TJS has no \uXXXX escape in string literals; the XP3 script is UTF-16LE,
        # so real Unicode characters must be emitted.
        return json.dumps(value, ensure_ascii=False)
    if isinstance(value, list):
        if not value:
            return "[]"
        return "[" + ",".join(tjs_literal(v, indent) for v in value) + "]"
    if isinstance(value, dict):
        if not value:
            return "%[]"
        parts = [json.dumps(str(k), ensure_ascii=False) + " => " + tjs_literal(v, indent + 1)
                 for k, v in value.items()]
        return "%[" + ",".join(parts) + "]"
    raise TypeError(type(value))


def unicode_script(text: str) -> bytes:
    """Scripts inside the XP3 are UTF-16LE with BOM, matching the accepted APK."""
    return b"\xff\xfe" + text.encode("utf-16-le")


def build_config() -> dict:
    from verify_shutter_ab import (
        ADD, IDENTITY, IMAGE_A, IMAGE_B, MATRIX_TINT, TINT,
        bench_plan, bench_times, cases, drift_times, random_table, source_alphabet, table_sha,
    )

    times = bench_times()
    drift = drift_times()
    times_sha = sha256_bytes(json.dumps(times).encode("utf8"))
    drift_sha = sha256_bytes(json.dumps(drift).encode("utf8"))
    if times_sha != R012_TIMES_SHA256 or drift_sha != R012_DRIFT_SHA256:
        raise SystemExit(f"R012 fixed array hash mismatch: {times_sha} {drift_sha}")

    all_cases, tables = cases()
    plan = bench_plan()
    for index, entry in enumerate(plan):
        entry["seq"] = index
        entry["duration"] = 1000 if entry["phase"] == "drift" else 3000

    payload = json.loads((WORK / "integrated-payload.json").read_text(encoding="utf-8"))
    if not payload.get("ok"):
        raise SystemExit("accepted integrated payload receipt is not ok")

    return dict(
        schema="R013-android-accept-1",
        app_id=APP_ID,
        version_name=VERSION_NAME,
        version_code=VERSION_CODE,
        build_id=BUILD_ID,
        canvas=[1280, 720],
        abi="arm64-v8a",
        alphabet=source_alphabet(),
        tables=tables,
        table_sha={k: table_sha(v) for k, v in tables.items()},
        image_a=IMAGE_A,
        image_b=IMAGE_B,
        image_a_sha256=sha256_path(PC_DATA / IMAGE_A),
        image_b_sha256=sha256_path(PC_DATA / IMAGE_B),
        times=times,
        frame_count=sum(len(c["times"]) + (1 if c["kind"] == "cancel" else 0) for c in all_cases),
        fixture_sha256=sha256_path(FIXTURE),
        production_sha256=sha256_path(PRODUCTION_SOURCE),
        runtime_production_sha256=sha256_path(PRODUCTION_RUNTIME),
        engine_sha256=sha256_path(ENGINE_LIB),
        data_xp3_sha256=payload["archives"]["data.xp3"]["sha256"],
        data_xp3_bytes=payload["archives"]["data.xp3"]["bytes"],
        bench=dict(
            duration=3000,
            drift_duration=1000,
            plan=plan,
            table_id="T1",
            image=IMAGE_A,
            matrix=IDENTITY,
            rgba=[255, 255, 255, 255],
            add=[0, 0, 0],
            fixed_times=times,
            fixed_drift_times=drift,
            fixed_times_sha256=times_sha,
            fixed_drift_sha256=drift_sha,
        ),
        cases=[
            dict(case_id=c["case_id"], kind=c["kind"], table_id=c["table_id"],
                 image_a=c["image_a"], image_b=c["image_b"], times=c["times"],
                 rebind_index=c["rebind_index"], seek=c["seek"],
                 replace_all=c["replace_all"], matrix=c["matrix"], rgba=c["rgba"], add=c["add"])
            for c in all_cases
        ],
    )


def config_script(config: dict) -> bytes:
    text = ("// R013 acceptance identity/tables/times (generated). Fixed arrays are the\n"
            "// accepted R012 arrays; hashes are checked at build time and logged on device.\n"
            "global.SD_CFG=" + tjs_literal(config) + ";\n")
    return unicode_script(text)