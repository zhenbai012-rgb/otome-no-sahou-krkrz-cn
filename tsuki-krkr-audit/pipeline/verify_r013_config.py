"""Host check: the production config module reaches the production setter.

Builds a disposable real-KAG test XP3 (the same pattern as verify_full_kag.py)
from the committed/runtime system modules, then runs the real Windows engine for
each config text. The test first.ks calls the real qlie_init, qlie_abmp and
qlie_runtime_config modules in the production order and records the resulting
QABMP state. Nothing in runtime/run is modified; the test archive and config live
in a marked disposable workspace.

Cases: absent, false, true, invalid value, unknown key, duplicate key, missing '=',
mixed unknown/malformed input and line limit. Each starts with planned=true;
only exact `true` may leave it enabled, including every early-return branch.
"""
from __future__ import annotations

import json
import shutil
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
DATA = AUDIT / "runtime/run/data"
WORK = Path("D:/Dev/TsukiAndroid/r013-config-contract")
OUT = AUDIT / "build/integrated-acceptance/R013-config-review-check.json"

sys.path.insert(0, str(AUDIT / "pipeline"))
from host_process import wait_engine, write_test_xp3  # noqa: E402

FIRST = """[call storage="system/qlie_init.ks"]
[call storage="system/macros.ks"]
[call storage="system/qlie_abmp.ks"]
[eval exp="global.QABMP.setPlannedEnabled(true)"]
[call storage="system/qlie_runtime_config.ks"]
[iscript]
var __a=[];
__a.push("R013_CONFIG planned=" + int(global.QABMP.plannedEnabled) +
    " applied=" + int(global.TsukiRuntimeConfig.applied) +
    " source=" + global.TsukiRuntimeConfig.source +
    " warnings=" + global.TsukiRuntimeConfig.warnings.count +
    " setter=" + int(typeof global.QABMP.setPlannedEnabled != "undefined"));
__a.save(global.System.exePath + "r013-config-result.txt");
global.System.exit();
[endscript]
"""

CASES = [
    ("absent", None, 0, "default_absent"),
    ("false", "shutter_planned=false\n", 0, "file"),
    ("true", "shutter_planned=true\n", 1, "file"),
    ("invalid_value", "shutter_planned=TRUE\n", 0, "rejected_value"),
    ("unknown_key", "shutter_other=true\n", 0, "rejected_key"),
    ("duplicate", "shutter_planned=true\nshutter_planned=false\n", 0, "rejected_duplicate"),
    ("missing_equals", "shutter_planned\n", 0, "rejected_line"),
    ("mixed_unknown", "shutter_planned=true\nother=false\n", 0, "rejected_key"),
    ("mixed_malformed", "shutter_planned=true\nbroken\n", 0, "rejected_line"),
    ("line_limit", "# line\n" * 65 + "shutter_planned=true\n", 0, "rejected_limit"),
]


def result_text(path: Path) -> str:
    if not path.is_file():
        return ""
    raw = path.read_bytes()
    if raw[:2] == b"\xff\xfe":
        return raw[2:].decode("utf-16-le", errors="replace")
    return raw.decode("utf-8", errors="replace")


def run_case(name: str, text: str | None, engine: Path, result: Path) -> dict:
    config = WORK / "tsuki-runtime.cfg"
    if config.exists():
        config.unlink()
    if text is not None:
        config.write_bytes(b"\xff\xfe" + text.encode("utf-16-le"))
    if result.exists():
        result.unlink()
    with (WORK / "stdout.txt").open("wb") as out:
        proc = subprocess.Popen([str(engine)], cwd=WORK, stdout=out,
                                stderr=subprocess.STDOUT,
                                creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            wait_engine(proc, 30)
            code = proc.returncode
        except subprocess.TimeoutExpired:
            proc.terminate()
            proc.wait()
            code = -999
    stdout = (WORK / "stdout.txt").read_bytes().decode("cp932", errors="replace")
    line = result_text(result).strip()
    tsr = [ln.strip() for ln in stdout.splitlines() if "TSR_CFG" in ln]
    return dict(case=name, exit_code=code, result=line, tsr=tsr)


def parse(line: str) -> dict:
    out = {}
    for token in line.split():
        if "=" in token:
            k, v = token.split("=", 1)
            out[k] = v
    return out


def main() -> int:
    WORK.mkdir(parents=True, exist_ok=True)
    engine = WORK / "kag-test.exe"
    shutil.copy2(AUDIT / "runtime/run/tvpwin32.exe", engine)
    shutil.copytree(AUDIT / "runtime/run/plugin", WORK / "plugin", dirs_exist_ok=True)

    files: dict[str, bytes] = {}
    for path in (DATA / "system").rglob("*"):
        if path.is_file():
            files["system/" + path.relative_to(DATA / "system").as_posix()] = path.read_bytes()
    # KAGWindow constructs the message window from real UI images; include the
    # UI closure only (the 1.4 GB qabmp cache is not involved in this check).
    for path in (DATA / "image").rglob("*"):
        if path.is_file() and "qabmp" not in path.parts:
            files["image/" + path.relative_to(DATA / "image").as_posix()] = path.read_bytes()
    files["startup.tjs"] = (DATA / "startup.tjs").read_bytes()
    files["AfterInit.tjs"] = (b'System.exceptionHandler=function(e){Debug.message("R013_CONFIG_FAIL "+e);'
                              b'System.exit();return true;};kag.visible=false;')
    files["scenario/first.ks"] = FIRST.encode("utf-8")
    write_test_xp3(WORK / "data.xp3", files)

    results = []
    failures = []
    for name, text, expect_planned, expect_source in CASES:
        result = run_case(name, text, engine, WORK / "r013-config-result.txt")
        parsed = parse(result["result"]) if result["result"] else {}
        planned = parsed.get("planned")
        source = parsed.get("source", "")
        ok = (result["exit_code"] == 0 and planned == str(expect_planned)
              and source == expect_source and parsed.get("setter") == "1")
        result.update(planned=planned, source=source, ok=ok,
                      expected=dict(planned=expect_planned, source=expect_source))
        if not ok:
            failures.append(name)
        results.append(result)

    report = dict(schema="R013-config-check-1", ok=not failures, failures=failures,
                  generated=datetime.now(timezone.utc).astimezone().isoformat(timespec="seconds"),
                  method="real Windows KAG engine; disposable XP3 built from the production system modules",
                  production_modules=["system/qlie_abmp.ks", "system/qlie_runtime_config.ks"],
                  host_audio_muted=True, cases=results,
                  note="Host engine only. Not an Android device result.")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf8")
    print(json.dumps(dict(ok=report["ok"], failures=failures,
                          cases=[(r["case"], r["ok"], r["planned"], r["source"]) for r in results]),
                     ensure_ascii=False))
    return 0 if report["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
