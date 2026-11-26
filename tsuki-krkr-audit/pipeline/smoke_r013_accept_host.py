"""Host smoke of the exact packaged acceptance scripts (Windows KAG startup).

The Android APK bootstrap calls Font.addFont, which the Windows engine does not
implement, so this uses the Windows runtime startup.tjs and the real production
modules, plus the shutter media closure. The packaged AfterInit dispatcher,
generated accept config and fixture are byte-identical to the APK.

This proves dispatch, one-shot request handling, TJS parsing, the fixed 100-point
plan and complete result records on the host. It is not Android device evidence.
"""
from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import time
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
from host_process import wait_engine, write_test_xp3  # noqa: E402
from build_shutter_android_diag import media_closure, ui_media_closure  # noqa: E402
import r013_accept as R  # noqa: E402

DATA = AUDIT / "runtime/run/data"
RUN = Path("D:/Dev/TsukiAndroid/r013-accept-host")
OUT = AUDIT / "build/integrated-acceptance/R013-accept-host-smoke.json"


def prepare() -> None:
    RUN.mkdir(parents=True, exist_ok=True)
    shutil.copy2(AUDIT / "runtime/run/tvpwin32.exe", RUN / "kag-test.exe")
    shutil.copytree(AUDIT / "runtime/run/plugin", RUN / "plugin", dirs_exist_ok=True)
    # Never leave a previous hardlink here: write_test_xp3 opens "wb" and would
    # write through to the accepted staged archive (AGENTS hardlink rule).
    if (RUN / "data.xp3").exists():
        (RUN / "data.xp3").unlink()
    files: dict[str, bytes] = {}
    for path in (DATA / "system").rglob("*"):
        if path.is_file():
            files["system/" + path.relative_to(DATA / "system").as_posix()] = path.read_bytes()
    for name, path in {**ui_media_closure(), **media_closure()}.items():
        files[name] = path.read_bytes()
    files["scenario/first.ks"] = (DATA / "scenario/first.ks").read_bytes()
    files["scenario/ui_init.ks"] = (DATA / "scenario/ui_init.ks").read_bytes()
    files["startup.tjs"] = (DATA / "startup.tjs").read_bytes()
    files["AfterInit.tjs"] = R.unicode_script(R.DISPATCHER.read_text(encoding="utf-8"))
    files["system/tsuki_accept_config.tjs"] = R.config_script(R.build_config())
    files["system/tsuki_accept_fixture.tjs"] = R.unicode_script(
        R.FIXTURE.read_text(encoding="utf-8"))
    write_test_xp3(RUN / "data.xp3", files)
    (RUN / "tsuki-runtime.cfg").write_bytes(
        b"\xff\xfe" + "# host smoke\nshutter_planned=false\n".encode("utf-16-le"))


def write_request(mode: str, run: str) -> None:
    accept = RUN / "accept"
    accept.mkdir(exist_ok=True)
    (accept / "request.tjs").write_bytes(
        f'global.TSUKI_ACCEPT_MODE="{mode}";global.TSUKI_ACCEPT_RUN="{run}";\n'.encode("utf-8"))
    (accept / run).mkdir(exist_ok=True)


def read_result(run: str) -> str:
    path = RUN / "accept" / run / "result.trace.txt"
    if not path.is_file():
        path = RUN / "accept" / run / "result.trace"
    if not path.is_file():
        return ""
    raw = path.read_bytes()
    if raw[:2] == b"\xff\xfe":
        return raw[2:].decode("utf-16-le", errors="replace")
    return raw.decode("utf-8", errors="replace")


def run_engine(timeout: int) -> tuple[int, str]:
    with (RUN / "stdout.txt").open("wb") as out:
        proc = subprocess.Popen([str(RUN / "kag-test.exe")], cwd=RUN, stdout=out,
                                stderr=subprocess.STDOUT,
                                creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            wait_engine(proc, timeout)
            code = proc.returncode
        except subprocess.TimeoutExpired:
            proc.terminate()
            proc.wait()
            code = -999
    return code, (RUN / "stdout.txt").read_bytes().decode("cp932", errors="replace")


def main() -> int:
    prepare()
    report = dict(schema="R013-accept-host-smoke-2", host_only=True,
                  android_device_verified=False)

    # 1) normal launch without request: no dispatch, no acceptance trace.
    for old in (RUN / "accept").glob("*/result.trace") if (RUN / "accept").is_dir() else []:
        old.unlink()
    request = RUN / "accept/request.tjs"
    if request.exists():
        request.unlink()
    code, stdout = run_engine(6)
    normal_trace = (RUN / "accept").exists() and any(
        (p / "result.trace").exists() for p in (RUN / "accept").iterdir() if p.is_dir())
    report["normal_launch"] = dict(
        exit_code=code, created_acceptance_trace=normal_trace,
        dispatch_seen="TSR_ACCEPT dispatch" in stdout,
        ok=not normal_trace and "TSR_ACCEPT dispatch" not in stdout,
    )

    # 2) correctness.
    run = "R013-host-smoke-correctness"
    write_request("correctness", run)
    started = time.time()
    code, stdout = run_engine(240)
    text = read_result(run)
    report["correctness"] = dict(
        exit_code=code, seconds=round(time.time() - started, 1),
        result_bytes=len(text.encode("utf-8")), sd_eof="SD_EOF" in text,
        sd_end_ok="SD_END ok=1" in text, config_false="SD_RUNTIME_CONFIG present=1 applied=0" in text,
        frames=text.count("SD_FRAME "), dispatch="TSR_ACCEPT dispatch mode=correctness" in stdout,
        boot="SD_BOOT mode=correctness" in stdout,
    )
    report["correctness"]["ok"] = all([
        report["correctness"]["sd_eof"], report["correctness"]["sd_end_ok"],
        report["correctness"]["config_false"], report["correctness"]["dispatch"],
        report["correctness"]["frames"] == 71,
    ])
    if not report["correctness"]["ok"]:
        report["correctness"]["stdout_tail"] = stdout[-4000:]

    # 3) fixed-trajectory A/B.
    run = "R013-host-smoke-fixedab"
    write_request("fixedab", run)
    started = time.time()
    code, stdout = run_engine(240)
    text = read_result(run)
    passes = [ln for ln in text.splitlines() if ln.startswith("SD_BM_PASS ")]
    formal = [ln for ln in passes if "phase=formal" in ln]
    report["fixedab"] = dict(
        exit_code=code, seconds=round(time.time() - started, 1),
        result_bytes=len(text.encode("utf-8")), sd_eof="SD_EOF" in text,
        sd_end_ok="SD_END ok=1" in text, passes=len(passes), formal_passes=len(formal),
        formal_frames_100=bool(formal) and all("frames=100 " in ln + " " for ln in formal),
        fixed_flag=bool(formal) and all("fixed=1" in ln for ln in formal),
        times_hash="e1afa6c4ff14906278c37999701226051a4514303c5e5028c74476157cdb1fac" in text,
        drift_hash="f974c96d7863c3a7e3f7cc04064f193357a09ae7349b2947e5c1c0f213fadb01" in text,
        dispatch="TSR_ACCEPT dispatch mode=fixedab" in stdout,
        boot="SD_BOOT mode=fixedab" in stdout,
    )
    report["fixedab"]["ok"] = all([
        report["fixedab"]["sd_eof"], report["fixedab"]["sd_end_ok"],
        report["fixedab"]["passes"] == 12, report["fixedab"]["formal_passes"] == 8,
        report["fixedab"]["formal_frames_100"], report["fixedab"]["fixed_flag"],
        report["fixedab"]["dispatch"], report["fixedab"]["boot"],
    ])
    if not report["fixedab"]["ok"]:
        report["fixedab"]["stdout_tail"] = stdout[-4000:]

    if request.exists():
        request.unlink()
    report["request_consumed"] = not request.exists()
    report["ok"] = all(report[k]["ok"] for k in ("normal_launch", "correctness", "fixedab")) \
        and report["request_consumed"]
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf8")
    print(json.dumps({k: (v if not isinstance(v, dict) else {kk: v[kk] for kk in v if kk != "stdout_tail"})
                      for k, v in report.items()}, ensure_ascii=False))
    return 0 if report["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())