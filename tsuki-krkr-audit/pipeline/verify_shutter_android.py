#!/usr/bin/env python3
"""R006 Android diagnostic result validator.

The APK writes bounded raw artifacts; this host-side tool decodes them and applies
the same failure rules as the R004 comparator (full RGBA equality, trace
semantics, complete pass/frame sets). It never claims a device PASS: the Android
device outcome remains the user's run + GPT review.

R006 changes compared with the rejected R005 validator:
  * sticky errors: every SD_FAIL/FILE_FAIL/release failure and host exception is
    fatal even when a later END/CLEAN says ok;
  * duplicate fields/markers and multiple terminal records are rejected;
  * correctness frames are matched against the exact R004 case/sample/idx/t/
    revision/reenter sequence and the archived N/C/E/S traces are re-parsed;
  * rebind C1/C2 control images are compared, cancel has explicit cleanup and
    reentry evidence;
  * SD_INPUT, identity, run-request, process and console are bound together;
  * benchmark passes are validated in original order (no sorting), with
    monotonic ticks, exact anim clamp, full 0..duration coverage, non-negative
    finite samples, sum/zero/max consistency and explicit renderStats support;
  * export ZIPs are checked for path traversal, duplicate names, hashes and run
    ownership. Synthetic ZIPs may be parsed without claiming a device result.

Usage:
  py -3.14 -X utf8 pipeline/verify_shutter_android.py --run <run_dir> --identity <diag-identity.json>
  py -3.14 -X utf8 pipeline/verify_shutter_android.py --selftest
  py -3.14 -X utf8 pipeline/verify_shutter_android.py --export <zip> --identity <diag-identity.json>
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import re
import shutil
import struct
import sys
import tempfile
import zipfile
from pathlib import Path

import numpy as np
from PIL import Image

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
from verify_shutter_ab import (  # noqa: E402
    TRACE_ALPHA,
    cases as r004_cases,
    compare_rgba,
    expected_frames as r004_expected_frames,
    load_bmp32,
    parse_trace_text,
    source_alphabet,
    trace_hash,
    write_trace_bmp,
)

CASES = ["c1-advance-t1-ec01", "c2-advance-t2-idea", "c3-seek-t2-ec01",
         "c4-rebind-t1", "c5-cancel-t1", "c6-replace-all-t1"]
EXPECTED_FRAMES = {CASES[0]: 19, CASES[1]: 19, CASES[2]: 10, CASES[3]: 6,
                   CASES[4]: 4, CASES[5]: 4}
EXPECTED_PLAN = ([("warmup", 0, "A"), ("warmup", 0, "B"), ("drift", 0, "A")] +
                 [("formal", p, path) for p, path in enumerate("ABBAABBA", start=1)] +
                 [("drift", 1, "A")])
PAIRS = [(1, 2), (4, 3), (5, 6), (8, 7)]
FORMAL_DURATION = 3000
DRIFT_DURATION = 1000
CANVAS = (1280, 720)
CASE_MAP = {c["case_id"]: c for c in r004_cases()[0]}
EXPECTED_SEQUENCE = []
for _case in r004_cases()[0]:
    for _frame in r004_expected_frames(_case):
        EXPECTED_SEQUENCE.append(dict(_frame, kind=_case["kind"]))
EXPECTED_SAMPLE_SET = {f["sample_id"] for f in EXPECTED_SEQUENCE}
TRACE_SECTIONS = ("nodes", "clocks", "events", "sounds")
_HEX64 = re.compile(r"^[0-9a-f]{64}$")
_CHUNK = 4 * 1024 * 1024
PRODUCTION_SHA = "0cf64c6f80e492ea712de548a63952d642f8fd67c664ad48631c8139569666a5"
IO_PROBE_LINES = ["R007-IO-1", "ascii-line", "中文与日本語の長い行", "x" * 3000, "tail"]
PLATFORM_SCHEMA = "R007-platform-1"
CONSOLE_SOURCE_SCHEMA = "R008-console-source-1"
CONSOLE_SOURCE_SCHEMAS = (CONSOLE_SOURCE_SCHEMA, "R010-console-source-1")
CONSOLE_PROBE_SCHEMA = "R008-console-probe-1"
_THREADTIME = re.compile(
    r"^\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2}\.\d{3}\s+(\d+)\s+(\d+)\s+[VDIWEF]\s+(\S+)\s*:?\s?(.*)$")
_HOST_TIME = re.compile(r"^\d{2}:\d{2}:\d{2}\s*!?\s*")


def _decode_enc(text: str) -> str:
    """Decode the fixture's 3-character base36 alphabet encoding."""
    alphabet = source_alphabet()
    if not text or len(text) % 3:
        raise ValueError("encoded field length is not a multiple of 3")
    out = []
    for i in range(0, len(text), 3):
        triple = text[i:i + 3]
        if "!" in triple:
            raise ValueError("unencodable character marker")
        value = int(triple, 36)
        if value >= len(alphabet):
            raise ValueError("encoded index out of alphabet")
        out.append(alphabet[value])
    return "".join(out)


def _encode_enc(text: str) -> str:
    alphabet = source_alphabet()
    digits = "0123456789abcdefghijklmnopqrstuvwxyz"
    out = []
    for ch in text:
        value = alphabet.index(ch)
        out.append(digits[value // 1296] + digits[(value // 36) % 36] + digits[value % 36])
    return "".join(out)


def _read_text_bom(path: Path) -> str:
    raw = path.read_bytes()
    if raw.startswith(b"\xff\xfe"):
        return raw[2:].decode("utf-16-le", errors="strict")
    if raw.startswith(b"\xfe\xff"):
        return raw[2:].decode("utf-16-be", errors="strict")
    return raw.decode("utf-8-sig", errors="strict")


def _text_lines(path: Path) -> list[str]:
    return [line for line in _read_text_bom(path).splitlines() if line != ""]


def _newest(paths: list[Path]) -> Path | None:
    existing = [path for path in paths if path.is_file()]
    if not existing:
        return None
    return max(existing, key=lambda path: path.stat().st_mtime_ns)


def _result_path(run: Path) -> Path | None:
    return _newest([run / "result.trace.txt", run / "result.trace.bmp"])


def _trace_path(run: Path, case: str) -> Path | None:
    return _newest([run / f"traces-{case}.txt", run / f"traces-{case}.bmp"])


def _progress_path(run: Path) -> Path | None:
    return _newest([run / "progress.txt", run / "progress.bmp"])


# ---------------------------------------------------------------------------
# strict text/BMP decoding
# ---------------------------------------------------------------------------
def _text_from_bmp(path: Path) -> str:
    pixels = load_bmp32(path)
    raw = pixels[:, :, :3].tobytes()
    return "".join(TRACE_ALPHA[b] if b < len(TRACE_ALPHA) else " " for b in raw)


def _split_terminal(text: str, marker: str) -> str:
    positions = []
    start = 0
    while True:
        found = text.find(marker, start)
        if found < 0:
            break
        positions.append(found)
        start = found + 1
    if not positions:
        raise ValueError(f"terminal marker {marker!r} missing")
    if len(positions) != 1:
        raise ValueError(f"terminal marker {marker!r} count {len(positions)} != 1")
    cut = positions[0]
    payload, tail = text[:cut], text[cut + len(marker):]
    if tail.strip(" "):
        raise ValueError("non-space data after terminal marker")
    return payload


def decode_result(path: Path) -> list[str]:
    if path.suffix.lower() == ".txt":
        lines = _text_lines(path)
        if not lines or not (lines[-1].startswith("SD_EOF ") or lines[-1].startswith("SD_PARTIAL ")):
            raise ValueError("result text terminator missing")
        return lines
    payload = _split_terminal(_text_from_bmp(path), "|END")
    return [line for line in payload.split("|") if line]


def decode_traces(path: Path) -> list[dict]:
    if path.suffix.lower() == ".txt":
        lines = _text_lines(path)
        if len(lines) < 2 or lines[-1] != "END":
            raise ValueError("trace text terminator missing")
        if not lines[0].startswith("T|"):
            raise ValueError("bad trace header")
        try:
            count = int(lines[0][2:])
        except ValueError as exc:
            raise ValueError("bad trace count") from exc
        records: list[dict] = []
        for line in lines[1:-1]:
            if not line.startswith("T|"):
                raise ValueError("bad trace record prefix")
            pos = 2
            nxt = line.index("|", pos)
            sample = line[pos:nxt]
            pos = nxt + 1
            nxt = line.index("|", pos)
            na = int(line[pos:nxt])
            pos = nxt + 1
            if na < 0 or pos + na > len(line):
                raise ValueError("bad A trace length")
            a = line[pos:pos + na]
            pos += na
            if pos >= len(line) or line[pos] != "|":
                raise ValueError("missing A delimiter")
            pos += 1
            nxt = line.index("|", pos)
            nb = int(line[pos:nxt])
            pos = nxt + 1
            if nb < 0 or pos + nb > len(line):
                raise ValueError("bad B trace length")
            b = line[pos:pos + nb]
            pos += nb
            if pos != len(line):
                raise ValueError("trailing trace payload")
            records.append(dict(sample=sample, a=a, b=b))
        if len(records) != count:
            raise ValueError(f"trace count {len(records)} != declared {count}")
        return records
    payload = _split_terminal(_text_from_bmp(path), "END")
    if not payload.startswith("T|"):
        raise ValueError("bad trace header")
    pos = 2

    def take_int() -> int:
        nonlocal pos
        nxt = payload.index("|", pos)
        value = int(payload[pos:nxt])
        pos = nxt + 1
        return value

    count = take_int()
    if count < 0:
        raise ValueError("negative trace count")
    records = []
    for _ in range(count):
        nxt = payload.index("|", pos)
        sample = payload[pos:nxt]
        pos = nxt + 1
        na = take_int()
        if na < 0 or pos + na > len(payload):
            raise ValueError("bad A trace length")
        a = payload[pos:pos + na]
        pos += na
        if pos >= len(payload) or payload[pos] != "|":
            raise ValueError("missing A delimiter")
        pos += 1
        nb = take_int()
        if nb < 0 or pos + nb > len(payload):
            raise ValueError("bad B trace length")
        b = payload[pos:pos + nb]
        pos += nb
        if pos >= len(payload) or payload[pos] != "|":
            raise ValueError("missing B delimiter")
        pos += 1
        records.append(dict(sample=sample, a=a, b=b))
    if pos != len(payload):
        raise ValueError("trailing trace payload")
    return records


def parse_fields(line: str) -> dict:
    out = {}
    for index, token in enumerate(line.split(" ")):
        if not token:
            continue
        if "=" not in token:
            # The first token is the record marker (SD_RESULT, SD_FRAME, ...);
            # legacy SD_PLATFORM lines also contain a free-text OS name.
            if index == 0 or token in ("NT",) or re.match(r"^\d+(\.\d+)+$", token):
                continue
            raise ValueError(f"field without '=': {token!r}")
        key, value = token.split("=", 1)
        if key in out:
            raise ValueError(f"duplicate field {key!r}")
        if key == "":
            raise ValueError("empty field name")
        out[key] = value
    return out


def _fields(line: str, failures: list[str], code: str) -> dict:
    try:
        return parse_fields(line)
    except ValueError as exc:
        failures.append(f"{code}: {exc}")
        return {}


def _marker_lines(lines: list[str], prefix: str) -> list[str]:
    return [line for line in lines if line == prefix or line.startswith(prefix + " ")]


def _one(lines: list[str], prefix: str, failures: list[str]) -> dict:
    found = _marker_lines(lines, prefix)
    if len(found) != 1:
        failures.append(f"{prefix}: record count {len(found)} != 1")
        return {}
    return _fields(found[0], failures, prefix)


def _parse_platform_line(line: str, schema: str) -> dict:
    """Strict R007/R008 platform line, plus a narrowly scoped R006 legacy reader.

    R006 wrote the raw OS string (`Linux 6.1.138-android14...`) which contains
    spaces.  Only that historical schema may consume bare version-like tokens
    after `os=`; every other malformed field is still rejected.
    """
    if schema.startswith(("R007", "R008", "R010")):
        fields = parse_fields(line)
        if "os" in fields:
            raise ValueError("R007/R008/R010 SD_PLATFORM must not contain a raw os field")
        if not fields.get("os_enc"):
            raise ValueError("R007/R008/R010 SD_PLATFORM os_enc missing")
        length = fields.get("os_len")
        if length is None or not re.match(r"^\d+$", length):
            raise ValueError("R007/R008/R010 SD_PLATFORM os_len missing/malformed")
        text = _decode_enc(fields["os_enc"])
        if len(text) != int(length):
            raise ValueError(f"os_len {length} != decoded {len(text)}")
        if not text or any(ord(ch) < 32 or ord(ch) > 126 for ch in text):
            raise ValueError("decoded os text is empty or outside printable ASCII")
        fields["os_text"] = text
        fields["legacy"] = "0"
        return fields
    # Legacy R006: os=<free text with spaces> only.
    tokens = line.split(" ")
    out: dict = {}
    os_parts: list[str] = []
    in_os = False
    for index, token in enumerate(tokens):
        if index == 0 or token == "":
            continue
        if in_os and "=" not in token:
            if schema.startswith(("R007", "R008")):
                raise ValueError(f"field without '=': {token!r}")
            if not re.match(r"^[0-9A-Za-z._+-]+$", token):
                raise ValueError(f"illegal legacy OS token {token!r}")
            os_parts.append(token)
            continue
        if "=" not in token:
            raise ValueError(f"field without '=': {token!r}")
        key, value = token.split("=", 1)
        if key in out:
            raise ValueError(f"duplicate field {key!r}")
        out[key] = value
        if key == "os":
            in_os = True
    if "os" not in out:
        raise ValueError("legacy SD_PLATFORM os field missing")
    out["os_text"] = " ".join([out["os"]] + os_parts)
    out["legacy"] = "1"
    return out


def _platform(lines: list[str], schema: str, failures: list[str], code: str) -> dict:
    found = _marker_lines(lines, "SD_PLATFORM")
    if len(found) != 1:
        failures.append(f"{code}: SD_PLATFORM record count {len(found)} != 1")
        return {}
    try:
        return _parse_platform_line(found[0], schema)
    except ValueError as exc:
        failures.append(f"{code}: SD_PLATFORM {exc}")
        return {}


def _check_checkpoint(run: Path, failures: list[str], strict: bool) -> dict:
    path = _progress_path(run)
    if path is None:
        if strict:
            failures.append("checkpoint: progress.txt missing")
        return {"present": False}
    try:
        if path.suffix.lower() == ".txt":
            lines = _text_lines(path)
        else:
            lines = [line for line in _split_terminal(_text_from_bmp(path), "|END").split("|") if line]
    except (ValueError, OSError) as exc:
        failures.append(f"checkpoint: unreadable {exc}")
        return {"present": True, "path": str(path)}
    records = []
    for line in lines:
        if line.startswith("SD_CKPT "):
            try:
                records.append(parse_fields(line))
            except ValueError as exc:
                failures.append(f"checkpoint: parse {exc}")
                return {"present": True, "path": str(path)}
    eof = [line for line in lines if line.startswith("SD_CKPT_EOF ")]
    if path.suffix.lower() == ".txt":
        if len(eof) != 1:
            failures.append(f"checkpoint: EOF count {len(eof)} != 1")
        else:
            try:
                declared = int(eof[0].split("lines=", 1)[1])
            except (IndexError, ValueError):
                declared = -1
            if declared != len(lines):
                failures.append(f"checkpoint: EOF lines {declared} != {len(lines)}")
    last = records[-1] if records else {}
    if strict and last.get("stage") not in ("exit", "finish_written"):
        failures.append(f"checkpoint: final stage {last.get('stage')!r} is not terminal")
    return {"present": True, "path": str(path), "count": len(records),
            "last": last, "final_stage": last.get("stage", "")}


def _sha256_path(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(_CHUNK), b""):
            digest.update(chunk)
    return digest.hexdigest()


def _sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _valid_sha(value) -> bool:
    return isinstance(value, str) and bool(_HEX64.match(value))


def _int_field(fields: dict, key: str, failures: list[str], code: str,
               minimum: int | None = None, maximum: int | None = None,
               default: int | None = None) -> int | None:
    value = fields.get(key)
    if value is None:
        if default is not None:
            return default
        failures.append(f"{code}: missing {key}")
        return None
    try:
        number = int(value)
    except (TypeError, ValueError):
        failures.append(f"{code}: non-integer {key}={value!r}")
        return None
    if minimum is not None and number < minimum:
        failures.append(f"{code}: {key}={number} < {minimum}")
        return None
    if maximum is not None and number > maximum:
        failures.append(f"{code}: {key}={number} > {maximum}")
        return None
    return number


def _float_field(fields: dict, key: str, failures: list[str], code: str,
                 minimum: float | None = None, maximum: float | None = None) -> float | None:
    value = fields.get(key)
    if value is None:
        failures.append(f"{code}: missing {key}")
        return None
    try:
        number = float(value)
    except (TypeError, ValueError):
        failures.append(f"{code}: non-numeric {key}={value!r}")
        return None
    if not math.isfinite(number):
        failures.append(f"{code}: non-finite {key}={value!r}")
        return None
    if minimum is not None and number < minimum:
        failures.append(f"{code}: {key}={number} < {minimum}")
        return None
    if maximum is not None and number > maximum:
        failures.append(f"{code}: {key}={number} > {maximum}")
        return None
    return number


# ---------------------------------------------------------------------------
# failure markers / cleanup / terminal
# ---------------------------------------------------------------------------
_FAIL_MARKERS = (
    "SD_FAIL", "SD_FILE_FAIL", "SD_FILE_RELEASE_FAIL", "SD_CANCEL_FAIL",
    "SD_RELEASE_FAIL", "SD_UI_RELEASE_FAIL", "SD_EXCEPTION",
    "An exception occured at", "An exception occurred at",
    "TJS exception", "Uncaught exception",
)


def _check_fail_markers(lines: list[str], failures: list[str], code: str) -> None:
    for line in lines:
        for marker in _FAIL_MARKERS:
            if marker in line:
                failures.append(f"{code}: failure marker {marker!r} in {line[:160]!r}")
                break


def _check_clean(lines: list[str], failures: list[str], code: str = "clean") -> dict:
    clean = _one(lines, "SD_CLEAN", failures)
    if not clean:
        return clean
    if clean.get("ok") != "1":
        failures.append(f"{code}: SD_CLEAN ok != 1")
    errors = clean.get("errors")
    if errors is None:
        failures.append(f"{code}: SD_CLEAN errors missing")
    elif errors not in ("", "none"):
        failures.append(f"{code}: SD_CLEAN errors={errors!r}")
    for key in ("owners", "temps", "singles"):
        value = _int_field(clean, key, failures, code, minimum=0)
        if value not in (None, 0):
            failures.append(f"{code}: {key}={value} != 0")
    if clean.get("planned") != "0":
        failures.append(f"{code}: planned={clean.get('planned')!r} != 0")
    if clean.get("muted") != "1":
        failures.append(f"{code}: muted={clean.get('muted')!r} != 1")
    return clean


def _check_end(lines: list[str], failures: list[str], mode: str) -> dict:
    end = _one(lines, "SD_END", failures)
    if not end:
        return end
    if end.get("ok") != "1":
        failures.append("SD_END ok != 1")
    if end.get("failed") != "0":
        failures.append("SD_END failed != 0")
    if end.get("error") not in ("", "none"):
        failures.append(f"SD_END error={end.get('error')!r}")
    if end.get("mode") != mode:
        failures.append(f"SD_END mode={end.get('mode')!r} != {mode!r}")
    return end


def _load_json(path: Path) -> dict | None:
    if not path.is_file():
        return None
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return None
    return value if isinstance(value, dict) else None


def _read_console(run: Path) -> tuple[str | None, Path | None]:
    provenance = _load_json(run / "console-source.json")
    candidates: list[Path] = []
    if provenance:
        capture = provenance.get("capture") or {}
        recorded = capture.get("path") if isinstance(capture, dict) else ""
        if recorded:
            candidates.append(Path(recorded))
    candidates.extend([run / "console.logcat.txt", run / "krkr.console.log",
                       run / "native-console.txt", run / "console.txt",
                       run / "savedata" / "krkr.console.log",
                       run / "console" / "krkr.console.log"])
    for path in candidates:
        if not path.is_file():
            continue
        raw = path.read_bytes()
        if raw.startswith(b"\xff\xfe"):
            text = raw[2:].decode("utf-16-le", errors="replace")
        elif raw.startswith(b"\xfe\xff"):
            text = raw[2:].decode("utf-16-be", errors="replace")
        else:
            text = raw.decode("utf-8", errors="replace")
        return text, path
    return None, None


def _logcat_engine_messages(text: str) -> list[str]:
    out: list[str] = []
    for line in text.splitlines():
        match = _THREADTIME.match(line)
        if not match:
            continue
        tag, message = match.group(3), match.group(4)
        if tag == "SDL" or tag.startswith("SDL/"):
            out.append(message)
    return out


def _host_non_sd_lines(text: str) -> list[str]:
    out = []
    for line in text.splitlines():
        stripped = _HOST_TIME.sub("", line).strip()
        if stripped and not stripped.startswith("SD_"):
            out.append(stripped)
    return out


def _check_console_provenance(run: Path, provenance: dict, text: str, path: Path | None,
                              request: dict | None, schema: str, failures: list[str],
                              strict: bool) -> dict:
    if provenance.get("schema") not in CONSOLE_SOURCE_SCHEMAS:
        failures.append(f"console: provenance schema {provenance.get('schema')!r}")
    if strict and provenance.get("found") is not True:
        failures.append("console: provenance found != true")
    if strict and provenance.get("complete") is not True:
        failures.append("console: provenance complete != true")
    capture = provenance.get("capture")
    if not isinstance(capture, dict):
        failures.append("console: provenance capture missing")
        return {"present": True, "provenance": provenance}
    kind = capture.get("kind")
    engine_logging = provenance.get("engine_file_logging")
    if not isinstance(engine_logging, dict):
        failures.append("console: engine_file_logging missing")
        engine_logging = {}
    supported = engine_logging.get("supported")
    if kind == "android_logcat":
        if supported is not False:
            failures.append("console: Android logcat source claims file-logging support")
        if not engine_logging.get("reason"):
            failures.append("console: Android logcat source reason missing")
        if strict:
            for key in ("has_engine_tag", "has_non_sd_engine_line", "has_sd_end"):
                if capture.get(key) is not True:
                    failures.append(f"console: logcat capture {key} != true")
            if capture.get("truncated") is True:
                failures.append("console: logcat capture truncated")
            if request is not None and capture.get("pid") is not None:
                if int(capture.get("pid", -1)) != int(request.get("pid", -1)):
                    failures.append("console: logcat pid differs from run-request pid")
        messages = _logcat_engine_messages(text)
        if not messages:
            failures.append("console: no SDL/engine logcat lines")
        elif not any(not message.startswith("SD_") for message in messages):
            failures.append("console: logcat contains only SD_* fixture events")
        if strict:
            actual_request = request or _load_json(run / "run-request.json") or {}
            expected_run = actual_request.get("run") or run.name
            expected_pid = actual_request.get("pid", -1)
            for raw_line in text.splitlines():
                match = _THREADTIME.match(raw_line)
                if match and int(match.group(1)) != int(expected_pid):
                    failures.append("console: raw logcat pid differs from run-request pid")
                    break
            # END alone cannot show that the ring buffer retained the start.
            # Bind both existing fixture start markers to this exact run.
            for marker in ("SD_BOOT", "SD_RUN_BEGIN"):
                starts = [message for message in messages if message.startswith(marker + " ")]
                if len(starts) != 1:
                    failures.append(f"console: {marker} count {len(starts)} != 1")
                    continue
                try:
                    fields = parse_fields(starts[0])
                except ValueError as exc:
                    failures.append(f"console: {marker} parse {exc}")
                    continue
                if fields.get("run") != expected_run:
                    failures.append(f"console: {marker} run differs from run-request")
                expected_mode = actual_request.get("mode")
                if expected_mode and fields.get("mode") != expected_mode:
                    failures.append(f"console: {marker} mode differs from run-request")
    elif kind in ("logcore_file", "windows_console_file"):
        if supported is not True:
            failures.append("console: host LogCore source claims unsupported file logging")
        if not _host_non_sd_lines(text):
            failures.append("console: host console contains only SD_* fixture events")
    else:
        failures.append(f"console: unsupported provenance source kind {kind!r}")
    if not isinstance(provenance.get("file_search"), list):
        failures.append("console: provenance file_search missing")
    if path is not None:
        raw = path.read_bytes()
        if capture.get("bytes") != len(raw):
            failures.append("console: provenance bytes differ from console file")
        if capture.get("sha256") != _sha256_bytes(raw):
            failures.append("console: provenance sha256 differs from console file")
        recorded = str(capture.get("path") or "")
        if recorded and Path(recorded).name != path.name:
            failures.append("console: provenance path is not the console file read")
    return {"present": True, "path": str(path) if path else None,
            "source_kind": kind, "complete": provenance.get("complete") is True,
            "provenance": provenance}


def _check_console(run: Path, failures: list[str], mode: str,
                   result_end: dict, strict: bool, *,
                   request: dict | None = None, schema: str = "") -> dict:
    text, path = _read_console(run)
    if text is None:
        if strict:
            failures.append("console: missing complete console log")
        return {"present": False}
    _check_fail_markers([text], failures, "console")
    lines = text.splitlines()

    def console_marker(prefix: str) -> list[str]:
        found = []
        for line in lines:
            marker = line.find(prefix + " ")
            if marker >= 0:
                found.append(line[marker:])
        return found

    ends = console_marker("SD_END")
    if len(ends) != 1:
        failures.append(f"console: SD_END count {len(ends)} != 1")
    else:
        try:
            console_end = parse_fields(ends[0])
        except ValueError as exc:
            failures.append(f"console: SD_END parse {exc}")
            console_end = {}
        for key in ("ok", "failed", "error"):
            if console_end.get(key) != result_end.get(key):
                failures.append(f"console: SD_END {key} differs from result")
    cleans = console_marker("SD_CLEAN")
    if cleans:
        if len(cleans) != 1:
            failures.append("console: SD_CLEAN count != 1")
        else:
            try:
                console_clean = parse_fields(cleans[0])
            except ValueError as exc:
                failures.append(f"console: SD_CLEAN parse {exc}")
                console_clean = {}
            if console_clean.get("ok") != "1" or console_clean.get("errors") not in ("", "none"):
                failures.append("console: SD_CLEAN not clean")
    result = {"present": True, "path": str(path) if path else None,
              "sd_end_count": len(ends), "sd_clean_count": len(cleans)}
    provenance = _load_json(run / "console-source.json")
    if provenance is not None:
        result.update(_check_console_provenance(run, provenance, text, path, request, schema,
                                                failures, strict))
    else:
        # Legacy R005-R007 host files had no provenance sidecar; keep their
        # previous "console present and parsed" semantics. R008 must carry
        # console-source.json or it is not complete.
        result["complete"] = not schema.startswith(("R008", "R010"))
        if schema.startswith(("R008", "R010")) and strict:
            failures.append("console: provenance console-source.json missing")
    if path is not None and path.name == "native-console.txt" and schema.startswith(("R008", "R010")) and strict:
        failures.append("console: fixture/TJS native-console.txt is not a complete engine console")
    return result


def _check_console_probe(lines: list[str], failures: list[str], schema: str,
                         platform: str) -> dict:
    if not schema.startswith("R008"):
        return {}
    fields = _one(lines, "SD_CONSOLE_PROBE", failures)
    if not fields:
        return fields
    for key in ("set_ok", "start_log_called"):
        if fields.get(key) != "1":
            failures.append(f"console-probe: {key}={fields.get(key)!r} != 1")
    supported = _int_field(fields, "file_logging_supported", failures, "console-probe",
                           minimum=0, maximum=1)
    readback_len = _int_field(fields, "readback_len", failures, "console-probe", minimum=0)
    if platform == "android":
        if supported != 0:
            failures.append("console-probe: Android claims krkr.console.log support")
        if readback_len not in (None, 0):
            failures.append("console-probe: Android Debug.logLocation readback is not empty")
        if fields.get("readback") != "empty":
            failures.append("console-probe: Android readback is not 'empty'")
    else:
        if supported != 1:
            failures.append("console-probe: host does not report file logging")
        if readback_len in (None, 0):
            failures.append("console-probe: host Debug.logLocation readback is empty")
        if fields.get("readback") == "empty":
            failures.append("console-probe: host readback is empty")
    return fields


def _check_io_probe(run: Path, lines: list[str], failures: list[str]) -> dict:
    fields = _one(lines, "SD_IO", failures)
    if fields:
        for key in ("text_save", "enabled"):
            if fields.get(key) != "1":
                failures.append(f"io: SD_IO {key}={fields.get(key)!r} != 1")
    path = run / "io-roundtrip.txt"
    if not path.is_file():
        failures.append("io: io-roundtrip.txt missing")
        return {"present": False}
    try:
        raw = path.read_bytes()
        if not raw.startswith(b"\xff\xfe"):
            failures.append("io: probe file is not UTF-16LE+BOM")
        text = raw[2:].decode("utf-16-le")
        got = text.splitlines()
    except (OSError, UnicodeDecodeError) as exc:
        failures.append(f"io: probe unreadable {exc}")
        return {"present": True, "path": str(path)}
    if got != IO_PROBE_LINES:
        failures.append(f"io: probe content mismatch lines={len(got)}")
    return {"present": True, "path": str(path), "bytes": len(raw),
            "sha256": _sha256_bytes(raw), "lines": len(got),
            "load_supported": fields.get("load_supported"),
            "roundtrip": fields.get("roundtrip")}


def _image_content(path: Path) -> tuple[int, str]:
    image = load_rgba(path)
    nonzero = int(np.count_nonzero(image[:, :, 3]))
    return nonzero, _sha256_bytes(image.tobytes())


def _check_process(run: Path, failures: list[str], strict: bool,
                   expected_engine_sha: str | None = None) -> dict:
    path = run / "process.json"
    obs_path = run / "process-observation.json"
    if path.is_file():
        try:
            proc = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, ValueError) as exc:
            failures.append(f"process: unreadable {exc}")
            return {"present": True, "path": str(path), "state": "unknown"}
        if proc.get("timed_out") is True:
            failures.append("process: timed_out=true")
        try:
            exit_code = int(proc.get("exit_code"))
        except (TypeError, ValueError):
            failures.append(f"process: exit_code={proc.get('exit_code')!r}")
            exit_code = None
        if exit_code not in (None, 0):
            failures.append(f"process: exit_code={exit_code} != 0")
        if expected_engine_sha and proc.get("engine_sha256"):
            if proc["engine_sha256"] != expected_engine_sha:
                failures.append("process: engine sha256 differs from identity")
        state = "known" if exit_code is not None else "unknown"
        if strict and state != "known":
            failures.append("process: exit state unknown (no fabricated exit 0)")
        return {"present": True, "path": str(path), "exit_code": exit_code,
                "timed_out": bool(proc.get("timed_out")), "state": state, "raw": proc}
    if obs_path.is_file():
        try:
            obs = json.loads(obs_path.read_text(encoding="utf-8"))
        except (OSError, ValueError) as exc:
            failures.append(f"process: observation unreadable {exc}")
            return {"present": True, "path": str(obs_path), "state": "unknown"}
        observed = obs.get("observed") is True
        try:
            exit_code = int(obs.get("exit_code")) if obs.get("exit_code") is not None else None
        except (TypeError, ValueError):
            exit_code = None
        state = "known" if observed and exit_code is not None else "unknown"
        if state == "known" and exit_code != 0:
            failures.append(f"process: observed exit_code={exit_code} != 0")
        if strict and state != "known":
            failures.append(f"process: ApplicationExitInfo unknown reason={obs.get('reason')!r}")
        return {"present": True, "path": str(obs_path), "exit_code": exit_code,
                "reason": obs.get("reason"), "state": state, "raw": obs}
    if strict:
        failures.append("process: process.json/process-observation.json missing "
                        "(incomplete terminal evidence; no fabricated exit)")
    return {"present": False, "state": "unknown"}


# ---------------------------------------------------------------------------
# identity / input binding
# ---------------------------------------------------------------------------
def _identity_binding(header: dict, input_fields: dict, identity: dict | None,
                      request: dict | None, failures: list[str],
                      strict_request: bool) -> None:
    required = ("fixture_sha256", "production_sha256", "engine_sha256",
                "table_T1", "table_T2", "image_a", "image_b", "data_xp3_sha256")
    for key in required:
        if not input_fields.get(key):
            failures.append(f"SD_INPUT: missing {key}")
    if input_fields.get("data_xp3_sha256") in ("external_manifest_sha256", "PENDING"):
        failures.append("SD_INPUT: data_xp3_sha256 not a concrete hash")
    if not identity:
        return
    for key in ("build_id", "app_id", "version_name", "canvas", "abi"):
        if not identity.get(key):
            failures.append(f"identity: missing {key}")
    if header.get("build") != identity.get("build_id"):
        failures.append("identity: build id mismatch")
    if header.get("app") != identity.get("app_id"):
        failures.append("identity: app id mismatch")
    if header.get("version") != identity.get("version_name"):
        failures.append("identity: version name mismatch")
    if header.get("canvas") != identity.get("canvas"):
        failures.append("identity: canvas mismatch")
    if header.get("abi") != identity.get("abi"):
        failures.append("identity: abi mismatch")
    if identity.get("version_code") is not None and header.get("version_code") is not None:
        if int(header["version_code"]) != int(identity["version_code"]):
            failures.append("identity: version code mismatch")
    source = identity.get("source") or {}
    if not isinstance(source, dict):
        failures.append("identity: source missing")
        source = {}
    if input_fields.get("fixture_sha256") != source.get("fixture_sha256"):
        failures.append("identity: fixture hash mismatch")
    if input_fields.get("production_sha256") != source.get("production_sha256"):
        failures.append("identity: production hash mismatch")
    if source.get("production_sha256") != PRODUCTION_SHA:
        failures.append("identity: production module is not the frozen planned=false source")
    if source.get("production_default_planned") is not False:
        failures.append("identity: production_default_planned is not false")
    if input_fields.get("runtime_production_sha256") != source.get("runtime_production_sha256"):
        failures.append("identity: runtime production hash mismatch")
    if not isinstance(identity.get("expected_media"), list) or not identity["expected_media"]:
        failures.append("identity: expected_media missing/empty")
    for key in ("data_xp3_bytes", "data_xp3_file_count"):
        value = identity.get(key)
        if not isinstance(value, int) or isinstance(value, bool) or value <= 0:
            failures.append(f"identity: {key} missing/not positive")
    tables = identity.get("tables") or {}
    for key, field in (("T1", "table_T1"), ("T2", "table_T2")):
        expected = (tables.get(key) or {}).get("sha256")
        if not expected:
            failures.append(f"identity: table {key} missing")
        elif input_fields.get(field) != expected:
            failures.append(f"identity: table {key} hash mismatch")
    images = identity.get("images") or {}
    for key, field in (("A", "image_a"), ("B", "image_b")):
        expected = (images.get(key) or {}).get("sha256")
        if not expected:
            failures.append(f"identity: image {key} missing")
        elif input_fields.get(field) != expected:
            failures.append(f"identity: image {key} hash mismatch")
    data_sha = identity.get("data_xp3_sha256")
    if not _valid_sha(data_sha):
        failures.append("identity: data_xp3_sha256 missing/malformed")
    elif input_fields.get("data_xp3_sha256") != data_sha:
        failures.append("identity: data.xp3 hash mismatch")
    native = identity.get("native") or {}
    expected_engine = (native.get("libkrkrz.so") or {}).get("sha256")
    if not _valid_sha(expected_engine):
        failures.append("identity: native libkrkrz.so hash missing")
    elif input_fields.get("engine_sha256") != expected_engine:
        failures.append("identity: engine hash mismatch")
    if request is None:
        if strict_request:
            failures.append("run-request.json missing")
        return
    if request.get("mode") != header.get("mode"):
        failures.append("run-request: mode mismatch")
    if request.get("run") != header.get("run"):
        failures.append("run-request: run id mismatch")
    if request.get("app_id") and request["app_id"] != identity.get("app_id"):
        failures.append("run-request: app id mismatch")
    if request.get("version_code") is not None and identity.get("version_code") is not None:
        if int(request["version_code"]) != int(identity["version_code"]):
            failures.append("run-request: version code mismatch")
    if request.get("identity_build") and request["identity_build"] != identity.get("build_id"):
        failures.append("run-request: build id mismatch")
    if request.get("data_xp3_sha256") and request["data_xp3_sha256"] != data_sha:
        failures.append("run-request: data hash mismatch")
    if request.get("fixture_sha256") and request["fixture_sha256"] != source.get("fixture_sha256"):
        failures.append("run-request: fixture hash mismatch")


def _load_request(run: Path) -> dict | None:
    path = run / "run-request.json"
    if not path.is_file():
        return None
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return {}


# ---------------------------------------------------------------------------
# images / traces
# ---------------------------------------------------------------------------
def load_rgba(path: Path) -> np.ndarray:
    if path.suffix.lower() == ".bmp":
        return load_bmp32(path)
    with Image.open(path) as image:
        return np.asarray(image.convert("RGBA"))


def compare_images(a: Path, b: Path) -> dict:
    aa = load_rgba(a)
    bb = load_rgba(b)
    if aa.shape[:2] != (CANVAS[1], CANVAS[0]) or bb.shape[:2] != (CANVAS[1], CANVAS[0]):
        return dict(equal=False, reason="canvas", a_size=list(aa.shape), b_size=list(bb.shape))
    result = compare_rgba(aa, bb)
    result["a"] = str(a)
    result["b"] = str(b)
    result["canvas"] = [int(aa.shape[1]), int(aa.shape[0])]
    return result


def _image_path(run: Path, sample: str, suffix: str, fmt: str | None) -> Path | None:
    folder = run / "frames"
    if fmt == "png":
        path = folder / f"{sample}_{suffix}.png"
        return path if path.is_file() else None
    if fmt == "bmp32":
        path = folder / f"{sample}_{suffix}.bmp"
        return path if path.is_file() else None
    for ext in ("png", "bmp"):
        path = folder / f"{sample}_{suffix}.{ext}"
        if path.is_file():
            return path
    return None


def _trace_section_items(text: str) -> tuple[list[dict], list[dict], list[dict], list[dict]]:
    return parse_trace_text(text)


def _validate_trace_text(text: str, failures: list[str], code: str,
                         frame: dict, side: str) -> dict:
    try:
        nodes, clocks, events, sounds = _trace_section_items(text)
    except ValueError as exc:
        failures.append(f"{code}: trace parse {exc}")
        return {}
    for node in nodes:
        for key in ("n", "src", "rev", "w", "h", "rect", "mat", "o", "b"):
            if key not in node:
                failures.append(f"{code}: node missing {key}")
        if node.get("src") in ("", "unknown"):
            failures.append(f"{code}: node source slot {node.get('src')!r}")
        try:
            if int(node.get("rev", "-1")) < 0:
                failures.append(f"{code}: node negative revision")
            if int(node.get("w", "0")) <= 0 or int(node.get("h", "0")) <= 0:
                failures.append(f"{code}: node non-positive size")
            rect = [int(v) for v in node.get("rect", "").split(",")]
            if len(rect) != 4:
                failures.append(f"{code}: node rect not 4 values")
            mat = [float(v) for v in node.get("mat", "").split(",")]
            if len(mat) != 12 or not all(math.isfinite(v) for v in mat):
                failures.append(f"{code}: node matrix not 12 finite values")
            opacity = int(node.get("o", "-1"))
            if not 0 <= opacity <= 255:
                failures.append(f"{code}: node opacity {opacity}")
            blend = int(node.get("b", "-1"))
            if blend < 0:
                failures.append(f"{code}: node blend {blend}")
        except ValueError:
            failures.append(f"{code}: node numeric field malformed")
    for clock in clocks:
        for key in ("k", "m", "in", "tr"):
            if key not in clock:
                failures.append(f"{code}: clock missing {key}")
        if not clock.get("k"):
            failures.append(f"{code}: clock key empty")
        try:
            int(clock.get("in", "-1"))
        except ValueError:
            failures.append(f"{code}: clock input {clock.get('in')!r}")
    for event in events:
        for key in ("e", "tr", "t", "key", "st", "v"):
            if key not in event:
                failures.append(f"{code}: event missing {key}")
    for sound in sounds:
        for key in ("k", "tr", "st", "v", "t", "played"):
            if key not in sound:
                failures.append(f"{code}: sound missing {key}")
    counts = dict(nodes=len(nodes), clocks=len(clocks), events=len(events), sounds=len(sounds))
    for name, count in counts.items():
        declared = frame.get({"nodes": f"nodes{side}", "clocks": f"clocks{side}",
                              "events": f"events{side}", "sounds": f"sounds{side}"}[name])
        if declared is None or int(declared) != count:
            failures.append(f"{code}: parsed {name}={count} != frame {declared!r}")
    if int(frame.get(f"trace{side}_len", "-1")) != len(text):
        failures.append(f"{code}: trace length != frame")
    if int(frame.get(f"trace{side}", "-1")) != trace_hash(text):
        failures.append(f"{code}: trace hash != frame")
    return counts


def _load_trace_archive(run: Path, case: str) -> list[dict] | None:
    path = _trace_path(run, case)
    if path is None:
        return None
    try:
        return decode_traces(path)
    except ValueError:
        return None


# ---------------------------------------------------------------------------
# correctness
# ---------------------------------------------------------------------------
def validate_correctness(run: Path, identity: dict | None, *,
                         strict: bool = True, console_text: str | None = None) -> dict:
    failures: list[str] = []
    result_path = _result_path(run)
    if result_path is None:
        return dict(ok=False, failures=["result.trace.txt/.bmp missing"], mode="correctness",
                    complete=False, device_pass=False)
    try:
        lines = decode_result(result_path)
    except (ValueError, OSError) as exc:
        return dict(ok=False, failures=[f"result parse: {exc}"], mode="correctness",
                    complete=False, device_pass=False)
    _check_fail_markers(lines, failures, "result")
    header = _one(lines, "SD_RESULT", failures)
    input_fields = _one(lines, "SD_INPUT", failures)
    _one(lines, "SD_CLOCK", failures)
    platform = _platform(lines, header.get("schema", ""), failures, "result")
    if header.get("mode") != "correctness":
        failures.append("mode != correctness")
    if header.get("canvas") != "1280x720":
        failures.append("canvas != 1280x720")
    request = _load_request(run)
    _identity_binding(header, input_fields, identity, request, failures, strict)
    is_r007plus = str(header.get("schema", "")).startswith(("R007", "R008"))
    is_r008 = str(header.get("schema", "")).startswith("R008")
    io_probe = _check_io_probe(run, lines, failures) if is_r007plus else {}
    checkpoint = _check_checkpoint(run, failures, strict) if is_r007plus else {"present": False}
    console_probe = _check_console_probe(lines, failures, header.get("schema", ""),
                                         platform.get("platform", "")) if is_r008 else {}
    if is_r007plus and result_path.suffix.lower() == ".txt":
        if not lines[-1].startswith("SD_EOF "):
            failures.append(f"result: text terminator {lines[-1][:40]!r} is not SD_EOF")
        else:
            try:
                declared = int(lines[-1].split("lines=", 1)[1])
            except (IndexError, ValueError):
                declared = -1
            if declared != len(lines):
                failures.append(f"result: EOF lines {declared} != {len(lines)}")

    frames: list[dict] = []
    frame_lines: list[tuple[int, str]] = []
    for index, line in enumerate(lines):
        if line.startswith("SD_FRAME "):
            frame_lines.append((index, line))
    for _, line in frame_lines:
        fields = _fields(line, failures, "SD_FRAME")
        if fields:
            frames.append(fields)
    if len(frames) != len(EXPECTED_SEQUENCE):
        failures.append(f"frame count {len(frames)} != {len(EXPECTED_SEQUENCE)}")
    samples = [f.get("sample", "") for f in frames]
    if len(set(samples)) != len(samples):
        failures.append("duplicate frame sample")
    for expected, got in zip(EXPECTED_SEQUENCE, frames):
        code = f"frame {expected['sample_id']}"
        if got.get("sample") != expected["sample_id"]:
            failures.append(f"{code}: sample {got.get('sample')!r}")
        if str(got.get("idx")) != str(expected["idx"]):
            failures.append(f"{code}: idx {got.get('idx')!r} != {expected['idx']!r}")
        if str(got.get("t")) != str(expected["time"]):
            failures.append(f"{code}: t {got.get('t')!r} != {expected['time']!r}")
        if str(got.get("reenter")) != str(expected["reenter"]):
            failures.append(f"{code}: reenter {got.get('reenter')!r}")
        if str(got.get("revision")) != str(expected["revision"]):
            failures.append(f"{code}: revision {got.get('revision')!r} != {expected['revision']!r}")
    if set(samples) != EXPECTED_SAMPLE_SET:
        failures.append("frame sample set differs from R004 manifest")
    planned_a = 0
    planned_b = 0
    for frame in frames:
        sample = frame.get("sample", "?")
        if frame.get("trace_diff") != "0":
            failures.append(f"trace_diff {sample}")
        if frame.get("traceA") != frame.get("traceB"):
            failures.append(f"trace hash A/B differ {sample}")
        if frame.get("traceA_len") != frame.get("traceB_len"):
            failures.append(f"trace length A/B differ {sample}")
        if frame.get("canvasA") != "1280x720" or frame.get("canvasB") != "1280x720":
            failures.append(f"canvas != 1280x720 {sample}")
        for key in ("plannedA", "plannedB", "nodesA", "nodesB", "clocksA", "clocksB",
                    "eventsA", "eventsB", "soundsA", "soundsB"):
            _int_field(frame, key, failures, sample, minimum=0)
        try:
            planned_a += int(frame.get("plannedA", "-1"))
            planned_b += int(frame.get("plannedB", "-1"))
        except ValueError:
            failures.append(f"planned parse {sample}")
        if frame.get("fmtA") not in ("png", "bmp32") or frame.get("fmtB") not in ("png", "bmp32"):
            failures.append(f"image format {sample}")
    if planned_a != 0:
        failures.append(f"A planned total {planned_a} != 0")
    if planned_b <= 0:
        failures.append("B planned path never used")
    # cancel must have explicit cleanup evidence before the reentry frame
    cancel = _one(lines, "SD_CANCEL", failures)
    if cancel:
        if cancel.get("ok") != "1":
            failures.append("SD_CANCEL ok != 1")
        if cancel.get("errors") not in ("", "none"):
            failures.append(f"SD_CANCEL errors={cancel.get('errors')!r}")
        for key in ("owners", "temps"):
            value = _int_field(cancel, key, failures, "SD_CANCEL", minimum=0)
            if value not in (None, 0):
                failures.append(f"SD_CANCEL {key}={value} != 0")
        if cancel.get("planned") != "0":
            failures.append("SD_CANCEL planned != 0")
        cancel_pos = next((i for i, line in enumerate(lines) if line.startswith("SD_CANCEL ")), -1)
        reenter_pos = next((i for i, line in enumerate(lines)
                            if line.startswith("SD_FRAME ") and "c5-cancel-t1-reenter" in line), -1)
        if reenter_pos < 0:
            failures.append("cancel reentry frame missing")
        elif cancel_pos < 0 or cancel_pos > reenter_pos:
            failures.append("cancel cleanup not before reentry")
    else:
        failures.append("SD_CANCEL record missing")

    # per-case trace archives
    trace_total = 0
    trace_counts = {name: 0 for name in TRACE_SECTIONS}
    for case in CASES:
        expected = [f for f in EXPECTED_SEQUENCE if f["case_id"] == case]
        records = _load_trace_archive(run, case)
        if records is None:
            failures.append(f"missing/unreadable traces-{case}.bmp")
            continue
        if len(records) != len(expected):
            failures.append(f"{case} traces {len(records)} != {len(expected)}")
        trace_total += len(records)
        rec_samples = [r["sample"] for r in records]
        if len(set(rec_samples)) != len(rec_samples):
            failures.append(f"{case} duplicate trace sample")
        if rec_samples != [f["sample_id"] for f in expected]:
            failures.append(f"{case} trace sample order differs")
        rec_map = {r["sample"]: r for r in records}
        for frame in expected:
            sample = frame["sample_id"]
            rec = rec_map.get(sample)
            got = next((f for f in frames if f.get("sample") == sample), None)
            if rec is None:
                failures.append(f"{case} missing trace record {sample}")
                continue
            if not rec["a"] or not rec["b"]:
                failures.append(f"{sample} empty trace")
                continue
            if rec["a"] != rec["b"]:
                failures.append(f"{sample} semantic trace differs")
            for side in ("A", "B"):
                text = rec["a"] if side == "A" else rec["b"]
                counts = _validate_trace_text(text, failures, f"{sample}/{side}", got or {}, side)
                for key, value in counts.items():
                    trace_counts[key] += value
            if got:
                if got.get("trace_diff") != "0":
                    failures.append(f"{sample}: trace_diff")
                if got.get("traceA") != got.get("traceB"):
                    failures.append(f"{sample}: trace hash A/B")
    if trace_total != len(EXPECTED_SEQUENCE):
        failures.append(f"trace records {trace_total} != {len(EXPECTED_SEQUENCE)}")
    for key, value in trace_counts.items():
        if value <= 0:
            failures.append(f"trace section {key} empty for every sample")

    # full RGBA image pairs and rebind controls
    image_pairs = 0
    diff_frames = 0
    controls = 0
    content_frames = 0
    node_frames = 0
    signatures: set[str] = set()
    for frame in frames:
        sample = frame.get("sample", "")
        a = _image_path(run, sample, "a", frame.get("fmtA"))
        b = _image_path(run, sample, "b", frame.get("fmtB"))
        if a is None or b is None:
            failures.append(f"missing image pair {sample}")
            continue
        image_pairs += 1
        try:
            aa = load_rgba(a)
            bb = load_rgba(b)
            if aa.shape[:2] != (CANVAS[1], CANVAS[0]) or bb.shape[:2] != (CANVAS[1], CANVAS[0]):
                failures.append(f"canvas shape {sample}")
                continue
            cmp = compare_rgba(aa, bb)
            if int(np.count_nonzero(aa[:, :, 3])) > 0:
                content_frames += 1
            signatures.add(_sha256_bytes(aa.tobytes()))
        except (OSError, ValueError) as exc:
            failures.append(f"image unreadable {sample}: {exc}")
            continue
        try:
            if int(frame.get("nodesA", "0")) > 0 and int(frame.get("nodesB", "0")) > 0:
                node_frames += 1
        except ValueError:
            pass
        if not cmp.get("equal"):
            diff_frames += 1
            failures.append(f"RGBA mismatch {sample} diff={cmp.get('diff_pixels')} max={cmp.get('max_rgba')}")
        if frame.get("sample", "").startswith("c4-rebind-t1-") and frame.get("reenter") == "0":
            c1 = _image_path(run, sample, "c1", None)
            c2 = _image_path(run, sample, "c2", None)
            if c1 is None or c2 is None:
                failures.append(f"rebind control image missing {sample}")
                continue
            controls += 1
            cmp1 = compare_images(c1, a)
            if not cmp1.get("equal"):
                failures.append(f"rebind C1 != A {sample}")
            cmp2 = compare_images(c2, a)
            index = int(frame.get("idx", "-1"))
            rebind_index = int(CASE_MAP["c4-rebind-t1"].get("rebind_index", 2))
            if index < rebind_index:
                if cmp2.get("equal"):
                    failures.append(f"rebind C2 unexpectedly equals A before rebind {sample}")
            elif not cmp2.get("equal"):
                failures.append(f"rebind C2 != A after rebind {sample}")
    if image_pairs != len(EXPECTED_SEQUENCE):
        failures.append(f"image pairs {image_pairs} != {len(EXPECTED_SEQUENCE)}")
    if controls != 6:
        failures.append(f"rebind controls {controls} != 6")
    # Non-degeneracy: the old capture compared ambient title-screen snapshots;
    # a constant or fully transparent sequence must never pass as animation.
    # Applied to the R007 contract; legacy synthetic fixtures keep their checks.
    if is_r007plus:
        if content_frames < max(1, len(EXPECTED_SEQUENCE) // 2):
            failures.append(f"content frames {content_frames} < {max(1, len(EXPECTED_SEQUENCE) // 2)}")
        if len(signatures) < 2:
            failures.append(f"image sequence has {len(signatures)} distinct frame(s)")
        if node_frames == 0:
            failures.append("no frame emitted any animation node")

    done = _one(lines, "SD_CB_DONE", failures)
    if done:
        if done.get("cases") != "6":
            failures.append("SD_CB_DONE cases != 6")
        if done.get("frames") != str(len(EXPECTED_SEQUENCE)):
            failures.append("SD_CB_DONE frames != expected")
    _check_clean(lines, failures)
    end = _check_end(lines, failures, "correctness")
    process = _check_process(run, failures, strict,
                             (identity or {}).get("native", {}).get("libkrkrz.so", {}).get("sha256"))
    console = _check_console(run, failures, "correctness", end, strict,
                             request=request, schema=header.get("schema", ""))
    content_ok = not failures
    complete = bool(strict and content_ok and result_path.suffix.lower() == ".txt"
                    and checkpoint.get("final_stage") in ("exit", "finish_written")
                    and process.get("state") == "known"
                    and console.get("present") is True
                    and console.get("complete") is True)
    return dict(ok=not failures, content_ok=content_ok, strict=strict,
                complete=complete, device_pass=False, failures=failures,
                mode="correctness", frames=len(frames), traces=trace_total,
                image_pairs=image_pairs, diff_frames=diff_frames, controls=controls,
                content_frames=content_frames, distinct_images=len(signatures),
                planned_a=planned_a, planned_b=planned_b, trace_counts=trace_counts,
                console=console, console_probe=console_probe,
                process=process, checkpoint=checkpoint, io=io_probe,
                platform=platform, schema=header.get("schema"), summary=end,
                last_checkpoint=checkpoint.get("last", {}))


# ---------------------------------------------------------------------------
# small / partial-run smoke validation (no full 62-frame claim)
# ---------------------------------------------------------------------------
def validate_smoke(run: Path, identity: dict | None = None, *,
                   strict_terminal: bool = True,
                   expected_frames: int | None = None) -> dict:
    """Validate format/lifecycle of a small or partial run without claiming the
    full protocol.  With strict_terminal=False it reports the last checkpoint
    and never turns missing terminal evidence into a device pass."""
    failures: list[str] = []
    result_path = _result_path(run)
    if result_path is None:
        cp = _check_checkpoint(run, failures, False)
        return dict(ok=False, complete=False, device_pass=False,
                    failures=["result.trace.txt/.bmp missing"] + failures,
                    mode="smoke", checkpoint=cp, last_checkpoint=cp.get("last", {}))
    try:
        lines = decode_result(result_path)
    except (ValueError, OSError) as exc:
        return dict(ok=False, complete=False, device_pass=False,
                    failures=[f"result parse: {exc}"], mode="smoke")
    _check_fail_markers(lines, failures, "result")
    header = _one(lines, "SD_RESULT", failures)
    _one(lines, "SD_INPUT", failures)
    platform = _platform(lines, header.get("schema", ""), failures, "result")
    io_probe = _check_io_probe(run, lines, failures)
    checkpoint = _check_checkpoint(run, failures, strict_terminal)
    frames: list[dict] = []
    for line in lines:
        if line.startswith("SD_FRAME "):
            frames.append(_fields(line, failures, "SD_FRAME"))
    if not frames:
        failures.append("smoke: no SD_FRAME records")
    if expected_frames is not None and len(frames) != expected_frames:
        failures.append(f"smoke: frames {len(frames)} != {expected_frames}")
    content = 0
    nodes = 0
    signatures: set[str] = set()
    by_case: dict[str, list[str]] = {}
    for frame in frames:
        sample = frame.get("sample", "")
        case = next((name for name in CASE_MAP if sample.startswith(name + "-")), "")
        if sample:
            by_case.setdefault(case, []).append(sample)
        a = _image_path(run, sample, "a", frame.get("fmtA"))
        b = _image_path(run, sample, "b", frame.get("fmtB"))
        if a is None or b is None:
            failures.append(f"smoke: missing image pair {sample}")
            continue
        try:
            aa = load_rgba(a)
            bb = load_rgba(b)
            if int(np.count_nonzero(aa[:, :, 3])) > 0:
                content += 1
            signatures.add(_sha256_bytes(aa.tobytes()))
            if int(frame.get("nodesA", "0")) > 0 and int(frame.get("nodesB", "0")) > 0:
                nodes += 1
            if not compare_rgba(aa, bb).get("equal"):
                failures.append(f"smoke: RGBA mismatch {sample}")
        except (OSError, ValueError) as exc:
            failures.append(f"smoke: image unreadable {sample}: {exc}")
    if content == 0:
        failures.append("smoke: all frames are fully transparent")
    if len(signatures) < 2 and len(frames) > 1:
        failures.append("smoke: image sequence is constant")
    if nodes == 0 and frames:
        failures.append("smoke: no animation node emitted")
    for case, samples in by_case.items():
        if not case:
            failures.append(f"smoke: unknown sample case {samples[0]!r}")
            continue
        records = _load_trace_archive(run, case)
        if records is None:
            failures.append(f"smoke: traces-{case}.txt/.bmp missing/unreadable")
            continue
        if [r["sample"] for r in records] != samples:
            failures.append(f"smoke: {case} trace sample order differs")
        for rec in records:
            if not rec["a"] or not rec["b"]:
                failures.append(f"smoke: empty trace {rec['sample']}")
            elif rec["a"] != rec["b"]:
                failures.append(f"smoke: A/B trace differs {rec['sample']}")
    terminal = False
    request = _load_request(run)
    console_probe = _check_console_probe(lines, failures, header.get("schema", ""),
                                         platform.get("platform", ""))
    if strict_terminal:
        _check_clean(lines, failures)
        end = _check_end(lines, failures, header.get("mode", "correctness"))
        process = _check_process(run, failures, True,
                                 (identity or {}).get("native", {}).get("libkrkrz.so", {}).get("sha256"))
        console = _check_console(run, failures, header.get("mode", "correctness"), end, True,
                                 request=request, schema=header.get("schema", ""))
        terminal = bool(result_path.suffix.lower() == ".txt" and lines[-1].startswith("SD_EOF "))
        if not terminal:
            failures.append("smoke: result is not SD_EOF-terminated")
    else:
        process = _check_process(run, failures, False)
        console = _check_console(run, failures, header.get("mode", "correctness"), {}, False,
                                 request=request, schema=header.get("schema", ""))
        terminal = bool(lines and lines[-1].startswith("SD_EOF "))
    content_ok = not failures
    complete = bool(strict_terminal and content_ok and terminal
                    and process.get("state") == "known"
                    and console.get("present") is True
                    and console.get("complete") is True)
    return dict(ok=not failures, content_ok=content_ok, strict=strict_terminal,
                complete=complete, device_pass=False, failures=failures,
                mode="smoke", result=str(result_path), frames=len(frames),
                content_frames=content, distinct_images=len(signatures),
                node_frames=nodes, io=io_probe, checkpoint=checkpoint,
                platform=platform, process=process, console=console,
                console_probe=console_probe,
                last_checkpoint=checkpoint.get("last", {}),
                note="Smoke/partial validation only; not the full 62-frame protocol "
                     "and never an Android PASS.")


# ---------------------------------------------------------------------------
# benchmark
# ---------------------------------------------------------------------------
def _clamp(value: int, low: int, high: int) -> int:
    return max(low, min(high, value))


def validate_benchmark(run: Path, identity: dict | None, *,
                       strict: bool = True) -> dict:
    failures: list[str] = []
    result_path = _result_path(run)
    if result_path is None:
        return dict(ok=False, complete=False, device_pass=False,
                    failures=["result.trace.txt/.bmp missing"], mode="benchmark")
    try:
        lines = decode_result(result_path)
    except (ValueError, OSError) as exc:
        return dict(ok=False, complete=False, device_pass=False,
                    failures=[f"result parse: {exc}"], mode="benchmark")
    _check_fail_markers(lines, failures, "result")
    header = _one(lines, "SD_RESULT", failures)
    input_fields = _one(lines, "SD_INPUT", failures)
    platform = _platform(lines, header.get("schema", ""), failures, "result")
    is_r007plus = str(header.get("schema", "")).startswith(("R007", "R008"))
    is_r008 = str(header.get("schema", "")).startswith("R008")
    checkpoint = _check_checkpoint(run, failures, strict) if is_r007plus else {"present": False}
    console_probe = _check_console_probe(lines, failures, header.get("schema", ""),
                                         platform.get("platform", "")) if is_r008 else {}
    begin = _one(lines, "SD_BM_BEGIN", failures)
    done = _one(lines, "SD_BM_DONE", failures)
    if header.get("mode") != "benchmark":
        failures.append("mode != benchmark")
    if header.get("canvas") != "1280x720":
        failures.append("canvas != 1280x720")
    request = _load_request(run)
    _identity_binding(header, input_fields, identity, request, failures, strict)
    if begin:
        if begin.get("plan") != "12":
            failures.append("SD_BM_BEGIN plan != 12")
        if begin.get("duration_ms") != "3000":
            failures.append("SD_BM_BEGIN duration != 3000")
        if begin.get("drift_ms") != "1000":
            failures.append("SD_BM_BEGIN drift != 1000")
        if begin.get("muted") != "1":
            failures.append("SD_BM_BEGIN not muted")
    if done:
        if done.get("passes") != "12":
            failures.append("SD_BM_DONE passes != 12")
        if done.get("expected") != "12":
            failures.append("SD_BM_DONE expected != 12")

    passes: list[dict] = []
    for line in lines:
        if line.startswith("SD_BM_PASS "):
            passes.append(_fields(line, failures, "SD_BM_PASS"))
    if len(passes) != 12:
        failures.append(f"passes {len(passes)} != 12")
    rows_headers: list[dict] = []
    for line in lines:
        if line.startswith("SD_BM_ROWS "):
            rows_headers.append(_fields(line, failures, "SD_BM_ROWS"))
    if len(rows_headers) != 12:
        failures.append(f"pass row containers {len(rows_headers)} != 12")
    frames: list[dict] = []
    for line in lines:
        if line.startswith("SD_BM_FRAME "):
            frames.append(_fields(line, failures, "SD_BM_FRAME"))
    if not frames:
        failures.append("no frame rows")
    fmt_seen = set()
    row_seen: set[tuple[int, int]] = set()
    by_seq: dict[int, list[dict]] = {}
    for frame in frames:
        seq = _int_field(frame, "seq", failures, "SD_BM_FRAME", minimum=0)
        n = _int_field(frame, "n", failures, "SD_BM_FRAME", minimum=0)
        _int_field(frame, "pass", failures, "SD_BM_FRAME", minimum=0)
        _int_field(frame, "anim_ms", failures, "SD_BM_FRAME", minimum=0)
        _int_field(frame, "tick_ms", failures, "SD_BM_FRAME", minimum=0)
        _int_field(frame, "gap_ms", failures, "SD_BM_FRAME", minimum=0)
        _int_field(frame, "render_ms", failures, "SD_BM_FRAME", minimum=0, maximum=3_600_000)
        _int_field(frame, "planned", failures, "SD_BM_FRAME", minimum=0, maximum=1)
        if seq is None or n is None:
            continue
        if (seq, n) in row_seen:
            failures.append(f"duplicate frame row seq={seq} n={n}")
        row_seen.add((seq, n))
        by_seq.setdefault(seq, []).append(frame)
        fmt_seen.add(frame.get("phase", ""))
    if len(by_seq) != 12 or sorted(by_seq) != list(range(12)):
        failures.append(f"frame seqs {sorted(by_seq)} != 0..11")
    if len(frames) == 0 or len(row_seen) != len(frames):
        failures.append("duplicate frame rows")

    formal: dict[int, dict] = {}
    total_frames = 0
    zero_ms = 0
    target_hz_values = set()
    supported_values = set()
    rs_effective_values = set()
    rs_updated_any = False
    pass_by_seq = {i: p for i, p in enumerate(passes)}
    all_ratios: list[dict] = []
    for seq, entry in enumerate(EXPECTED_PLAN):
        phase, pid, path = entry
        if seq not in pass_by_seq:
            continue
        p = pass_by_seq[seq]
        code = f"pass seq={seq}"
        if str(p.get("seq")) != str(seq):
            failures.append(f"{code}: seq {p.get('seq')!r}")
        if (p.get("phase"), str(p.get("pass")), p.get("path")) != (phase, str(pid), path):
            failures.append(f"{code}: identity {p.get('phase')}/{p.get('pass')}/{p.get('path')} "
                            f"!= {phase}/{pid}/{path}")
        if p.get("planned_after") != "0":
            failures.append(f"{code}: planned_after != 0")
        if p.get("muted") != "1":
            failures.append(f"{code}: muted != 1")
        if p.get("errors") not in (None, "", "none"):
            failures.append(f"{code}: errors={p.get('errors')!r}")
        if path == "A":
            if p.get("planned") not in (None, "0"):
                failures.append(f"{code}: A planned delta {p.get('planned')!r}")
        else:
            if int(p.get("planned", "0")) <= 0:
                failures.append(f"{code}: B planned path not used")
        target_hz = _int_field(p, "target_hz", failures, code, minimum=30, maximum=120)
        if target_hz is not None:
            target_hz_values.add(target_hz)
            gate = _int_field(p, "frame_gate_ms", failures, code, minimum=1)
            if gate is not None and gate != int(math.floor(1000.0 / target_hz)):
                failures.append(f"{code}: frame_gate_ms {gate} != floor(1000/{target_hz})")
        supported = _int_field(p, "rs_supported", failures, code, minimum=0, maximum=1)
        if supported is not None:
            supported_values.add(supported)
        effective = _int_field(p, "rs_effective", failures, code, minimum=0, maximum=1)
        if effective is not None:
            rs_effective_values.add(effective)
        expected_duration = DRIFT_DURATION if phase == "drift" else FORMAL_DURATION
        duration = _int_field(p, "duration_ms", failures, code, minimum=1)
        if duration is not None and duration != expected_duration:
            failures.append(f"{code}: duration {duration} != {expected_duration}")
        rows = by_seq.get(seq, [])
        summary_frames = _int_field(p, "frames", failures, code, minimum=2)
        if summary_frames is not None and len(rows) != summary_frames:
            failures.append(f"{code}: rows {len(rows)} != summary {summary_frames}")
        total_frames += len(rows)
        if len(rows) < 2:
            failures.append(f"{code}: too few rows")
            continue
        start_tick = int(rows[0]["tick_ms"])
        prev_tick = None
        prev_anim = None
        skipped = 0
        render_values = []
        for index, row in enumerate(rows):
            rcode = f"{code}/frame {index}"
            if row.get("phase") != phase or row.get("path") != path:
                failures.append(f"{rcode}: phase/path mismatch")
            if row.get("n") != str(index):
                failures.append(f"{rcode}: n {row.get('n')!r} != {index}")
            tick = int(row["tick_ms"])
            anim = int(row["anim_ms"])
            gap = int(row["gap_ms"])
            render = int(row["render_ms"])
            if index == 0:
                if gap != 0:
                    failures.append(f"{rcode}: first gap {gap} != 0")
                if anim != 0:
                    failures.append(f"{rcode}: first anim {anim} != 0")
                if tick < 0:
                    failures.append(f"{rcode}: negative first tick")
            else:
                assert prev_tick is not None and prev_anim is not None
                if tick <= prev_tick:
                    failures.append(f"{rcode}: tick not strictly increasing")
                if gap != tick - prev_tick:
                    failures.append(f"{rcode}: gap {gap} != tick delta {tick - prev_tick}")
                if gap < 0:
                    failures.append(f"{rcode}: negative gap")
                gate = int(p.get("frame_gate_ms", "0") or 0)
                if gate and gap < gate:
                    failures.append(f"{rcode}: gap {gap} < frame gate {gate}")
                want_anim = _clamp(tick - start_tick, 0, duration or expected_duration)
                if anim != want_anim:
                    failures.append(f"{rcode}: anim {anim} != clamp(tick-start) {want_anim}")
                if anim < prev_anim:
                    failures.append(f"{rcode}: anim decreased")
                if anim - prev_anim > 40:
                    skipped += 1
            if path == "A" and row.get("planned") != "0":
                failures.append(f"{rcode}: A planned {row.get('planned')!r}")
            if path == "B" and row.get("planned") != "1":
                failures.append(f"{rcode}: B planned {row.get('planned')!r}")
            if not 0 <= render <= 3_600_000:
                failures.append(f"{rcode}: render_ms {render} out of range")
            render_values.append(render)
            if render == 0:
                zero_ms += 1
            prev_tick, prev_anim = tick, anim
        last_tick = int(rows[-1]["tick_ms"])
        last_anim = int(rows[-1]["anim_ms"])
        wall = _int_field(p, "wall_ms", failures, code, minimum=0)
        if wall is not None:
            if wall != last_tick - start_tick:
                failures.append(f"{code}: wall {wall} != last-first {last_tick - start_tick}")
            if wall < (duration or expected_duration):
                failures.append(f"{code}: wall {wall} < duration")
        first_anim = _int_field(p, "first_anim_ms", failures, code, minimum=0)
        if first_anim not in (None, 0):
            failures.append(f"{code}: first_anim_ms {first_anim} != 0")
        last_anim_field = _int_field(p, "last_anim_ms", failures, code, minimum=0)
        if last_anim_field is not None and last_anim_field != duration:
            failures.append(f"{code}: last_anim_ms {last_anim_field} != duration")
        if duration is not None and last_anim != duration:
            failures.append(f"{code}: last row anim {last_anim} != duration {duration}")
        skipped_field = _int_field(p, "skipped_gt40ms", failures, code, minimum=0)
        if skipped_field is not None and skipped_field != skipped:
            failures.append(f"{code}: skipped_gt40ms {skipped_field} != {skipped}")
        summary_sum = _float_field(p, "sum_render_ms", failures, code, minimum=0)
        if summary_sum is not None and abs(summary_sum - sum(render_values)) > 0.01:
            failures.append(f"{code}: sum_render_ms {summary_sum} != {sum(render_values)}")
        summary_zero = _int_field(p, "zero_ms", failures, code, minimum=0)
        if summary_zero is not None and summary_zero != sum(1 for v in render_values if v == 0):
            failures.append(f"{code}: zero_ms != actual")
        summary_max = _int_field(p, "max_render_ms", failures, code, minimum=0)
        if summary_max is not None and summary_max != max(render_values):
            failures.append(f"{code}: max_render_ms != actual")
        if supported == 1:
            for key in ("rs_tex_us", "rs_uploads", "rs_bytes", "rs_frames"):
                value = _int_field(p, key, failures, code, minimum=0)
                if value not in (None, 0):
                    rs_updated_any = True
        if phase == "formal":
            formal[pid] = dict(path=path, seq=seq, frames=len(rows),
                               sum_ms=sum(render_values),
                               median_ms=float(np.median(render_values)),
                               zero_ms=sum(1 for v in render_values if v == 0),
                               max_ms=max(render_values), rows=len(rows))
    if len(formal) != 8:
        failures.append(f"formal passes {len(formal)} != 8")
    if target_hz_values and len(target_hz_values) != 1:
        failures.append(f"target_hz inconsistent {sorted(target_hz_values)}")
    if len(supported_values) != 1:
        failures.append(f"rs_supported inconsistent {sorted(supported_values)}")
    if len(rs_effective_values) != 1:
        failures.append(f"rs_effective inconsistent {sorted(rs_effective_values)}")
    rs_supported = next(iter(supported_values), None)
    if rs_supported == 0:
        if any(v == 1 for v in rs_effective_values):
            failures.append("rs_effective=1 while rs_supported=0")
        rs_observation = "unsupported"
    elif rs_supported == 1:
        rs_observation = "observed" if rs_updated_any else "not_observed"
    else:
        rs_observation = "unknown"
    if len(row_seen) != total_frames:
        failures.append(f"frame rows {len(row_seen)} != total {total_frames}")

    pairs = []
    for a, b in PAIRS:
        fa, fb = formal.get(a), formal.get(b)
        if not fa or not fb:
            continue
        pairs.append(dict(a=a, b=b, a_frames=fa["frames"], b_frames=fb["frames"],
                          a_sum_ms=fa["sum_ms"], b_sum_ms=fb["sum_ms"],
                          ratio=(fb["sum_ms"] / fa["sum_ms"]) if fa["sum_ms"] else None,
                          a_median_ms=fa["median_ms"], b_median_ms=fb["median_ms"],
                          note="sum_render_ms ratio is not a fixed-workload benefit "
                               "when sample counts/times differ"))
        all_ratios.append(pairs[-1]["ratio"])
    drift = []
    for seq in (2, 11):
        rows = by_seq.get(seq, [])
        if rows:
            drift.append(float(np.median([int(r["render_ms"]) for r in rows])))
    drift_ratio = None
    if len(drift) == 2 and drift[0]:
        drift_ratio = abs(drift[1] - drift[0]) / drift[0]
    real_intervals = []
    for seq in range(12):
        rows = by_seq.get(seq, [])
        real_intervals.extend(int(r["gap_ms"]) for r in rows[1:])
    call_distribution = {}
    if total_frames:
        values = sorted(int(r["render_ms"]) for r in frames)
        call_distribution = dict(
            n=len(values), min=values[0], p50=float(np.median(values)),
            p95=float(values[min(len(values) - 1, int(round(0.95 * (len(values) - 1))))]),
            max=values[-1], zero=sum(1 for v in values if v == 0))
    _check_clean(lines, failures)
    end = _check_end(lines, failures, "benchmark")
    process = _check_process(run, failures, strict,
                             (identity or {}).get("native", {}).get("libkrkrz.so", {}).get("sha256"))
    console = _check_console(run, failures, "benchmark", end, strict,
                             request=request, schema=header.get("schema", ""))
    content_ok = not failures
    complete = bool(strict and content_ok and result_path.suffix.lower() == ".txt"
                    and checkpoint.get("final_stage") in ("exit", "finish_written")
                    and process.get("state") == "known"
                    and console.get("present") is True
                    and console.get("complete") is True)
    return dict(ok=not failures, content_ok=content_ok, strict=strict,
                complete=complete, device_pass=False, failures=failures,
                mode="benchmark",
                passes=len(passes), frames=total_frames, zero_ms=zero_ms,
                console_probe=console_probe,
                formal=formal, pairs=pairs, drift_medians=drift,
                drift_ratio=drift_ratio, rs_supported=rs_supported,
                rs_effective=sorted(v for v in rs_effective_values if v is not None),
                rs_observation=rs_observation,
                target_hz=next(iter(target_hz_values), None),
                call_cost_ms=call_distribution,
                real_frame_intervals_ms=dict(n=len(real_intervals),
                                             median=float(np.median(real_intervals)) if real_intervals else None,
                                             max=max(real_intervals) if real_intervals else None),
                note="Protocol/data validation only; no retain/reject decision, no host_candidate, "
                     "no S/R/C selection. Different frame counts or sampling times are not a "
                     "same-workload comparison.",
                console=console, process=process, checkpoint=checkpoint,
                platform=platform, schema=header.get("schema"), summary=end,
                last_checkpoint=checkpoint.get("last", {}))


# ---------------------------------------------------------------------------
# export ZIP
# ---------------------------------------------------------------------------
def _safe_zip_name(name: str) -> bool:
    if not name or name.startswith("/") or name.startswith("\\"):
        return False
    normalized = name.replace("\\", "/")
    parts = normalized.split("/")
    if any(part in ("", ".", "..") for part in parts[:-1]):
        return False
    if parts[-1] in ("", ".", ".."):
        return False
    return not re.match(r"^[A-Za-z]:", normalized)


def _zip_has_zip64(path: Path) -> bool:
    with path.open("rb") as handle:
        handle.seek(0, 2)
        size = handle.tell()
        handle.seek(max(0, size - 4096))
        tail = handle.read()
    return b"PK\x06\x06" in tail or b"PK\x06\x07" in tail


def _classify_export_run(request: dict | None, ident: dict) -> tuple[str, list[str]]:
    """Classify a stored run against the export's own build identity."""
    if not isinstance(request, dict):
        return "unknown", ["run_request_json_missing"]
    reasons: list[str] = []
    if not request.get("identity_build") or request.get("identity_build") != ident.get("build_id"):
        reasons.append("identity_build_mismatch")
    if not request.get("data_xp3_sha256") or request.get("data_xp3_sha256") != ident.get("data_xp3_sha256"):
        reasons.append("data_xp3_sha256_mismatch")
    if request.get("version_code") is not None and ident.get("version_code") is not None:
        if int(request["version_code"]) != int(ident["version_code"]):
            reasons.append("version_code_mismatch")
    if request.get("fixture_sha256") and ident.get("fixture_sha256"):
        if request["fixture_sha256"] != ident["fixture_sha256"]:
            reasons.append("fixture_sha256_mismatch")
    return ("current" if not reasons else "excluded"), reasons


def _run_console_state(archive: zipfile.ZipFile, names_set: set[str], prefix: str) -> tuple[str, str]:
    """Return (state, detail) for one run's console evidence."""
    source_name = prefix + "console-source.json"
    if source_name in names_set:
        try:
            source = json.loads(archive.read(source_name))
        except ValueError as exc:
            return "unreadable", str(exc)
        if not isinstance(source, dict):
            return "unreadable", "not an object"
        if source.get("found") is not True:
            return "missing", "console-source found=false"
        if source.get("complete") is not True:
            return "incomplete", "console-source complete=false"
        capture = source.get("capture") or {}
        kind = capture.get("kind") if isinstance(capture, dict) else ""
        if kind not in ("android_logcat", "logcore_file", "windows_console_file"):
            return "fixture", f"unsupported console kind {kind!r}"
        return "complete", kind
    for candidate in (prefix + "console.logcat.txt", prefix + "krkr.console.log"):
        if candidate in names_set:
            return "no-provenance", candidate
    if prefix + "native-console.txt" in names_set:
        return "fixture", "native-console.txt"
    return "missing", "no console artifact"


def validate_export(path: Path, identity: dict | None = None, *,
                    synthetic: bool = False, apk: Path | None = None) -> dict:
    failures: list[str] = []
    if not path.is_file():
        return dict(ok=False, failures=["export ZIP missing"], synthetic=synthetic,
                    device_pass=False)
    try:
        archive = zipfile.ZipFile(path)
    except (OSError, zipfile.BadZipFile) as exc:
        return dict(ok=False, failures=[f"ZIP unreadable {exc}"], synthetic=synthetic,
                    device_pass=False)
    with archive:
        infos = archive.infolist()
        names = [info.filename for info in infos]
        if len(names) != len(set(names)):
            failures.append("ZIP duplicate entry name")
        if len(names) > 10000:
            failures.append(f"ZIP too many entries {len(names)}")
        total = sum(max(0, info.file_size) for info in infos)
        if total > 4 * 1024 * 1024 * 1024:
            failures.append(f"ZIP uncompressed size {total} too large")
        for name in names:
            if not _safe_zip_name(name):
                failures.append(f"ZIP unsafe path {name!r}")
            if name.endswith("/"):
                continue
        if "manifest.json" not in names:
            failures.append("manifest.json missing")
        if "hashes.json" not in names:
            failures.append("hashes.json missing")
        if failures:
            return dict(ok=False, failures=failures, synthetic=synthetic,
                        device_pass=False)
        try:
            manifest = json.loads(archive.read("manifest.json"))
            hashes = json.loads(archive.read("hashes.json"))
        except (ValueError, KeyError) as exc:
            return dict(ok=False, failures=[f"manifest/hashes unreadable {exc}"],
                        synthetic=synthetic, device_pass=False)
        if not isinstance(manifest, dict) or not isinstance(hashes, dict):
            return dict(ok=False, failures=["manifest/hashes not objects"],
                        synthetic=synthetic, device_pass=False)
        if not str(manifest.get("schema", "")).startswith(("R005-android-export", "R006-android-export",
                                                           "R007-android-export", "R008-android-export")):
            if not synthetic:
                failures.append("manifest schema not accepted")
        names_set = set(names)
        for name, receipt in hashes.items():
            if name not in names_set:
                failures.append(f"hashes lists missing file {name!r}")
                continue
            data = archive.read(name)
            if not isinstance(receipt, dict):
                failures.append(f"hash receipt not object {name!r}")
                continue
            if receipt.get("bytes") != len(data):
                failures.append(f"hash bytes mismatch {name!r}")
            if receipt.get("sha256") != _sha256_bytes(data):
                failures.append(f"hash sha256 mismatch {name!r}")
        for name in names:
            if name == "hashes.json" or name.endswith("/"):
                continue
            if name not in hashes and name != "manifest.json":
                failures.append(f"unhashed file {name!r}")
        device = manifest.get("device")
        if not synthetic:
            if not isinstance(device, dict):
                failures.append("manifest device missing")
            else:
                for key in ("model", "android", "sdk", "abis"):
                    if not device.get(key):
                        failures.append(f"manifest device.{key} missing")
        ident = manifest.get("identity")
        if not isinstance(ident, dict):
            failures.append("manifest identity missing")
            ident = {}
        for key in ("build_id", "app_id", "version_name", "version_code",
                    "data_xp3_sha256", "data_xp3_bytes", "data_xp3_file_count",
                    "fixture_sha256", "native"):
            if not ident.get(key):
                failures.append(f"manifest identity.{key} missing")
        if identity:
            for key in ("build_id", "app_id", "version_name", "version_code",
                        "data_xp3_sha256", "data_xp3_bytes", "data_xp3_file_count"):
                if str(ident.get(key)) != str(identity.get(key)):
                    failures.append(f"manifest identity {key} differs")
            if str(manifest.get("data_xp3_sha256")) != str(identity.get("data_xp3_sha256")):
                failures.append("manifest data_xp3_sha256 differs")
            if str(manifest.get("data_xp3_bytes")) != str(identity.get("data_xp3_bytes")):
                failures.append("manifest data_xp3_bytes differs")
            expected_engine = (identity.get("native") or {}).get("libkrkrz.so", {}).get("sha256")
            actual_engine = (ident.get("native") or {}).get("libkrkrz.so", {}).get("sha256")
            if expected_engine and actual_engine != expected_engine:
                failures.append("manifest engine hash differs")
        apk_sha = manifest.get("apk_sha256")
        if not _valid_sha(apk_sha):
            failures.append("manifest apk_sha256 missing/malformed")
        if apk is not None and apk.is_file():
            if _sha256_path(apk) != apk_sha:
                failures.append("manifest apk_sha256 differs from actual APK")
        manifest_schema = str(manifest.get("schema", ""))
        is_r008 = manifest_schema.startswith("R008-android-export")
        runs = manifest.get("runs")
        if not isinstance(runs, list):
            failures.append(f"manifest runs {runs!r} not a list")
            runs = []
        if len(runs) > 2:
            failures.append(f"manifest runs {runs!r} has more than 2 entries")
        if len(set(runs)) != len(runs):
            failures.append("manifest duplicate run")
        declared_excluded = manifest.get("excluded_runs") if is_r008 else []
        if is_r008 and not isinstance(declared_excluded, list):
            failures.append("manifest excluded_runs not a list")
            declared_excluded = []
        excluded_names = [row.get("run") for row in declared_excluded if isinstance(row, dict)]
        if any(not isinstance(name, str) or not name for name in excluded_names):
            failures.append("manifest excluded_runs has an invalid run name")
            excluded_names = [name for name in excluded_names if isinstance(name, str) and name]
        if len(set(excluded_names)) != len(excluded_names):
            failures.append("manifest duplicate excluded run")
        if set(runs) & set(excluded_names):
            failures.append("manifest run is both current and excluded")
        declared = list(runs) + list(excluded_names)
        for run_name in declared:
            if not isinstance(run_name, str) or not _safe_zip_name("runs/" + run_name + "/x"):
                failures.append(f"manifest unsafe run {run_name!r}")
            elif not any(name.startswith(f"runs/{run_name}/") for name in names):
                failures.append(f"run {run_name}: directory missing")
        run_dirs = sorted({name.split("/")[1] for name in names
                           if name.startswith("runs/") and name.count("/") >= 2})
        if is_r008:
            for run_name in run_dirs:
                if run_name not in declared:
                    failures.append(f"run {run_name}: not classified in manifest")
        bindings = manifest.get("run_bindings") if is_r008 else None
        if is_r008 and not isinstance(bindings, dict):
            failures.append("manifest run_bindings missing")
            bindings = {}

        computed_current: list[str] = []
        computed_excluded: list[dict] = []
        for run_name in run_dirs:
            prefix = f"runs/{run_name}/"
            request_name = prefix + "run-request.json"
            request = None
            if request_name in names_set:
                try:
                    request = json.loads(archive.read(request_name))
                except ValueError as exc:
                    failures.append(f"run {run_name}: request unreadable {exc}")
                    request = None
            classification, reasons = _classify_export_run(request, ident)
            run_identity_name = prefix + "run-identity.json"
            if run_identity_name in names_set:
                try:
                    run_identity = json.loads(archive.read(run_identity_name))
                except ValueError as exc:
                    failures.append(f"run {run_name}: run-identity unreadable {exc}")
                    run_identity = None
                if isinstance(run_identity, dict) and isinstance(request, dict):
                    if (run_identity.get("build_id") != request.get("identity_build")
                            or run_identity.get("data_xp3_sha256") != request.get("data_xp3_sha256")):
                        classification = "excluded"
                        reasons = list(reasons) + ["run_identity_request_conflict"]
            if classification == "current":
                computed_current.append(run_name)
            else:
                computed_excluded.append({"run": run_name, "classification": classification,
                                          "reasons": reasons})
            if is_r008:
                declared_kind = ("current" if run_name in runs
                                 else "excluded" if run_name in excluded_names else "unclassified")
                if declared_kind == "unclassified":
                    failures.append(f"run {run_name}: not classified in manifest")
                elif declared_kind != classification:
                    failures.append(f"run {run_name}: manifest classification {declared_kind} "
                                    f"!= actual {classification}")
                if run_name in bindings:
                    bind = bindings.get(run_name)
                    if not isinstance(bind, dict):
                        failures.append(f"run {run_name}: binding not an object")
                    elif bind.get("classification") != classification:
                        failures.append(f"run {run_name}: binding classification mismatch")
                else:
                    failures.append(f"run {run_name}: binding missing")
            if classification != "current":
                continue
            if request is None:
                failures.append(f"run {run_name}: run-request.json missing")
                continue
            if request.get("run") != run_name:
                failures.append(f"run {run_name}: request run id mismatch")
            if request.get("app_id") and request["app_id"] != manifest.get("app_id"):
                failures.append(f"run {run_name}: request app id mismatch")
            if not synthetic and device and isinstance(request.get("device"), dict):
                if request["device"].get("model") != device.get("model"):
                    failures.append(f"run {run_name}: request device mismatch")
            result_name = None
            for candidate in (prefix + "result.trace.txt", prefix + "result.trace.bmp"):
                if candidate in names_set:
                    result_name = candidate
                    break
            if result_name is None:
                failures.append(f"run {run_name}: result.trace.txt/.bmp missing")
            if is_r008 and not synthetic:
                state, detail = _run_console_state(archive, names_set, prefix)
                if state == "missing":
                    failures.append(f"run {run_name}: console missing ({detail})")
                elif state == "incomplete":
                    failures.append(f"run {run_name}: console incomplete ({detail})")
                elif state == "fixture":
                    failures.append(f"run {run_name}: fixture console is not engine console ({detail})")
                elif state == "no-provenance":
                    failures.append(f"run {run_name}: console provenance missing ({detail})")
                elif state == "unreadable":
                    failures.append(f"run {run_name}: console provenance unreadable ({detail})")

        if is_r008:
            if set(computed_current) != set(runs):
                failures.append("manifest runs differ from actual current runs")
            if {row["run"] for row in computed_excluded} != set(excluded_names):
                failures.append("manifest excluded_runs differ from actual excluded runs")
            latest = manifest.get("latest_run")
            if latest and latest not in computed_current:
                failures.append(f"manifest latest_run {latest!r} is not a current run")
            if not computed_current:
                failures.append("no current run for this build")
            if manifest.get("status") == "current_runs_present" and not computed_current:
                failures.append("manifest status claims current runs but none match")
        else:
            # R005-R007 legacy manifests have no excluded_runs classifier.  Runs
            # whose own request does not match the top-level identity are reported
            # as excluded evidence instead of being validated with the new build.
            for run_name in runs:
                if f"runs/{run_name}/run-request.json" not in names_set:
                    failures.append(f"run {run_name}: run-request.json missing")
            if "console/krkr.console.log" not in names_set and "console/native-console.txt" not in names_set:
                if not synthetic:
                    failures.append("console/krkr.console.log missing")
        if failures:
            return dict(ok=False, failures=failures, synthetic=synthetic,
                        device_pass=False, runs=computed_current,
                        excluded_runs=computed_excluded,
                        format_ok=True, no_current_run=not bool(computed_current))
    return dict(ok=True, failures=[], synthetic=synthetic, device_pass=False,
                runs=computed_current, excluded_runs=computed_excluded,
                format_ok=True, no_current_run=not bool(computed_current),
                files=len(names), bytes=path.stat().st_size,
                note="Synthetic ZIP validation does not claim an Android device result."
                     if synthetic else "Export consistency only; device PASS remains a user/GPT decision.")


# ---------------------------------------------------------------------------
# self-test (no engine)
# ---------------------------------------------------------------------------
def _write_run_files(root: Path, lines: list[str], *, traces: dict[str, Path] | None = None,
                     console_lines: list[str] | None = None,
                     exit_code: int = 0) -> Path:
    root.mkdir(parents=True, exist_ok=True)
    write_trace_bmp(root / "result.trace.bmp", "|".join(lines) + "|END")
    if traces:
        for case, source in traces.items():
            shutil.copy2(source, root / f"traces-{case}.bmp")
    (root / "process.json").write_text(json.dumps(
        dict(exit_code=exit_code, timed_out=False, elapsed_ms=1, engine="synthetic")),
        encoding="utf-8")
    (root / "krkr.console.log").write_text("\n".join(console_lines or []), encoding="utf-8")
    header = {}
    for line in lines:
        if line.startswith("SD_RESULT "):
            try:
                header = parse_fields(line)
            except ValueError:
                header = {}
            break
    input_fields = {}
    for line in lines:
        if line.startswith("SD_INPUT "):
            try:
                input_fields = parse_fields(line)
            except ValueError:
                input_fields = {}
            break
    (root / "run-request.json").write_text(json.dumps(
        dict(mode=header.get("mode", "benchmark"), run=header.get("run", root.name),
             app_id=header.get("app", "org.tsukiotome.shutterdiag"),
             version_code=int(header.get("version_code", "6001")),
             identity_build=header.get("build", ""),
             data_xp3_sha256=input_fields.get("data_xp3_sha256", ""),
             fixture_sha256=input_fields.get("fixture_sha256", ""))),
        encoding="utf-8")
    return root


def _normalize_r005(lines: list[str], mode: str) -> list[str]:
    """Add the R006-required declarations to the rejected R005 raw protocol.

    The raw samples are unchanged; only fields that R005 never wrote are added so
    that the positive control tests the R006 contract rather than a missing-field
    shortcut. The target negative mutations are applied after this step.
    """
    data_sha = "c" * 64
    runtime_sha = next((parse_fields(l).get("production_sha256") for l in lines
                        if l.startswith("SD_INPUT ")), "d" * 64)
    out = []
    for line in lines:
        if line.startswith("SD_INPUT "):
            if "data_xp3_sha256=" not in line:
                line += f" data_xp3_sha256={data_sha}"
            if "runtime_production_sha256=" not in line:
                line += f" runtime_production_sha256={runtime_sha}"
        if mode == "benchmark" and line.startswith("SD_BM_PASS "):
            # R005 wrote rs_supported twice; keep the first declaration.
            first = line.find("rs_supported=")
            second = line.find("rs_supported=", first + 1) if first >= 0 else -1
            if second >= 0:
                end = line.find(" ", second)
                if end < 0:
                    line = line[:second].rstrip()
                else:
                    line = line[:second] + line[end + 1:]
        if line.startswith("SD_CLEAN "):
            if "singles=" not in line:
                line = line.replace(" temps=", " singles=0 temps=") if " temps=" in line else line + " singles=0"
        out.append(line)
    if mode == "benchmark":
        if not any(l.startswith("SD_BM_BEGIN ") for l in out):
            out.insert(1, "SD_BM_BEGIN plan=12 duration_ms=3000 drift_ms=1000 table=T1 "
                          "target_hz=60 frame_gate_ms=16 muted=1")
    else:
        if not any(l.startswith("SD_CANCEL ") for l in out):
            reenter = next((i for i, l in enumerate(out)
                            if l.startswith("SD_FRAME ") and "c5-cancel-t1-reenter" in l), -1)
            cancel = "SD_CANCEL ok=1 errors=none owners=0 temps=0 planned=0"
            if reenter >= 0:
                out.insert(reenter, cancel)
            else:
                out.append(cancel)
    return out


def _benchmark_base(round_source: Path) -> tuple[list[str], list[str]]:
    source = Path("D:/Dev/TsukiAndroid/shutter-android-diagnostic/R005-android-20261126-1/host-protocol")
    lines = _normalize_r005(decode_result(source / "benchmark-result.trace.bmp"), "benchmark")
    console = [line for line in lines if line.startswith(("SD_END ", "SD_CLEAN "))]
    return lines, console


def _write_correctness_images(root: Path, lines: list[str]) -> None:
    frames = root / "frames"
    frames.mkdir(parents=True, exist_ok=True)
    solid_a = (12, 34, 56, 255)
    solid_old = (200, 100, 50, 255)
    rebind = {f["sample_id"]: f for f in EXPECTED_SEQUENCE if f["case_id"] == "c4-rebind-t1"}
    rebind_index = int(CASE_MAP["c4-rebind-t1"].get("rebind_index", 2))
    for line in lines:
        if not line.startswith("SD_FRAME "):
            continue
        try:
            frame = parse_fields(line)
        except ValueError:
            continue
        sample = frame.get("sample", "")
        if not sample:
            continue
        for side in ("a", "b"):
            Image.new("RGBA", CANVAS, solid_a).save(frames / f"{sample}_{side}.png")
        if sample in rebind:
            Image.new("RGBA", CANVAS, solid_a).save(frames / f"{sample}_c1.png")
            index = int(frame.get("idx", "-1"))
            color = solid_a if index >= rebind_index else solid_old
            Image.new("RGBA", CANVAS, color).save(frames / f"{sample}_c2.png")


def _hardlink_tree(source: Path, target: Path) -> None:
    if target.exists():
        shutil.rmtree(target)
    shutil.copytree(source, target, copy_function=__import__("os").link)


def _probe(results: list[dict], name: str, result: dict, needle: str) -> None:
    accepted = bool(result.get("ok"))
    failures = result.get("failures") or []
    hit = any(needle in failure for failure in failures)
    results.append(dict(probe=name, accepted=accepted,
                        expected="reject" if needle else "accept",
                        expected_failure_contains=needle,
                        failure_reason_present=hit, failures=failures[:8],
                        pass_=(not accepted and hit) if needle else accepted))


def _expect_raise(fn, code: str) -> dict:
    try:
        fn()
        return {"ok": True, "failures": []}
    except ValueError as exc:
        return {"ok": False, "failures": [f"{code}: {exc}"]}


def _write_smoke_run(root: Path, *, different: bool) -> None:
    root.mkdir(parents=True, exist_ok=True)
    frames = root / "frames"
    frames.mkdir(exist_ok=True)
    samples = ["c1-advance-t1-ec01-00", "c1-advance-t1-ec01-01"]
    colors = [(10, 20, 30, 255), (200, 100, 50, 255)] if different else [(10, 20, 30, 255)] * 2
    for sample, color in zip(samples, colors):
        for side in ("a", "b"):
            Image.new("RGBA", CANVAS, color).save(frames / f"{sample}_{side}.png")
    os_text = "Linux 6.1.138-android14-11-g0c3d559bcd85-ab14529422"
    lines = [
        "SD_RESULT schema=R007-android-1 mode=correctness run=r1 app=org.tsukiotome.shutterdiag "
        "version=R007-0.1 version_code=5003 build=b canvas=1280x720 abi=arm64-v8a",
        "SD_INPUT fixture_sha256=" + "a" * 64 + " production_sha256=" + PRODUCTION_SHA +
        " runtime_production_sha256=" + PRODUCTION_SHA + " engine_sha256=" + "b" * 64 +
        " data_xp3_sha256=" + "c" * 64 + " table_T1=" + "d" * 64 + " table_T2=" + "e" * 64 +
        " image_a=" + "f" * 64 + " image_b=" + "0" * 64,
        f"SD_PLATFORM platform=android openGLES=320 os_enc={_encode_enc(os_text)} "
        f"os_len={len(os_text)} processors=8 exe_bits=64",
        "SD_IO schema=R007-io-probe-1 text_save=1 load_supported=1 text_load=1 roundtrip=1 "
        "enabled=1 probe_file=io-roundtrip.txt error=none",
    ]
    for index, sample in enumerate(samples):
        lines.append(f"SD_FRAME sample={sample} idx={index} t={index} reenter=0 revision=0 "
                     "fmtA=png fmtB=png renderA_ms=1 snapA_ms=0 renderB_ms=1 snapB_ms=0 "
                     "plannedA=0 plannedB=1 nodesA=1 nodesB=1 canvasA=1280x720 canvasB=1280x720 "
                     "clocksA=1 clocksB=1 eventsA=0 eventsB=0 soundsA=0 soundsB=0 "
                     "traceA=1 traceB=1 traceA_len=10 traceB_len=10 trace_diff=0 memory=-1")
    total = len(lines) + 1
    lines.append(f"SD_EOF schema=R007-result-1 lines={total}")
    (root / "result.trace.txt").write_bytes(b"\xff\xfe" + "\r\n".join(lines).encode("utf-16-le") + "\r\n".encode("utf-16-le"))
    probe = b"\xff\xfe" + "\r\n".join(IO_PROBE_LINES).encode("utf-16-le") + "\r\n".encode("utf-16-le")
    (root / "io-roundtrip.txt").write_bytes(probe)
    trace_lines = ["T|2"]
    for sample in samples:
        text = "N|n=0;src=test:1;rev=0;w=1;h=1;rect=0,0,1,1;mat=1,0,0,0,1,0,0,0,1,0,0,0;o=255;b=0#C#E#S"
        trace_lines.append(f"T|{sample}|{len(text)}|{text}|{len(text)}|{text}")
    trace_lines.append("END")
    (root / "traces-c1-advance-t1-ec01.txt").write_bytes(
        b"\xff\xfe" + "\r\n".join(trace_lines).encode("utf-16-le") + "\r\n".encode("utf-16-le"))
    progress = ["SD_CKPT_HEADER schema=R007-progress-1 run=r1 mode=correctness",
                "SD_CKPT seq=1 stage=exit mode=correctness run=r1 ticks=1 done=2 total=2",
                "SD_CKPT_EOF lines=3"]
    (root / "progress.txt").write_bytes(
        b"\xff\xfe" + "\r\n".join(progress).encode("utf-16-le") + "\r\n".encode("utf-16-le"))


def _r007_selftest_probes(results: list[dict], base: Path) -> None:
    os_text = "Linux 6.1.138-android14-11-g0c3d559bcd85-ab14529422"
    encoded = _encode_enc(os_text)
    good = (f"SD_PLATFORM platform=android openGLES=320 os_enc={encoded} "
            f"os_len={len(os_text)} processors=8 exe_bits=64")
    parsed = _parse_platform_line(good, "R007-android-1")
    results.append(dict(probe="platform/r007_encoded_positive",
                        accepted=parsed.get("os_text") == os_text, expected="accept",
                        expected_failure_contains="", failure_reason_present=True,
                        failures=[] if parsed.get("os_text") == os_text else ["os mismatch"],
                        pass_=parsed.get("os_text") == os_text))
    raw = ("SD_PLATFORM platform=android openGLES=320 os=Linux 6.1.138-android14-11 "
           "processors=8 exe_bits=64")
    res = _expect_raise(lambda: _parse_platform_line(raw, "R007-android-1"), "raw os")
    _probe(results, "platform/r007_raw_os_rejected", res, "raw os")
    bad = good.replace("os_enc=" + encoded, "os_enc=zzz")
    res = _expect_raise(lambda: _parse_platform_line(bad, "R007-android-1"), "index")
    _probe(results, "platform/r007_bad_index_rejected", res, "index")
    short = good.replace("os_len=" + str(len(os_text)), "os_len=3")
    res = _expect_raise(lambda: _parse_platform_line(short, "R007-android-1"), "os_len")
    _probe(results, "platform/r007_len_mismatch_rejected", res, "os_len")
    legacy = _parse_platform_line(raw, "R006-android-1")
    results.append(dict(probe="platform/r006_legacy_accepted",
                        accepted=legacy.get("os_text") == "Linux 6.1.138-android14-11",
                        expected="accept", expected_failure_contains="",
                        failure_reason_present=True,
                        failures=[] if legacy.get("os_text") == "Linux 6.1.138-android14-11" else ["legacy mismatch"],
                        pass_=legacy.get("os_text") == "Linux 6.1.138-android14-11"))
    illegal = "SD_PLATFORM platform=android openGLES=320 os=Linux $(rm) processors=8"
    res = _expect_raise(lambda: _parse_platform_line(illegal, "R006-android-1"), "legacy OS")
    _probe(results, "platform/r006_illegal_rejected", res, "legacy OS")

    io_dir = base / "io-positive"
    io_dir.mkdir(parents=True, exist_ok=True)
    (io_dir / "io-roundtrip.txt").write_bytes(
        b"\xff\xfe" + "\r\n".join(IO_PROBE_LINES).encode("utf-16-le") + "\r\n".encode("utf-16-le"))
    io_lines = ["SD_IO schema=R007-io-probe-1 text_save=1 load_supported=1 text_load=1 "
                "roundtrip=1 enabled=1 probe_file=io-roundtrip.txt error=none"]
    ok_fail: list[str] = []
    _check_io_probe(io_dir, io_lines, ok_fail)
    _probe(results, "io/r007_probe_positive", {"ok": not ok_fail, "failures": ok_fail}, "")
    mutated = list(IO_PROBE_LINES)
    mutated[2] = "中文与日本語の長い行X"
    (io_dir / "io-roundtrip.txt").write_bytes(
        b"\xff\xfe" + "\r\n".join(mutated).encode("utf-16-le") + "\r\n".encode("utf-16-le"))
    fail: list[str] = []
    _check_io_probe(io_dir, io_lines, fail)
    _probe(results, "io/r007_probe_mutated_rejected",
           {"ok": not fail, "failures": fail}, "content mismatch")

    cp_dir = base / "checkpoint-stale"
    cp_dir.mkdir(parents=True, exist_ok=True)
    stale = ["SD_CKPT_HEADER schema=R007-progress-1 run=r1 mode=correctness",
             "SD_CKPT seq=1 stage=stage mode=correctness run=r1 ticks=1 done=0 total=2",
             "SD_CKPT_EOF lines=3"]
    (cp_dir / "progress.txt").write_bytes(
        b"\xff\xfe" + "\r\n".join(stale).encode("utf-16-le") + "\r\n".encode("utf-16-le"))
    fail = []
    _check_checkpoint(cp_dir, fail, True)
    _probe(results, "checkpoint/stale_stage_rejected", {"ok": not fail, "failures": fail}, "final stage")
    fail = []
    _check_checkpoint(cp_dir, fail, False)
    _probe(results, "checkpoint/stale_stage_incomplete_accepted",
           {"ok": not fail, "failures": fail}, "")

    smoke_pos = base / "smoke-positive"
    _write_smoke_run(smoke_pos, different=True)
    _probe(results, "smoke/positive",
           validate_smoke(smoke_pos, strict_terminal=False, expected_frames=2), "")
    smoke_neg = base / "smoke-constant"
    _write_smoke_run(smoke_neg, different=False)
    _probe(results, "smoke/constant_images_rejected",
           validate_smoke(smoke_neg, strict_terminal=False, expected_frames=2), "constant")


def _write_console_probe_run(root: Path, *, non_sd: bool = True,
                             truncated: bool = False,
                             kind: str = "android_logcat",
                             supported: bool = False,
                             hash_ok: bool = True) -> Path:
    root.mkdir(parents=True, exist_ok=True)
    lines = [
        "11-26 13:57:40.000  1234  1234 I SDL/APP : TVP Log system initialized with level: 2",
        "11-26 13:57:40.200  1234  1234 I SDL/APP : SD_CLEAN ok=1 errors=none planned=0 owners=0 temps=0 singles=0 muted=1",
        "11-26 13:57:40.300  1234  1234 I SDL/APP : SD_END ok=1 mode=correctness failed=0 error=none",
    ]
    if not non_sd:
        lines = lines[1:]
    lines[0:0] = [
        f"11-26 13:57:39.000  1234  1234 I SDL/APP : SD_BOOT mode=correctness run={root.name}",
        f"11-26 13:57:39.100  1234  1234 I SDL/APP : SD_RUN_BEGIN mode=correctness run={root.name}",
    ]
    text = "\n".join(lines) + "\n"
    console = root / "console.logcat.txt"
    console.write_bytes(text.encode("utf-8"))
    raw = console.read_bytes()
    provenance = {
        "schema": CONSOLE_SOURCE_SCHEMA,
        "run": root.name,
        "mode": "correctness",
        "platform": "android",
        "engine_file_logging": {"supported": supported, "reason": "stub evidence"},
        "file_search": [{"path": str(console), "exists": True}],
        "found": True,
        "complete": True,
        "capture": {
            "kind": kind,
            "path": str(console),
            "bytes": len(raw),
            "sha256": _sha256_bytes(raw) if hash_ok else "0" * 64,
            "lines": len(lines),
            "pid": 1234,
            "has_engine_tag": True,
            "has_non_sd_engine_line": non_sd,
            "has_sd_end": True,
            "has_sd_clean": True,
            "truncated": truncated,
            "complete": True,
        },
    }
    (root / "console-source.json").write_text(json.dumps(provenance), encoding="utf-8")
    (root / "run-request.json").write_text(json.dumps(
        {"schema": "R008-run-request-1", "run": root.name, "mode": "correctness",
         "pid": 1234, "requested_at_ms": 1795672657000}), encoding="utf-8")
    return root


def _write_r008_export(path: Path, identity: dict, *,
                       current_run: bool = True,
                       current_console: bool = True,
                       current_listed_current: bool = True,
                       excluded_run: bool = True,
                       excluded_listed_current: bool = False) -> None:
    files: dict[str, bytes] = {}
    current_name = "20261126-140000"
    excluded_name = "20261126-083831"
    runs: list[str] = []
    excluded: list[dict] = []
    bindings: dict[str, dict] = {}
    if current_run:
        request = dict(schema="R008-run-request-1", mode="correctness", run=current_name,
                       app_id=identity["app_id"], version_code=identity["version_code"],
                       identity_build=identity["build_id"],
                       data_xp3_sha256=identity["data_xp3_sha256"],
                       fixture_sha256=identity["source"]["fixture_sha256"],
                       pid=1234, requested_at_ms=1795672657000,
                       device=dict(model="synthetic"))
        files[f"runs/{current_name}/run-request.json"] = json.dumps(request).encode()
        files[f"runs/{current_name}/run-identity.json"] = json.dumps(dict(
            schema="R008-run-identity-1", run=current_name,
            build_id=identity["build_id"], data_xp3_sha256=identity["data_xp3_sha256"],
            version_code=identity["version_code"])).encode()
        files[f"runs/{current_name}/result.trace.txt"] = (
            b"\xff\xfe" + "SD_RESULT schema=R008-android-1 mode=correctness\r\n"
            "SD_EOF schema=R008-result-1 lines=2\r\n".encode("utf-16-le"))
        if current_console:
            _write_console_probe_run(path.parent / "console-current")
            src = path.parent / "console-current"
            for name in ("console.logcat.txt", "console-source.json"):
                files[f"runs/{current_name}/{name}"] = (src / name).read_bytes()
            os_remove = [src / "console.logcat.txt", src / "console-source.json",
                         src / "console-source.json", src / "run-request.json"]
            for item in os_remove:
                item.unlink(missing_ok=True)
        if current_listed_current:
            runs.append(current_name)
            bindings[current_name] = {"run": current_name, "classification": "current"}
        else:
            excluded.append({"run": current_name, "reasons": ["forced_test"]})
            bindings[current_name] = {"run": current_name, "classification": "excluded"}
    if excluded_run:
        request = dict(schema="R006-run-request-1", mode="benchmark", run=excluded_name,
                       app_id=identity["app_id"], version_code=5002,
                       identity_build="R006-old-build",
                       data_xp3_sha256="e" * 64,
                       fixture_sha256="f" * 64, requested_at_ms=1795653511000,
                       device=dict(model="synthetic"))
        files[f"runs/{excluded_name}/run-request.json"] = json.dumps(request).encode()
        files[f"runs/{excluded_name}/result.trace.txt"] = (
            b"\xff\xfe" + "SD_RESULT schema=R006-android-1 mode=benchmark\r\n"
            "SD_EOF schema=R006-result-1 lines=2\r\n".encode("utf-16-le"))
        if excluded_listed_current:
            runs.append(excluded_name)
            bindings[excluded_name] = {"run": excluded_name, "classification": "current"}
        else:
            excluded.append({"run": excluded_name,
                             "reasons": ["identity_build_mismatch", "data_xp3_sha256_mismatch"]})
            bindings[excluded_name] = {"run": excluded_name, "classification": "excluded"}
    manifest = dict(schema="R008-android-export-1", app_id=identity["app_id"],
                    version_name=identity["version_name"], version_code=identity["version_code"],
                    identity_build=identity["build_id"],
                    data_xp3_sha256=identity["data_xp3_sha256"],
                    data_xp3_bytes=identity["data_xp3_bytes"],
                    data_xp3_file_count=identity["data_xp3_file_count"],
                    fixture_sha256=identity["source"]["fixture_sha256"],
                    native=identity["native"], apk_sha256="b" * 64,
                    device=dict(model="synthetic", android="16", sdk=36, abis=["arm64-v8a"]),
                    runs=runs, excluded_runs=excluded, run_bindings=bindings,
                    all_runs=[name for name in (current_name if current_run else "",
                                                excluded_name if excluded_run else "") if name],
                    current_run_count=len(runs),
                    latest_run=runs[0] if runs else "",
                    status="current_runs_present" if runs else "no_current_run",
                    identity=identity, exported_at="2026-11-26T14:00:32+08:00")
    files["manifest.json"] = json.dumps(manifest, indent=2).encode()
    hashes = {name: dict(bytes=len(data), sha256=_sha256_bytes(data))
              for name, data in files.items()}
    files["hashes.json"] = json.dumps(hashes, indent=2).encode()
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as archive:
        for name, data in files.items():
            archive.writestr(name, data)


def _r008_selftest_probes(results: list[dict], base: Path, identity: dict) -> None:
    # --allow-incomplete must never be complete/device_pass, while content_ok
    # still records that frames/pixels/traces passed without console/process.
    root = base / "allow-incomplete"
    root.mkdir(parents=True, exist_ok=True)
    frames = root / "frames"
    frames.mkdir(exist_ok=True)
    from verify_shutter_ab import write_trace_bmp  # local import to keep module import order
    c_lines = _normalize_r005(decode_result(
        Path("D:/Dev/TsukiAndroid/shutter-android-diagnostic/R005-android-20261126-1/host-protocol/"
             "correctness-result.trace.bmp")), "correctness")
    io_line = ("SD_IO schema=R007-io-probe-1 text_save=1 load_supported=1 text_load=1 "
               "roundtrip=1 enabled=1 probe_file=io-roundtrip.txt error=none")
    c_lines.insert(len(c_lines) - 1, io_line)
    (root / "result.trace.bmp").write_bytes(b"")
    write_trace_bmp(root / "result.trace.bmp", "|".join(c_lines) + "|END")
    (root / "io-roundtrip.txt").write_bytes(
        b"\xff\xfe" + "\r\n".join(IO_PROBE_LINES).encode("utf-16-le") + "\r\n".encode("utf-16-le"))
    _write_correctness_images(root, c_lines)
    for case in CASES:
        shutil.copy2(Path("D:/Dev/TsukiAndroid/shutter-android-diagnostic/R005-android-20261126-1/"
                          f"host-protocol/traces-{case}.bmp"), root / f"traces-{case}.bmp")
    incomplete = validate_correctness(root, None, strict=False)
    results.append(dict(
        probe="allow_incomplete/content_ok_complete_false",
        accepted=bool(incomplete.get("ok")),
        expected="content_ok true, complete/device_pass false",
        expected_failure_contains="", failure_reason_present=True,
        failures=incomplete.get("failures", [])[:8],
        pass_=(bool(incomplete.get("ok")) and bool(incomplete.get("content_ok"))
               and incomplete.get("complete") is False
               and incomplete.get("device_pass") is False)))

    # Console provenance: a real logcat capture with an engine line passes; only
    # SD_* fixture lines, truncation, a fake file-logging claim, and a TJS readback
    # are rejected.
    positive = _write_console_probe_run(base / "console-positive")
    failures: list[str] = []
    request = {"pid": 1234}
    _check_console(positive, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/logcat_engine_line_positive",
           {"ok": not failures, "failures": failures}, "")
    only_sd = _write_console_probe_run(base / "console-only-sd", non_sd=False)
    failures = []
    _check_console(only_sd, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/only_sd_events_rejected",
           {"ok": not failures, "failures": failures}, "only SD_*")
    truncated = _write_console_probe_run(base / "console-truncated", truncated=True)
    failures = []
    _check_console(truncated, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/truncated_rejected",
           {"ok": not failures, "failures": failures}, "truncated")
    lying = _write_console_probe_run(base / "console-file-logging-claim", supported=True)
    failures = []
    _check_console(lying, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/android_file_logging_claim_rejected",
           {"ok": not failures, "failures": failures}, "claims file-logging")
    fixture = _write_console_probe_run(base / "console-fixture-kind", kind="tjs_native_console")
    failures = []
    _check_console(fixture, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/fixture_readback_rejected",
           {"ok": not failures, "failures": failures}, "unsupported provenance")
    bad_hash = _write_console_probe_run(base / "console-bad-hash", hash_ok=False)
    failures = []
    _check_console(bad_hash, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/hash_mismatch_rejected",
           {"ok": not failures, "failures": failures}, "sha256")
    native_only = base / "console-native-only"
    native_only.mkdir(parents=True, exist_ok=True)
    (native_only / "native-console.txt").write_text(
        "SD_BOOT mode=correctness\nSD_END ok=1 mode=correctness failed=0 error=none\n",
        encoding="utf-8")
    failures = []
    _check_console(native_only, failures, "correctness",
                   {"ok": "1", "failed": "0", "error": "none"}, True,
                   request=request, schema="R008-android-1")
    _probe(results, "console/native_console_only_rejected",
           {"ok": not failures, "failures": failures}, "not a complete engine console")

    # Export provenance: current build vs excluded old build.
    positive_zip = base / "r008-export-positive.zip"
    _write_r008_export(positive_zip, identity)
    _probe(results, "export/r008_current_plus_excluded",
           validate_export(positive_zip, identity, synthetic=False), "")
    miscount = base / "r008-export-old-as-current.zip"
    _write_r008_export(miscount, identity, excluded_listed_current=True)
    _probe(results, "export/r008_old_run_as_current_rejected",
           validate_export(miscount, identity, synthetic=False), "classification")
    no_current = base / "r008-export-no-current.zip"
    _write_r008_export(no_current, identity, current_run=False, current_console=False)
    _probe(results, "export/r008_no_current_run_rejected",
           validate_export(no_current, identity, synthetic=False), "no current run")
    no_console = base / "r008-export-console-missing.zip"
    _write_r008_export(no_console, identity, current_console=False)
    _probe(results, "export/r008_current_console_missing",
           validate_export(no_console, identity, synthetic=False), "console")


def run_selftest() -> int:
    """Synthetic negatives; reads the rejected R005 raw result but launches no engine."""
    source = Path("D:/Dev/TsukiAndroid/shutter-android-diagnostic/R005-android-20261126-1/host-protocol")
    if not (source / "benchmark-result.trace.bmp").is_file():
        print(json.dumps(dict(ok=False, failures=["R005 benchmark evidence missing"]), indent=2))
        return 1
    base = Path("D:/Projects/tsuki-otome/.local/R006-selftest")
    if base.exists():
        shutil.rmtree(base, ignore_errors=True)
    base.mkdir(parents=True, exist_ok=True)
    results: list[dict] = []
    try:
        bm_lines, bm_console = _benchmark_base(source)

        def bm_variant(name: str, mutate, needle: str) -> None:
            root = base / ("bm-" + name)
            lines = list(mutate(list(bm_lines)))
            _write_run_files(root, lines, console_lines=bm_console)
            _probe(results, "benchmark/" + name, validate_benchmark(root, None), needle)

        bm_variant("positive", lambda x: x, "")
        bm_variant("failure_then_success", lambda x: x + ["SD_FAIL injected_failure"], "SD_FAIL")
        bm_variant("cleanup_error", lambda x: [l.replace("errors=none", "errors=release_failed")
                                               for l in x], "SD_CLEAN errors")
        bm_variant("all_times_frozen", lambda x: [re.sub(r"(anim_ms|tick_ms|gap_ms)=\d+",
                                                         lambda m: m.group(1) + "=0", l) for l in x],
                   "anim")
        bm_variant("negative_render", lambda x: [
            re.sub(r"render_ms=(\d+)", lambda m: "render_ms=-" + m.group(1), l)
            if l.startswith("SD_BM_FRAME ") else
            re.sub(r"sum_render_ms=(\d+)", lambda m: "sum_render_ms=-" + m.group(1), l)
            for l in x], "render_ms")
        bm_variant("duplicate_key", lambda x: [
            l + " muted=0" if l.startswith("SD_BM_PASS ") else l for l in x], "duplicate field")
        bm_variant("duplicate_pass", lambda x: x + [next(l for l in x if l.startswith("SD_BM_PASS seq=0 "))],
                   "passes")
        bm_variant("unsorted_seq", lambda x: [l.replace("SD_BM_PASS seq=0 ", "SD_BM_PASS seq=99 ", 1)
                                              if l.startswith("SD_BM_PASS seq=0 ") else l for l in x], "seq")
        bm_variant("missing_end", lambda x: [l for l in x if not l.startswith("SD_END ")], "SD_END")
        bm_variant("bad_clean_temps", lambda x: [l.replace("temps=0", "temps=1") for l in x], "temps")
        bm_variant("nonmonotonic_tick", lambda x: [
            re.sub(r"tick_ms=\d+", "tick_ms=0", l)
            if l.startswith("SD_BM_FRAME seq=3 ") and " n=1 " in l else l
            for l in x], "tick")
        bm_variant("bad_anim", lambda x: [
            re.sub(r"anim_ms=\d+", "anim_ms=1", l)
            if l.startswith("SD_BM_FRAME seq=3 ") and " n=1 " in l
            else l for l in x], "anim")
        bm_variant("missing_row", lambda x: [l for l in x
                                             if not l.startswith("SD_BM_FRAME seq=5 ")][:1], "rows")
        bm_variant("wrong_plan", lambda x: [l.replace("phase=warmup pass=0 path=B",
                                                      "phase=warmup pass=0 path=A", 1)
                                            if l.startswith("SD_BM_PASS seq=1 ") else l for l in x], "identity")
        bm_variant("duplicate_end", lambda x: x + ["SD_END ok=1 mode=benchmark failed=0 error=none"], "SD_END")
        bm_variant("missing_terminal", lambda x: [l for l in x if not l.startswith("SD_END ")], "SD_END")

        # console/process terminal evidence: late host exception, missing console,
        # non-zero process exit.
        late = base / "bm-console-late-exception"
        _write_run_files(late, list(bm_lines), console_lines=bm_console + [
            "07:00:00 ==== An exception occured at buttonlayer.tjs(17)[(function) finalize] ===="])
        _probe(results, "benchmark/console_late_exception",
               validate_benchmark(late, None), "console")
        noc = base / "bm-console-missing"
        _write_run_files(noc, list(bm_lines), console_lines=bm_console)
        (noc / "krkr.console.log").unlink()
        _probe(results, "benchmark/console_missing",
               validate_benchmark(noc, None), "console")
        nz = base / "bm-process-nonzero"
        _write_run_files(nz, list(bm_lines), console_lines=bm_console)
        (nz / "process.json").write_text(json.dumps(
            dict(exit_code=1, timed_out=False)), encoding="utf-8")
        _probe(results, "benchmark/process_nonzero",
               validate_benchmark(nz, None), "exit_code")

        # correctness: actual R005 protocol lines/traces + generated placeholder pixels.
        c_lines = _normalize_r005(decode_result(source / "correctness-result.trace.bmp"), "correctness")
        c_console = [line for line in c_lines if line.startswith(("SD_END ", "SD_CLEAN "))]
        trace_sources = {case: source / f"traces-{case}.bmp" for case in CASES}
        c_base = base / "correctness-images"
        _write_correctness_images(c_base, c_lines)

        def c_variant(name: str, mutate, needle: str, *, remove_control: str = "") -> None:
            root = base / ("cb-" + name)
            lines = list(mutate(list(c_lines)))
            _write_run_files(root, lines, traces=trace_sources, console_lines=c_console)
            _hardlink_tree(c_base / "frames", root / "frames")
            if remove_control:
                target = root / "frames" / remove_control
                if target.exists():
                    target.unlink()
            _probe(results, "correctness/" + name, validate_correctness(root, None), needle)

        c_variant("positive", lambda x: x, "")
        c_variant("all_times_zero", lambda x: [re.sub(r" t=\d+", " t=0", l) for l in x],
                  "frame c1-advance-t1-ec01-01")
        c_variant("duplicate_sample", lambda x: _duplicate_sample(x), "duplicate")
        c_variant("wrong_revision", lambda x: [
            l.replace("revision=1", "revision=3", 1) if l.startswith("SD_FRAME sample=c4-rebind-t1-00 ")
            else l for l in x], "revision")
        c_variant("missing_control", lambda x: x, "control image missing",
                  remove_control="c4-rebind-t1-02_c1.png")
        # A missing trace archive is checked separately so the target negative is
        # the missing trace file, not an unrelated missing image.
        if True:
            root = base / "cb-trace-file-missing"
            _write_run_files(root, list(c_lines), traces=trace_sources, console_lines=c_console)
            _hardlink_tree(c_base / "frames", root / "frames")
            (root / "traces-c6-replace-all-t1.bmp").unlink()
            _probe(results, "correctness/trace_file_missing",
                   validate_correctness(root, None), "missing/unreadable")
        c_variant("node_count", lambda x: [
            l.replace("nodesA=101", "nodesA=100", 1) if l.startswith("SD_FRAME sample=c1-advance-t1-ec01-00 ")
            else l for l in x], "nodes")
        c_variant("sd_fail_after_end", lambda x: x + ["SD_FAIL late_failure"], "SD_FAIL")
        c_variant("cleanup_fail", lambda x: [l.replace("errors=none", "errors=release_failed")
                                            for l in x], "SD_CLEAN errors")
        c_variant("missing_cancel", lambda x: [l for l in x if not l.startswith("SD_CANCEL ")], "SD_CANCEL")

        # identity binding positive/negative
        bm_identity = _identity_from_benchmark(bm_lines)
        identity_run = base / "bm-identity-positive"
        lines = _with_data_binding(bm_lines, bm_identity)
        _write_run_files(identity_run, lines, console_lines=bm_console)
        _probe(results, "benchmark/identity_positive",
               validate_benchmark(identity_run, bm_identity), "")
        bad = json.loads(json.dumps(bm_identity))
        bad["tables"]["T1"]["sha256"] = "0" * 64
        _probe(results, "benchmark/identity_table_mismatch",
               validate_benchmark(identity_run, bad), "table T1")
        bad = json.loads(json.dumps(bm_identity))
        bad["data_xp3_sha256"] = "f" * 64
        _probe(results, "benchmark/identity_data_mismatch",
               validate_benchmark(identity_run, bad), "data.xp3")
        no_input = base / "bm-identity-missing-input"
        _write_run_files(no_input, [l for l in lines if not l.startswith("SD_INPUT ")], console_lines=bm_console)
        _probe(results, "benchmark/identity_input_missing",
               validate_benchmark(no_input, bm_identity), "SD_INPUT")

        # export ZIP parsing, including a synthetic positive and traversal/hash negatives
        export_positive = base / "export-positive.zip"
        _write_export(export_positive, bm_identity, bm_lines, bm_console, synthetic=True)
        _probe(results, "export/positive", validate_export(export_positive, bm_identity, synthetic=True), "")
        export_bad = base / "export-traversal.zip"
        _write_export(export_bad, bm_identity, bm_lines, bm_console, synthetic=True,
                      extra_name="../escape.txt")
        _probe(results, "export/traversal", validate_export(export_bad, bm_identity, synthetic=True), "unsafe")
        export_hash = base / "export-hash.zip"
        _write_export(export_hash, bm_identity, bm_lines, bm_console, synthetic=True,
                      break_hash=True)
        _probe(results, "export/hash_mismatch", validate_export(export_hash, bm_identity, synthetic=True),
               "hash")
        export_dup = base / "export-duplicate.zip"
        _write_export(export_dup, bm_identity, bm_lines, bm_console, synthetic=True,
                      duplicate=True)
        _probe(results, "export/duplicate", validate_export(export_dup, bm_identity, synthetic=True),
               "duplicate")
        export_missing = base / "export-missing-run.zip"
        _write_export(export_missing, bm_identity, bm_lines, bm_console, synthetic=True,
                      missing_request=True)
        _probe(results, "export/missing_request", validate_export(export_missing, bm_identity, synthetic=True),
               "run-request")
        _r007_selftest_probes(results, base)
        _r008_selftest_probes(results, base, bm_identity)
    finally:
        shutil.rmtree(base, ignore_errors=True)
    ok = all(item["pass_"] for item in results)
    print(json.dumps(dict(ok=ok, engine_launches=0, probes=results), indent=2))
    return 0 if ok else 1


def _duplicate_sample(lines: list[str]) -> list[str]:
    out = list(lines)
    first = next((i for i, l in enumerate(out) if l.startswith("SD_FRAME sample=c1-advance-t1-ec01-00 ")), -1)
    second = next((i for i, l in enumerate(out) if l.startswith("SD_FRAME sample=c1-advance-t1-ec01-01 ")), -1)
    if first >= 0 and second >= 0:
        out[second] = out[first]
    return out


def _identity_from_benchmark(lines: list[str]) -> dict:
    header = parse_fields(next(l for l in lines if l.startswith("SD_RESULT ")))
    inp = parse_fields(next(l for l in lines if l.startswith("SD_INPUT ")))
    runtime_sha = inp.get("runtime_production_sha256") or inp.get("production_sha256")
    identity = {
        "schema": "R006-diagnostic-1", "app_id": header.get("app"),
        "version_name": header.get("version"), "version_code": int(header.get("version_code", "6001")),
        "build_id": header.get("build"), "canvas": header.get("canvas"), "abi": header.get("abi"),
        "data_xp3_sha256": "c" * 64,
        "fixture_sha256": inp.get("fixture_sha256"),
        "data_xp3_bytes": 1, "data_xp3_file_count": 1,
        "expected_media": ["synthetic"],
        "source": {"fixture_sha256": inp.get("fixture_sha256"),
                   "production_sha256": inp.get("production_sha256"),
                   "runtime_production_sha256": runtime_sha,
                   "production_default_planned": False},
        "tables": {"T1": {"sha256": inp.get("table_T1")}, "T2": {"sha256": inp.get("table_T2")}},
        "images": {"A": {"sha256": inp.get("image_a")}, "B": {"sha256": inp.get("image_b")}},
        "native": {"libkrkrz.so": {"sha256": inp.get("engine_sha256")}},
    }
    return identity


def _with_data_binding(lines: list[str], identity: dict) -> list[str]:
    out = []
    for line in lines:
        if line.startswith("SD_RESULT "):
            if "version_code=" not in line:
                line += f" version_code={identity['version_code']}"
        if line.startswith("SD_INPUT "):
            if "data_xp3_sha256=" not in line:
                line += f" data_xp3_sha256={identity['data_xp3_sha256']}"
            if "runtime_production_sha256=" not in line:
                line += f" runtime_production_sha256={identity['source']['runtime_production_sha256']}"
        out.append(line)
    return out


def _write_export(path: Path, identity: dict, lines: list[str], console: list[str], *,
                  synthetic: bool, extra_name: str = "", break_hash: bool = False,
                  duplicate: bool = False, missing_request: bool = False) -> None:
    run_name = "run-1"
    request = dict(schema="R006-run-request-1", mode="benchmark", run=run_name,
                   app_id=identity["app_id"], version_code=identity["version_code"],
                   identity_build=identity["build_id"],
                   data_xp3_sha256=identity["data_xp3_sha256"],
                   fixture_sha256=identity["source"]["fixture_sha256"],
                   device=dict(model="synthetic", android="16", sdk=36, abis=["arm64-v8a"]))
    manifest = dict(schema="R006-android-export-1", app_id=identity["app_id"],
                    version_name=identity["version_name"], version_code=identity["version_code"],
                    identity_build=identity["build_id"],
                    data_xp3_sha256=identity["data_xp3_sha256"],
                    data_xp3_bytes=identity["data_xp3_bytes"],
                    data_xp3_file_count=identity["data_xp3_file_count"],
                    fixture_sha256=identity["source"]["fixture_sha256"],
                    native=identity["native"], apk_sha256="b" * 64,
                    device=request["device"], runs=[run_name],
                    exported_at="2026-11-26T00:00:00+08:00")
    manifest["identity"] = identity
    result_bmp = tempfile.NamedTemporaryFile(prefix="r006-export-", suffix=".bmp",
                                             dir=path.parent, delete=False).name
    write_trace_bmp(Path(result_bmp), "|".join(lines) + "|END")
    files = {
        "manifest.json": json.dumps(manifest, indent=2).encode(),
        "runs/run-1/run-request.json": json.dumps(request, indent=2).encode(),
        "runs/run-1/result.trace.bmp": Path(result_bmp).read_bytes(),
        "console/krkr.console.log": "\n".join(console).encode(),
    }
    Path(result_bmp).unlink(missing_ok=True)
    if missing_request:
        files.pop("runs/run-1/run-request.json")
    if extra_name:
        files[extra_name] = b"escape"
    hashes = {}
    for name, data in files.items():
        hashes[name] = dict(bytes=len(data), sha256=_sha256_bytes(data))
    if break_hash:
        key = "runs/run-1/run-request.json"
        hashes[key]["sha256"] = "0" * 64
    files["hashes.json"] = json.dumps(hashes, indent=2).encode()
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as archive:
        for name, data in files.items():
            archive.writestr(name, data)
            if duplicate and name == "manifest.json":
                archive.writestr(name, data)


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------
def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--run", default="")
    parser.add_argument("--identity", default="")
    parser.add_argument("--mode", choices=["auto", "correctness", "benchmark"], default="auto")
    parser.add_argument("--json-out", default="")
    parser.add_argument("--selftest", action="store_true")
    parser.add_argument("--export", default="")
    parser.add_argument("--apk", default="")
    parser.add_argument("--synthetic", action="store_true",
                        help="parse a synthetic ZIP without claiming a device result")
    parser.add_argument("--allow-incomplete", action="store_true",
                        help="debug only: do not require process.json/console")
    parser.add_argument("--smoke", action="store_true",
                        help="small/partial run: format, I/O, A/B and checkpoint only")
    parser.add_argument("--strict-terminal", dest="strict_terminal", action="store_true", default=True)
    parser.add_argument("--no-strict-terminal", dest="strict_terminal", action="store_false")
    parser.add_argument("--expected-frames", type=int, default=None)
    args = parser.parse_args()
    if args.selftest:
        return run_selftest()
    identity = json.loads(Path(args.identity).read_text(encoding="utf-8")) if args.identity else None
    if args.export:
        result = validate_export(Path(args.export), identity, synthetic=args.synthetic,
                                 apk=Path(args.apk) if args.apk else None)
        result["zip"] = str(args.export)
    else:
        if not args.run:
            parser.error("--run or --export is required")
        run = Path(args.run)
        if not run.is_dir():
            parser.error(f"run directory missing: {run}")
        if args.smoke:
            result = validate_smoke(run, identity, strict_terminal=args.strict_terminal,
                                    expected_frames=args.expected_frames)
        else:
            result_path = _result_path(run)
            try:
                if result_path is None:
                    raise ValueError("result.trace.txt/.bmp missing")
                lines = decode_result(result_path)
                header = parse_fields(next(line for line in lines if line.startswith("SD_RESULT ")))
            except (OSError, ValueError, StopIteration) as exc:
                result = dict(ok=False, complete=False, device_pass=False,
                              failures=[f"run incomplete: {exc}"], run=str(run))
                text = json.dumps(result, ensure_ascii=False, indent=2)
                if args.json_out:
                    Path(args.json_out).write_text(text, encoding="utf-8")
                print(text)
                return 1
            mode = args.mode if args.mode != "auto" else header.get("mode", "")
            if mode == "correctness":
                result = validate_correctness(run, identity, strict=not args.allow_incomplete)
            elif mode == "benchmark":
                result = validate_benchmark(run, identity, strict=not args.allow_incomplete)
            else:
                result = dict(ok=False, complete=False, device_pass=False, failures=["unknown mode"])
        result["run"] = str(run)
    result["device_pass"] = False
    result.setdefault("complete", False)
    if args.allow_incomplete:
        result["complete"] = False
        result["strict"] = False
        result["limited"] = True
        result["note_incomplete"] = ("--allow-incomplete: format/content checks only; complete/device_pass "
                                     "stay false and this is never a device PASS")
    text = json.dumps(result, ensure_ascii=False, indent=2)
    if args.json_out:
        Path(args.json_out).write_text(text, encoding="utf-8")
    print(text)
    return 0 if result.get("ok") else 1


if __name__ == "__main__":
    raise SystemExit(main())
