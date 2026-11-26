"""R014 host check: the real Android bootstrap prefix, three log-switch states.

This runs the actual Android `startup.tjs` bytes produced by
`full_payload.collect(android=True)` on the Windows KAG engine, with only
platform facilities the Windows engine does not have substituted:

  * Font.addFont("fonts/...")  -> TSR_FONT_PLATFORM_STUB Debug.message lines
  * Plugins.link("KAGParserEx.dll") -> Plugins.link("KAGParser.dll")
  * audio plugin line reverted to [loadplugin module="wuvorbis.dll"] and
    op1.webm -> op1.ogv (Windows host decoder), plus krdstheora
  * the actual Android menu state file is included unchanged

The TJS global property read, the conditional expressions and the production
prefix text are NOT substituted. The only test-fixture addition is a prelude
that assigns an explicit TsukiLogToFile value for the false/true cases.

Cases:
  1 fixed_missing  no global      -> no log file, reaches first.ks (TSR_CFG)
  2 fixed_false    global=false   -> no log file, reaches first.ks
  3 fixed_true     global=true    -> krkr.console.log created, reaches first.ks
  4 old_missing    old expression -> fails with the R013 member error, no TSR_CFG

Host-only evidence, not an Android device pass.
"""
from __future__ import annotations

import json
import shutil
import subprocess
import sys
import time
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))

from host_process import wait_engine, write_test_xp3  # noqa: E402
from build_shutter_android_diag import media_closure, ui_media_closure  # noqa: E402
from full_payload import collect  # noqa: E402
import r013_accept as R  # noqa: E402

DATA = AUDIT / "runtime/run/data"
PREFIX = AUDIT / "krkr/system/tsuki_android_startup.tjs"
RUN = Path("D:/Dev/TsukiAndroid/r014-startup-host")
OUT = AUDIT.parent / "r014-work/R014-startup-check.json"
OLD_PREFIX = ('global.TsukiTouchInput=true;System.drawThreadNum=4;'
              'Debug.logLocation=System.dataPath;if(global.TsukiLogToFile===true)'
              'Debug.startLogToFile();\n')


def host_startup(android_files: dict) -> str:
    text = android_files["startup.tjs"].decode("utf-16")
    lines = []
    for line in text.splitlines():
        if line.startswith('Font.addFont("fonts/'):
            lines.append('Debug.message("TSR_FONT_PLATFORM_STUB");')
        elif line == 'Plugins.link("KAGParserEx.dll");':
            lines.append('Plugins.link("KAGParser.dll");')
        elif line == '; Native Android Vorbis decoder.':
            lines.append('[loadplugin module="wuvorbis.dll"]')
        else:
            lines.append(line)
    text = "\n".join(lines) + "\n"
    assert 'Plugins.link("KAGParser.dll");' in text
    return text


def old_startup(actual: str) -> str:
    prefix = PREFIX.read_text(encoding="utf-8").rstrip("\n") + "\n"
    assert prefix in actual, "production prefix is not inlined verbatim"
    return actual.replace(prefix, OLD_PREFIX, 1)


def prepare(android: dict) -> dict:
    RUN.mkdir(parents=True, exist_ok=True)
    shutil.copy2(AUDIT / "runtime/run/tvpwin32.exe", RUN / "kag-test.exe")
    shutil.copytree(AUDIT / "runtime/run/plugin", RUN / "plugin", dirs_exist_ok=True)
    if (RUN / "data.xp3").exists():
        (RUN / "data.xp3").unlink()  # never write through a previous hardlink
    files: dict[str, bytes] = {}
    for name, raw in android.items():
        if name.endswith((".ks", ".tjs")):
            files[name] = raw
    for name, path in {**ui_media_closure(), **media_closure()}.items():
        files[name] = path.read_bytes()
    for name in ("scenario/first.ks", "scenario/ui_init.ks"):
        raw = files[name]
        text = raw.decode("utf-16")
        files[name] = (b"\xff\xfe" + text.replace("movie/op1.webm", "movie/op1.ogv")
                       .encode("utf-16-le"))
    files["AfterInit.tjs"] = R.unicode_script(R.DISPATCHER.read_text(encoding="utf-8"))
    files["system/tsuki_accept_config.tjs"] = R.config_script(R.build_config())
    files["system/tsuki_accept_fixture.tjs"] = R.unicode_script(
        R.FIXTURE.read_text(encoding="utf-8"))
    return files


HOST_SPY = (
    'var _tsrStartLog = Debug.startLogToFile;\n'
    'try { Debug.startLogToFile = function() { '
    'Debug.message("TSR_LOG_TO_FILE_CALLED"); return _tsrStartLog(); }; }\n'
    'catch (_tsrSpyError) { Debug.message("TSR_LOG_SPY_ERROR " + _tsrSpyError); }\n')


def run_case(name: str, files: dict, startup: str, prelude: str,
             timeout: int = 25) -> dict:
    case_files = dict(files)
    # Host spy on the called API only: the production global read and both
    # conditional expressions are executed unchanged.
    prelude = 'Plugins.link("krdstheora.dll");\n' + HOST_SPY + prelude
    case_files["startup.tjs"] = (b"\xff\xfe" + (prelude + startup).encode("utf-16-le"))
    write_test_xp3(RUN / "data.xp3", case_files)
    log = RUN / "savedata" / "krkr.console.log"
    shutil.rmtree(RUN / "savedata", ignore_errors=True)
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
    stdout = (RUN / "stdout.txt").read_bytes().decode("cp932", errors="replace")
    (RUN / f"stdout-{name}.txt").write_bytes((RUN / "stdout.txt").read_bytes())
    log_exists = log.is_file()
    log_bom = log_exists and log.read_bytes()[:2] == b"\xff\xfe"
    if log_exists:
        (RUN / f"krkr-console-{name}.log").write_bytes(log.read_bytes())
    return dict(
        exit_code=code,
        reached_first_ks="TSR_CFG " in stdout,
        tsr_cfg=[ln.strip() for ln in stdout.splitlines() if "TSR_CFG " in ln],
        member_error=('TsukiLogToFile' in stdout and "VM ip" in stdout),
        log_switch_calls=stdout.count("TSR_LOG_TO_FILE_CALLED"),
        log_file_created=log_exists,
        log_file_utf16_bom=log_bom,
        font_stub=stdout.count("TSR_FONT_PLATFORM_STUB"),
        stdout_tail=stdout[-4000:],
    )


def main() -> int:
    android = collect(android=True)
    startup = host_startup(android)
    files = prepare(android)
    report = dict(
        schema="R014-startup-check-1",
        host_only=True,
        android_device_verified=False,
        production_prefix=dict(
            path=str(PREFIX),
            sha256=R.sha256_bytes(PREFIX.read_bytes()),
            inlined_verbatim=(
                PREFIX.read_text(encoding="utf-8").rstrip("\n") + "\n") in
                android["startup.tjs"].decode("utf-16"),
        ),
        actual_android_startup=dict(
            sha256=R.sha256_bytes(android["startup.tjs"]),
            first_lines=android["startup.tjs"].decode("utf-16").splitlines()[:4],
        ),
        substitutions=[
            "Font.addFont (Windows engine has no such API) -> TSR_FONT_PLATFORM_STUB message",
            'KAGParserEx.dll -> KAGParser.dll (Windows plugin name)',
            'Android native Vorbis marker -> wuvorbis.dll; op1.webm -> op1.ogv (host decoder)',
            'krdstheora.dll linked in the host prelude',
            'Debug.startLogToFile wrapped by a counting spy (records that the true branch called it)',
        ],
        not_substituted=[
            "TJS global property read and typeof/conditional expressions",
            "production Android bootstrap prefix text",
            "AfterInit dispatcher, runtime config, first.ks and system modules",
        ],
    )
    cases = dict(
        fixed_missing=run_case("fixed_missing", files, startup, ""),
        fixed_false=run_case("fixed_false", files, startup,
                             "global.TsukiLogToFile=false;\n"),
        fixed_true=run_case("fixed_true", files, startup,
                            "global.TsukiLogToFile=true;\n"),
        old_missing=run_case("old_missing", files, old_startup(startup), ""),
    )
    report["cases"] = cases
    report["ok"] = all([
        cases["fixed_missing"]["reached_first_ks"],
        not cases["fixed_missing"]["member_error"],
        cases["fixed_missing"]["log_switch_calls"] == 0,
        cases["fixed_false"]["reached_first_ks"],
        not cases["fixed_false"]["member_error"],
        cases["fixed_false"]["log_switch_calls"] == 0,
        cases["fixed_true"]["reached_first_ks"],
        not cases["fixed_true"]["member_error"],
        cases["fixed_true"]["log_switch_calls"] == 1,
        cases["old_missing"]["member_error"],
        not cases["old_missing"]["reached_first_ks"],
        cases["old_missing"]["log_switch_calls"] == 0,
    ])
    report["conclusion"] = (
        "Production Android prefix defaults the missing optional global to false, "
        "preserves explicit false/true, and runs to first.ks; the old unguarded "
        "expression still fails with the device error. Host only; Android untested.")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k != "cases"}, ensure_ascii=False))
    for name, case in cases.items():
        print(name, json.dumps({k: v for k, v in case.items() if k != "stdout_tail"},
                               ensure_ascii=False))
    return 0 if report["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())