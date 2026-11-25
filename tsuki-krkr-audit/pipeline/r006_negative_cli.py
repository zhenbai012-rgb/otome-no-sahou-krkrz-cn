#!/usr/bin/env python3
"""R006 real-CLI negative controls (no engine launch).

Copies the accepted host protocol runs into a bounded scratch root, applies one
target mutation to each own copy, and invokes verify_shutter_android.py exactly
as a reviewer would. Evidence includes the command, exit code and output.

  py -3.14 -X utf8 pipeline/r006_negative_cli.py \
      --correctness <run> --benchmark <run> --identity <identity> \
      --out D:/Projects/tsuki-otome/.local/R006-cli-negatives
"""
from __future__ import annotations

import argparse
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
import verify_shutter_android as verifier  # noqa: E402
from verify_shutter_ab import write_trace_bmp  # noqa: E402


def clone_run(source: Path, target: Path) -> None:
    target.mkdir(parents=True)
    for name in ("process.json", "krkr.console.log", "run-request.json",
                 "traces-c1-advance-t1-ec01.bmp", "traces-c2-advance-t2-idea.bmp",
                 "traces-c3-seek-t2-ec01.bmp", "traces-c4-rebind-t1.bmp",
                 "traces-c5-cancel-t1.bmp", "traces-c6-replace-all-t1.bmp"):
        path = source / name
        if path.is_file():
            shutil.copy2(path, target / name)
    shutil.copy2(source / "result.trace.bmp", target / "result.trace.bmp")
    if (source / "frames").is_dir():
        shutil.copytree(source / "frames", target / "frames", copy_function=os.link)


def run_cli(run: Path, identity: Path, out: Path, label: str) -> dict:
    json_out = out / (label + ".json")
    command = [sys.executable, "-X", "utf8", str(AUDIT / "pipeline/verify_shutter_android.py"),
               "--run", str(run), "--identity", str(identity), "--json-out", str(json_out)]
    proc = subprocess.run(command, capture_output=True, text=True, encoding="utf-8", errors="replace")
    (out / (label + ".stdout.txt")).write_text(proc.stdout, encoding="utf-8")
    (out / (label + ".stderr.txt")).write_text(proc.stderr, encoding="utf-8")
    parsed = {}
    if json_out.is_file():
        try:
            parsed = json.loads(json_out.read_text(encoding="utf-8"))
        except ValueError:
            parsed = {}
    all_failures = parsed.get("failures", []) or []
    return dict(label=label, command=command, exit_code=proc.returncode,
                failure_count=len(all_failures), failures=all_failures[:8],
                _all_failures=all_failures,
                stdout_tail=proc.stdout[-2000:], stderr=proc.stderr[-2000:])


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--correctness", required=True)
    parser.add_argument("--benchmark", required=True)
    parser.add_argument("--correctness-identity", required=True)
    parser.add_argument("--benchmark-identity", required=True)
    parser.add_argument("--out", required=True)
    args = parser.parse_args()
    source_c = Path(args.correctness)
    source_b = Path(args.benchmark)
    c_identity = Path(args.correctness_identity)
    b_identity = Path(args.benchmark_identity)
    out = Path(args.out)
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    results = []

    # Positive controls: the accepted raw runs must still validate.
    results.append(run_cli(source_c, c_identity, out, "positive-correctness"))
    results.append(run_cli(source_b, b_identity, out, "positive-benchmark"))

    # Correctness: wrong revision is a targeted semantic mutation, not a
    # missing-file shortcut. All images/traces/process/console remain present.
    c2 = out / "negative-correctness-revision"
    clone_run(source_c, c2)
    lines = verifier.decode_result(c2 / "result.trace.bmp")
    lines = [line.replace("revision=1", "revision=3", 1)
             if line.startswith("SD_FRAME sample=c4-rebind-t1-00 ") else line
             for line in lines]
    write_trace_bmp(c2 / "result.trace.bmp", "|".join(lines) + "|END")
    results.append(run_cli(c2, c_identity, out, "negative-correctness-revision"))

    # Benchmark: a sticky SD_FAIL after the successful END/CLEAN must win.
    b2 = out / "negative-benchmark-sticky-fail"
    clone_run(source_b, b2)
    lines = verifier.decode_result(b2 / "result.trace.bmp")
    lines = lines + ["SD_FAIL injected_failure"]
    write_trace_bmp(b2 / "result.trace.bmp", "|".join(lines) + "|END")
    results.append(run_cli(b2, b_identity, out, "negative-benchmark-sticky-fail"))

    # Benchmark: frozen clock/all-zero sample must not be accepted as valid.
    b3 = out / "negative-benchmark-frozen"
    clone_run(source_b, b3)
    lines = verifier.decode_result(b3 / "result.trace.bmp")
    import re
    lines = [re.sub(r"(anim_ms|tick_ms|gap_ms)=\d+", lambda m: m.group(1) + "=0", line)
             for line in lines]
    write_trace_bmp(b3 / "result.trace.bmp", "|".join(lines) + "|END")
    results.append(run_cli(b3, b_identity, out, "negative-benchmark-frozen"))

    expected = {
        "positive-correctness": (0, None),
        "positive-benchmark": (0, None),
        "negative-correctness-revision": (1, "revision"),
        "negative-benchmark-sticky-fail": (1, "SD_FAIL"),
        "negative-benchmark-frozen": (1, "anim"),
    }
    ok = True
    for item in results:
        want_exit, needle = expected[item["label"]]
        item["expected_exit"] = want_exit
        item["expected_failure_contains"] = needle
        item["engine_launches"] = 0
        failure_text = "\n".join(item.pop("_all_failures", []) or [])
        item["pass"] = (item["exit_code"] == want_exit
                        and (needle is None or needle in failure_text))
        ok = ok and item["pass"]
    summary = dict(ok=ok, engine_launches=0, out=str(out), results=results)
    (out / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())