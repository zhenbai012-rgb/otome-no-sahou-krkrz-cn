#!/usr/bin/env python3
"""Run the R006 shutter diagnostic fixture on the isolated Windows host.

This is protocol/lifecycle evidence only. It is not Android evidence and its
timings are not used for a Windows performance decision.

Examples:
  py -3.14 -X utf8 pipeline/run_shutter_android_host.py --mode correctness --round R006-host-correctness
  py -3.14 -X utf8 pipeline/run_shutter_android_host.py --mode benchmark --round R006-host-benchmark
  py -3.14 -X utf8 pipeline/run_shutter_android_host.py --mode correctness --small --round R006-host-small
  py -3.14 -X utf8 pipeline/run_shutter_android_host.py --mode correctness --small --inject result-dir --round R006-host-writefail
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import time
from datetime import datetime, timedelta, timezone
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
import build_shutter_android_diag as builder  # noqa: E402
from host_process import wait_engine  # noqa: E402

BJT = timezone(timedelta(hours=8))
ROOT = AUDIT / "runtime/run"
ENGINE = ROOT / "tvpwin32.exe"
PLUGIN = ROOT / "plugin"


def now_bj() -> str:
    return datetime.now(BJT).replace(microsecond=0).isoformat()


def sha256_path(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(4 * 1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def decode_console(path: Path) -> str:
    raw = path.read_bytes()
    if raw.startswith(b"\xff\xfe"):
        return raw[2:].decode("utf-16-le", errors="replace")
    if raw.startswith(b"\xfe\xff"):
        return raw[2:].decode("utf-16-be", errors="replace")
    return raw.decode("utf-8", errors="replace")


def write_console_source(run_dir: Path, run_id: str, mode: str, console_path: Path,
                         identity: dict) -> None:
    source = dict(
        schema="R008-console-source-1", run=run_id, mode=mode,
        generated_at=now_bj(), platform="host",
        engine_file_logging=dict(
            supported=True,
            reason="Windows host uses LogCore (TVP_USE_LOGCORE on); krkr.console.log is a real file",
            evidence=identity.get("console_engine", {})),
        file_search=[dict(path=str(console_path), exists=console_path.is_file(),
                          bytes=console_path.stat().st_size if console_path.is_file() else -1)],
        note="Windows host LogCore console. Not Android evidence and not a performance result.")
    capture = dict(kind="logcore_file", method="LogCore TVPLogStreamHolder",
                   command="engine Debug.startLogToFile", pid=-1, errors="")
    if console_path.is_file():
        text = decode_console(console_path)
        lines = [line for line in text.splitlines() if line != ""]
        ends = sum(1 for line in lines if "SD_END " in line)
        cleans = sum(1 for line in lines if "SD_CLEAN " in line)
        non_sd = 0
        for line in lines:
            stripped = re.sub(r"^\d{2}:\d{2}:\d{2}\s*!?\s*", "", line).strip()
            if stripped and not stripped.startswith("SD_"):
                non_sd += 1
        raw = console_path.read_bytes()
        capture.update(
            path=str(console_path), bytes=len(raw), sha256=sha256_path(console_path),
            lines=len(lines), engine_tag_lines=len(lines), has_engine_tag=True,
            non_sd_engine_lines=non_sd, has_non_sd_engine_line=non_sd > 0,
            sd_end_count=ends, sd_clean_count=cleans, has_sd_end=ends == 1,
            has_sd_clean=cleans == 1, truncated=False,
            first_line=lines[0][:300] if lines else "",
            last_line=lines[-1][:300] if lines else "",
            complete=ends == 1 and cleans <= 1 and non_sd > 0)
        source.update(found=True, complete=capture["complete"])
    else:
        capture.update(path="", bytes=0, sha256="", lines=0, has_engine_tag=False,
                       has_non_sd_engine_line=False, has_sd_end=False,
                       has_sd_clean=False, truncated=False, complete=False,
                       errors="console file missing")
        source.update(found=False, complete=False)
    source["capture"] = capture
    (run_dir / "console-source.json").write_text(
        json.dumps(source, ensure_ascii=False, indent=2), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--mode", choices=["correctness", "benchmark", "profile"], default="correctness")
    parser.add_argument("--round", default="")
    parser.add_argument("--work", default="")
    parser.add_argument("--run-id", default="")
    parser.add_argument("--timeout", type=int, default=240)
    parser.add_argument("--hz", type=int, default=60)
    parser.add_argument("--small", action="store_true")
    parser.add_argument("--only-case", default="")
    parser.add_argument("--max-frames", type=int, default=0)
    parser.add_argument("--inject", choices=["none", "result-dir", "frame-dir"], default="none")
    parser.add_argument("--fixture", default="")
    args = parser.parse_args()

    stamp = datetime.now(BJT).strftime("%Y%m%d-%H%M%S")
    rnd = args.round or f"R006-host-{args.mode}-{stamp}"
    work = Path(args.work) if args.work else Path("D:/Projects/tsuki-otome/.local") / rnd
    if work.exists():
        shutil.rmtree(work)
    work.mkdir(parents=True)
    (work / ".shutterdiag-work.json").write_text(json.dumps(
        dict(schema="R006-diagnostic-work-1", round=rnd, created=now_bj())), encoding="utf-8")

    build_id = f"R008-HOST-{stamp}"
    if args.mode == "profile":
        files, info, xp3, identity = builder.prepare_payload(
            "host", work, build_id, version_code=5007, version_name="R011-0.1",
            profile=True, fixture_path=args.fixture)
        identity["schema"] = "R010-diagnostic-1"
    else:
        files, info, xp3, identity = builder.prepare_payload(
            "host", work, build_id, version_code=5005, version_name="R008-0.1",
            small=args.small, only_case=args.only_case, max_frames=args.max_frames,
            fixture_path=args.fixture)
        identity["schema"] = "R008-diagnostic-1"
    identity["host_platform"] = "host"
    identity["console_engine"] = {
        "schema": "R008-console-engine-probe-1",
        "platform": "host",
        "file_logging_supported": True,
        "reason": "Windows host uses LogCore (TVP_USE_LOGCORE on); krkr.console.log is a real file",
        "source": {"log_impl": str(Path(r"D:/Dev/TsukiAndroid/krkrz_dev/src/core/common/utils/LogCore.cpp"))},
    }
    (work / "diag-identity.json").write_text(json.dumps(identity, ensure_ascii=False, indent=2),
                                             encoding="utf-8")

    run_id = args.run_id or f"host-{args.mode}-{stamp}"
    run = work / ("run-" + args.mode)
    run.mkdir()
    shutil.copy2(ENGINE, run / "tvpwin32.exe")
    shutil.copytree(PLUGIN, run / "plugin")
    shutil.copy2(xp3["path"], run / "data.xp3")
    diag = run / "diag"
    result_dir = diag / run_id
    (result_dir / "frames").mkdir(parents=True)
    request = ("global.TSUKI_DIAG_MODE=\"" + args.mode + "\";"
               "global.TSUKI_DIAG_RUN=\"" + run_id + "\";"
               "global.TSUKI_DIAG_DATA_SHA=\"" + xp3["sha256"] + "\";"
               "global.TSUKI_DIAG_HZ=" + str(args.hz) + ";\n")
    (diag / "request.tjs").write_text(request, encoding="utf-8")

    if args.inject == "result-dir":
        # Block both the preferred text and the bounded BMP fallback so the
        # injected write failure is a real terminal failure, not masked by the
        # fallback writer.
        (result_dir / "result.trace.txt").mkdir()
        (result_dir / "result.trace.bmp").mkdir()
    elif args.inject == "frame-dir":
        (result_dir / "frames" / "c1-advance-t1-ec01-00_a.png").mkdir()

    run_request = dict(
        schema="R008-run-request-1", mode=args.mode, run=run_id,
        app_id=identity["app_id"], version_code=identity["version_code"],
        version_name=identity["version_name"],
        identity_build=identity["build_id"], data_xp3_sha256=xp3["sha256"],
        data_xp3_bytes=xp3["bytes"],
        fixture_sha256=identity["source"]["fixture_sha256"],
        requested_at=now_bj(), requested_at_ms=int(time.time() * 1000), pid=-1,
        canvas="1280x720",
        device=dict(model="HOST-PROTOCOL", manufacturer="Microsoft",
                    android="Windows-host", sdk=0, abis=["host-x86_64"],
                    page_size=os.sysconf("SC_PAGE_SIZE") if hasattr(os, "sysconf") else -1,
                    refresh_hz=args.hz))
    (result_dir / "run-request.json").write_text(json.dumps(run_request, indent=2), encoding="utf-8")
    run_identity = dict(
        schema="R008-run-identity-1", run=run_id, mode=args.mode,
        app_id=identity["app_id"], version_code=identity["version_code"],
        version_name=identity["version_name"], build_id=identity["build_id"],
        data_xp3_sha256=xp3["sha256"], data_xp3_bytes=xp3["bytes"],
        fixture_sha256=identity["source"]["fixture_sha256"],
        native=identity.get("native"), identity=identity,
        created_at=run_request["requested_at"])
    (result_dir / "run-identity.json").write_text(json.dumps(run_identity, indent=2), encoding="utf-8")

    started = time.monotonic()
    timed_out = False
    stdout = (run / "stdout.txt").open("w", encoding="utf-8", errors="replace")
    stderr = (run / "stderr.txt").open("w", encoding="utf-8", errors="replace")
    proc = subprocess.Popen([str(run / "tvpwin32.exe")], cwd=str(run),
                            stdout=stdout, stderr=stderr)
    run_request["pid"] = proc.pid
    (result_dir / "run-request.json").write_text(json.dumps(run_request, indent=2), encoding="utf-8")
    try:
        exit_code = wait_engine(proc, args.timeout)
    except subprocess.TimeoutExpired:
        timed_out = True
        proc.kill()
        exit_code = proc.wait()
    finally:
        stdout.close()
        stderr.close()
    elapsed = int((time.monotonic() - started) * 1000)

    # The legacy host writes its TJS console into savedata/. Copy the exact file
    # beside the run so the validator reads complete terminal evidence.
    console_path = result_dir / "krkr.console.log"
    for candidate in (run / "savedata/krkr.console.log", run / "krkr.console.log"):
        if candidate.is_file():
            shutil.copy2(candidate, console_path)
            break
    process = dict(schema="R008-host-process-1", command=[str(run / "tvpwin32.exe")],
                   exit_code=exit_code, timed_out=timed_out, elapsed_ms=elapsed,
                   engine=str(ENGINE), engine_sha256=sha256_path(ENGINE),
                   started_at=now_bj(), pid=run_request["pid"])
    (result_dir / "process.json").write_text(json.dumps(process, indent=2), encoding="utf-8")
    write_console_source(result_dir, run_id, args.mode, console_path, identity)
    summary = dict(round=rnd, work=str(work), run=str(result_dir), mode=args.mode,
                   small=args.small, inject=args.inject, exit_code=exit_code,
                   timed_out=timed_out, elapsed_ms=elapsed, data_xp3_sha256=xp3["sha256"],
                   identity=str(work / "diag-identity.json"))
    (work / "host-run.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    print(json.dumps(summary, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())