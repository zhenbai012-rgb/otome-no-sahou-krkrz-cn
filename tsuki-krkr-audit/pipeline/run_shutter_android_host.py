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


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--mode", choices=["correctness", "benchmark"], default="correctness")
    parser.add_argument("--round", default="")
    parser.add_argument("--work", default="")
    parser.add_argument("--run-id", default="")
    parser.add_argument("--timeout", type=int, default=240)
    parser.add_argument("--hz", type=int, default=60)
    parser.add_argument("--small", action="store_true")
    parser.add_argument("--only-case", default="")
    parser.add_argument("--max-frames", type=int, default=0)
    parser.add_argument("--inject", choices=["none", "result-dir", "frame-dir"], default="none")
    args = parser.parse_args()

    stamp = datetime.now(BJT).strftime("%Y%m%d-%H%M%S")
    rnd = args.round or f"R006-host-{args.mode}-{stamp}"
    work = Path(args.work) if args.work else Path("D:/Projects/tsuki-otome/.local") / rnd
    if work.exists():
        shutil.rmtree(work)
    work.mkdir(parents=True)
    (work / ".shutterdiag-work.json").write_text(json.dumps(
        dict(schema="R006-diagnostic-work-1", round=rnd, created=now_bj())), encoding="utf-8")

    build_id = f"R007-HOST-{stamp}"
    files, info, xp3, identity = builder.prepare_payload(
        "host", work, build_id, version_code=5003, version_name="R007-0.1",
        small=args.small, only_case=args.only_case, max_frames=args.max_frames)
    identity["schema"] = "R007-diagnostic-1"
    identity["host_platform"] = "host"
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
        schema="R007-run-request-1", mode=args.mode, run=run_id,
        app_id=identity["app_id"], version_code=identity["version_code"],
        identity_build=identity["build_id"], data_xp3_sha256=xp3["sha256"],
        fixture_sha256=identity["source"]["fixture_sha256"],
        requested_at=now_bj(), canvas="1280x720",
        device=dict(model="HOST-PROTOCOL", manufacturer="Microsoft",
                    android="Windows-host", sdk=0, abis=["host-x86_64"],
                    page_size=os.sysconf("SC_PAGE_SIZE") if hasattr(os, "sysconf") else -1,
                    refresh_hz=args.hz))
    (result_dir / "run-request.json").write_text(json.dumps(run_request, indent=2), encoding="utf-8")

    started = time.monotonic()
    timed_out = False
    stdout = (run / "stdout.txt").open("w", encoding="utf-8", errors="replace")
    stderr = (run / "stderr.txt").open("w", encoding="utf-8", errors="replace")
    proc = subprocess.Popen([str(run / "tvpwin32.exe")], cwd=str(run),
                            stdout=stdout, stderr=stderr)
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
    for candidate in (run / "savedata/krkr.console.log", run / "krkr.console.log"):
        if candidate.is_file():
            shutil.copy2(candidate, result_dir / "krkr.console.log")
            break
    process = dict(schema="R007-host-process-1", command=[str(run / "tvpwin32.exe")],
                   exit_code=exit_code, timed_out=timed_out, elapsed_ms=elapsed,
                   engine=str(ENGINE), engine_sha256=sha256_path(ENGINE),
                   started_at=now_bj())
    (result_dir / "process.json").write_text(json.dumps(process, indent=2), encoding="utf-8")
    summary = dict(round=rnd, work=str(work), run=str(result_dir), mode=args.mode,
                   small=args.small, inject=args.inject, exit_code=exit_code,
                   timed_out=timed_out, elapsed_ms=elapsed, data_xp3_sha256=xp3["sha256"],
                   identity=str(work / "diag-identity.json"))
    (work / "host-run.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    print(json.dumps(summary, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())