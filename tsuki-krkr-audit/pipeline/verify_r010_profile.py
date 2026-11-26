#!/usr/bin/env python3
"""R011 profile validator: reuse the strict R007/R008 gates, add only profile rules.

This validator intentionally does not implement a third field parser or a second
terminal/console/process gate. It imports the strict helpers from
verify_shutter_android.py:

  * parse_fields (duplicate/'='-less fields rejected, never overwritten)
  * sticky SD_FAIL/SD_FILE_FAIL/... scanning over the whole result and console
  * exactly one SD_END/SD_CLEAN and SD_EOF with the declared real line count
  * SD_INPUT <-> diag-identity <-> run-request binding
  * console-source provenance / raw logcat PID / run marker binding
  * process.json / process-observation.json real exit cross-check
  * progress.txt checkpoint and terminal stage

Only the profile-specific records are added: the four sentinels, the 2x3 s
pass/frame structure, the native/emit arithmetic, the C tree and its tail Show
advancement, and the preflight/calibration evidence.

The checker never claims an Android PASS. `device_pass` is always false and
`complete` requires real request/console/process/checkpoint evidence. Synthetic
selftest runs are marked `synthetic=true`; shares are withheld for them.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import sys
import time
import zipfile
from pathlib import Path

import numpy as np

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
from verify_shutter_android import (  # noqa: E402
    PRODUCTION_SHA,
    _check_checkpoint,
    _check_clean,
    _check_console,
    _check_end,
    _check_fail_markers,
    _check_process,
    _decode_enc,
    _encode_enc,
    _identity_binding,
    _load_request,
    _one,
    _platform,
    decode_result,
    load_rgba,
    parse_fields,
)

DEFAULT_BASELINE = AUDIT / "android/probe/R010-baseline.json"
PROFILE_SCHEMA = "R010-profile-1"
RESULT_SCHEMA_PREFIX = "R010-"
C_KEYS = ["texUpdateNs", "texRenderNs", "texBytes", "texRects", "texRenderFrames",
          "showClearNs", "showTexNs", "showOverlayNs", "showPresentNs",
          "frameUpdateNs", "frameShowNs", "frameDispatchNs",
          "layerCmpWns", "layerCmpNs", "layerDrawNs", "layerBefNs", "layerAftNs"]
OP_KEYS = ["quad", "affine", "fill", "resize", "copy", "gamma"]
CANVAS = (1280, 720)
TAIL_MAX_TICKS = 120


def sha256_path(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(4 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def decode_text_bytes(raw: bytes) -> str:
    if raw.startswith(b"\xff\xfe"):
        return raw[2:].decode("utf-16-le", errors="strict")
    if raw.startswith(b"\xfe\xff"):
        return raw[2:].decode("utf-16-be", errors="strict")
    if raw.startswith(b"\xef\xbb\xbf"):
        return raw[3:].decode("utf-8", errors="strict")
    return raw.decode("utf-8", errors="strict")


class Failures(list):
    """A list, so the imported strict gates can append directly without a
    second adapter; local adds are de-duplicated for readable JSON."""

    @property
    def items(self):  # compatibility with the R010 call sites
        return self

    def add(self, code: str, detail: str = "") -> None:
        text = code if not detail else f"{code}: {detail}"
        if text not in self:
            self.append(text)

    def extend(self, other) -> None:  # noqa: D401 - list-compatible merge
        for item in other:
            if item not in self:
                self.append(item)


def _int(fields: dict, key: str, fails: Failures, code: str,
         minimum: int | None = None, maximum: int | None = None) -> int | None:
    if key not in fields:
        fails.add(code, f"missing {key}")
        return None
    try:
        value = int(fields[key])
    except (TypeError, ValueError):
        fails.add(code, f"non-integer {key}={fields[key]!r}")
        return None
    if minimum is not None and value < minimum:
        fails.add(code, f"{key}={value} < {minimum}")
        return None
    if maximum is not None and value > maximum:
        fails.add(code, f"{key}={value} > {maximum}")
        return None
    return value


def _sha(fields: dict, key: str, fails: Failures, code: str) -> str | None:
    value = fields.get(key)
    if not isinstance(value, str) or len(value) != 64 or any(
            ch not in "0123456789abcdef" for ch in value):
        fails.add(code, f"{key} is not a lowercase SHA-256")
        return None
    return value


def _rgba_sha(image: np.ndarray) -> str:
    return sha256_bytes(image.tobytes())


def compare_rgba(new_path: Path, base_path: Path) -> dict:
    a = load_rgba(new_path)
    b = load_rgba(base_path)
    if a.shape[:2] != (CANVAS[1], CANVAS[0]) or b.shape[:2] != (CANVAS[1], CANVAS[0]):
        return {"size_match": False, "a_size": list(a.shape), "b_size": list(b.shape)}
    if a.shape != b.shape:
        return {"size_match": False, "a_size": list(a.shape), "b_size": list(b.shape)}
    diff = np.abs(a.astype(np.int16) - b.astype(np.int16))
    changed = int(np.count_nonzero(np.any(diff != 0, axis=2)))
    return {
        "size_match": True,
        "width": int(a.shape[1]),
        "height": int(a.shape[0]),
        "rgba_equal": changed == 0,
        "changed_pixels": changed,
        "max_channel_difference": int(diff.max()) if changed else 0,
        "new_rgba_sha256": _rgba_sha(a),
        "baseline_rgba_sha256": _rgba_sha(b),
        "new_png_sha256": sha256_path(new_path),
        "baseline_png_sha256": sha256_path(base_path),
    }


def _records(parsed: list[tuple[int, str, dict | None]], prefix: str) -> list[tuple[int, dict]]:
    return [(index, fields) for index, line, fields in parsed
            if fields is not None and (line == prefix or line.startswith(prefix + " "))]


def _positions(parsed: list[tuple[int, str, dict | None]], prefix: str) -> list[int]:
    return [index for index, line, fields in parsed
            if fields is not None and (line == prefix or line.startswith(prefix + " "))]


def _safe_relative(value: str) -> bool:
    if not value or value.startswith(("/", "\\")):
        return False
    normalized = value.replace("\\", "/")
    parts = normalized.split("/")
    if any(part in ("", ".", "..") for part in parts):
        return False
    return not (len(normalized) > 1 and normalized[1] == ":")


def _baseline_points(baseline: dict, fails: Failures) -> dict[str, dict]:
    points = baseline.get("points")
    if not isinstance(points, list):
        fails.add("baseline", "points missing")
        return {}
    out = {}
    for point in points:
        if not isinstance(point, dict):
            fails.add("baseline", "non-object point")
            continue
        label = point.get("label")
        if label not in ("t0", "t500"):
            fails.add("baseline", f"unexpected point label {label!r}")
            continue
        if label in out:
            fails.add("baseline", f"duplicate point {label}")
            continue
        out[label] = point
    if sorted(out) != ["t0", "t500"]:
        fails.add("baseline", f"points {sorted(out)} != ['t0','t500']")
    expected = {"t0": (0, 0), "t500": (6, 500)}
    copy_dir = Path(str(baseline.get("copy_dir", "")))
    for label, point in out.items():
        index, when = expected[label]
        if int(point.get("index", -1)) != index or int(point.get("time_ms", -1)) != when:
            fails.add("baseline", f"{label} index/time mismatch")
        copy = copy_dir / str(point.get("file", ""))
        if not copy.is_file():
            fails.add("baseline", f"{label} copy missing: {copy}")
            continue
        if sha256_path(copy) != point.get("sha256"):
            fails.add("baseline", f"{label} copy SHA mismatch")
        image = load_rgba(copy)
        if image.shape[:2] != (CANVAS[1], CANVAS[0]):
            fails.add("baseline", f"{label} copy canvas mismatch")
        elif point.get("rgba_sha256") and _rgba_sha(image) != point.get("rgba_sha256"):
            fails.add("baseline", f"{label} copy RGBA SHA mismatch")
    return out


def _check_identity_profile(identity: dict, baseline_points: dict[str, dict], fails: Failures) -> None:
    prof = identity.get("profile") or {}
    if prof.get("schema") != PROFILE_SCHEMA:
        fails.add("identity_profile", f"schema {prof.get('schema')!r} != {PROFILE_SCHEMA}")
    if int(prof.get("passes", -1)) != 2:
        fails.add("identity_profile", "passes != 2")
    if int(prof.get("duration_ms", -1)) != 3000:
        fails.add("identity_profile", "duration_ms != 3000")
    if prof.get("planned_enabled") is not False:
        fails.add("identity_profile", "planned_enabled != false")
    if prof.get("capture") != "none":
        fails.add("identity_profile", "capture != none")
    if prof.get("overlay") is not False:
        fails.add("identity_profile", "overlay != false")
    points = prof.get("sentinel_points")
    if not isinstance(points, list) or len(points) != 2:
        fails.add("identity_profile", "sentinel_points count != 2")
        return
    seen = {}
    for point in points:
        if not isinstance(point, dict):
            fails.add("identity_profile", "non-object sentinel point")
            continue
        label = point.get("label")
        if label not in baseline_points:
            fails.add("identity_profile", f"unknown sentinel point {label!r}")
            continue
        if label in seen:
            fails.add("identity_profile", f"duplicate sentinel point {label}")
            continue
        seen[label] = point
        base = baseline_points[label]
        for key in ("index", "time_ms", "sha256", "source"):
            if point.get(key) != base.get(key):
                fails.add("identity_profile", f"{label} {key} differs from baseline")
    if sorted(seen) != ["t0", "t500"]:
        fails.add("identity_profile", f"sentinel labels {sorted(seen)}")


def _check_sentinels(run: Path, parsed: list[tuple[int, str, dict | None]],
                     baseline_points: dict[str, dict], info: dict, fails: Failures) -> None:
    found = _records(parsed, "SD_PR_SENTINEL")
    if len(found) != 4:
        fails.add("sentinel", f"record count {len(found)} != 4")
    sent: dict[tuple[str, str], dict] = {}
    files: set[str] = set()
    for index, fields in found:
        phase, label = fields.get("phase"), fields.get("point")
        code = f"sentinel {phase}/{label}"
        if phase not in ("off", "on") or label not in baseline_points:
            fails.add("sentinel", f"unknown phase/point {phase!r}/{label!r}")
            continue
        key = (phase, label)
        if key in sent:
            fails.add("sentinel", f"duplicate {key}")
        sent[key] = dict(fields, _index=index)
        point = baseline_points[label]
        if int(fields.get("index", -1)) != int(point["index"]):
            fails.add(code, "index differs from baseline")
        if int(fields.get("time_ms", -1)) != int(point["time_ms"]):
            fails.add(code, "time_ms differs from baseline")
        if fields.get("fmt") != "png":
            fails.add(code, "fmt != png")
        if fields.get("w") != "1280" or fields.get("h") != "720":
            fails.add(code, "canvas != 1280x720")
        baseline_sha = _sha(fields, "baseline_sha256", fails, code)
        if baseline_sha and baseline_sha != point["sha256"]:
            fails.add(code, "baseline_sha256 differs from baseline")
        rel = fields.get("file", "")
        if not _safe_relative(rel):
            fails.add(code, f"unsafe file path {rel!r}")
            continue
        if rel in files:
            fails.add(code, "reused file path for another sentinel point")
        files.add(rel)
        new_path = (run / rel).resolve()
        try:
            new_path.relative_to(run.resolve())
        except ValueError:
            fails.add(code, "image path escapes the run directory")
            continue
        if not new_path.is_file():
            fails.add(code, f"image missing {rel}")
            continue
        base_path = Path(str(baseline_points[label].get("_copy_path", "")))
        if not base_path.is_file():
            base_path = Path(str(baseline_points.get("_copy_dir", ""))) / str(point.get("file", ""))
        if not base_path.is_file():
            fails.add(code, "baseline copy unavailable")
            continue
        cmp = compare_rgba(new_path, base_path)
        info["sentinel"][f"{phase}_{label}"] = cmp
        if not cmp.get("size_match"):
            fails.add(code, "canvas/size mismatch")
        elif not cmp.get("rgba_equal"):
            fails.add(code, f"RGBA differs (changed={cmp.get('changed_pixels')} "
                            f"max={cmp.get('max_channel_difference')})")
        render_ns = _int(fields, "render_ns", fails, code)
        if render_ns is not None:
            if phase == "off" and render_ns != -1:
                fails.add(code, "off sentinel must not claim probe render time")
            if phase == "on" and render_ns <= 0:
                fails.add(code, "on sentinel render_ns <= 0")
    for label in ("t0", "t500"):
        off = sent.get(("off", label))
        on = sent.get(("on", label))
        if not off or not on:
            fails.add("sentinel", f"{label} missing off/on pair")
            continue
        off_path = (run / off.get("file", "")).resolve()
        on_path = (run / on.get("file", "")).resolve()
        if off_path.is_file() and on_path.is_file():
            cmp = compare_rgba(on_path, off_path)
            info["sentinel"][f"on_vs_off_{label}"] = cmp
            if not cmp.get("rgba_equal", False):
                fails.add("sentinel", f"{label} on != off")


def _check_preflight_and_calibration(parsed: list[tuple[int, str, dict | None]],
                                     identity: dict, info: dict, fails: Failures) -> None:
    pre = _records(parsed, "SD_PR_PREFLIGHT")
    if len(pre) != 1:
        fails.add("preflight", f"record count {len(pre)} != 1")
    if pre:
        fields = pre[0][1]
        code = "preflight"
        if fields.get("noassign") != "1":
            fails.add(code, "not a no-assignment control call")
        expected = {
            "begin_enabled": 1, "begin_depth": 1,
            "end_enabled": 0, "end_depth": 0,
            "begin_delta": 1, "end_delta": 1,
            "interval_errors": 0,
        }
        for key, want in expected.items():
            got = _int(fields, key, fails, code)
            if got is not None and got != want:
                fails.add(code, f"{key}={got} != {want}")
        info["preflight"] = {key: fields.get(key) for key in expected}
    cal = _records(parsed, "SD_PR_CALIB")
    if len(cal) != 1:
        fails.add("calibration", f"record count {len(cal)} != 1")
    if cal:
        fields = cal[0][1]
        code = "calibration"
        pairs = _int(fields, "pairs", fails, code, minimum=100)
        prof_pairs = int((identity.get("profile") or {}).get("calibration_pairs", -1))
        if pairs is not None and prof_pairs >= 0 and pairs != prof_pairs:
            fails.add(code, f"pairs={pairs} != identity {prof_pairs}")
        tjs_total = _int(fields, "tjs_pair_total_ns", fails, code, minimum=1)
        tjs_pair = _int(fields, "tjs_pair_ns", fails, code, minimum=1)
        stats_read = _int(fields, "stats_read_ns", fails, code, minimum=0)
        pair = _int(fields, "probe_clock_pair_ns", fails, code, minimum=1)
        total = _int(fields, "probe_clock_pair_total_ns", fails, code, minimum=1)
        loops = _int(fields, "probe_clock_pair_loops", fails, code, minimum=1)
        consistent = _int(fields, "probe_clock_pair_consistent", fails, code, minimum=0, maximum=1)
        if fields.get("probe_ops_supported") != "1":
            fails.add(code, "probe_ops_supported != 1")
        if fields.get("renderstats_detailed_supported") != "1":
            fails.add(code, "renderstats_detailed_supported != 1")
        if pair is not None and total is not None and loops:
            if pair != total // loops:
                fails.add(code, f"native pair {pair} != total//loops {total // loops}")
        if consistent != 1:
            fails.add(code, "native clock-pair consistency not asserted")
        info["calibration"] = {
            "pairs": pairs, "tjs_pair_total_ns": tjs_total, "tjs_pair_ns": tjs_pair,
            "stats_read_ns": stats_read, "probe_clock_pair_ns": pair,
            "probe_clock_pair_total_ns": total, "probe_clock_pair_loops": loops,
            "probe_clock_pair_consistent": consistent,
        }


def _check_frame(fields: dict, pass_no: int, index: int, start_tick: int,
                 prev: dict | None, gate: int, duration: int,
                 fails: Failures) -> dict | None:
    code = f"pass{pass_no}/frame{index}"
    required = ["pass", "n", "anim_ms", "tick_ms", "gap_ms", "render_ns",
                "op_sum_ns", "residual_ns", "emit_ns", "emit_calls",
                "emit_quad_ns", "emit_quad_calls", "emit_residual_ns",
                "emit_quad_residual_ns", "outside_residual_ns",
                "emit_op_ns", "quad_op_ns", "outside_op_ns",
                "depth", "enabled", "owner_thread", "interval_errors",
                "nested_skips", "thread_mismatch", "begin_count", "end_count",
                "emit_leave_delta", "emit_enter_delta", "emit_depth", "quad_depth",
                "stats_read_ns", "raster", "pixels", "paint_ops", "resize",
                "loads", "shared", "planned", "planned_counter", "nodes",
                "cache", "sounds", "mem"]
    for key in OP_KEYS:
        required.extend([key + "_ns", key + "_calls", key + "_px"])
    missing = [key for key in required if key not in fields]
    if missing:
        fails.add(code, "missing fields " + ",".join(missing))
        return None
    if _int(fields, "pass", fails, code) != pass_no:
        fails.add(code, f"pass != {pass_no}")
    n = _int(fields, "n", fails, code, minimum=0)
    if n != index:
        fails.add(code, f"n={n} != {index}")
    tick = _int(fields, "tick_ms", fails, code, minimum=0)
    anim = _int(fields, "anim_ms", fails, code, minimum=0, maximum=duration)
    gap = _int(fields, "gap_ms", fails, code, minimum=0)
    render = _int(fields, "render_ns", fails, code, minimum=1)
    op_sum = _int(fields, "op_sum_ns", fails, code, minimum=0)
    residual = _int(fields, "residual_ns", fails, code, minimum=0)
    emit = _int(fields, "emit_ns", fails, code, minimum=0)
    emit_calls = _int(fields, "emit_calls", fails, code, minimum=0)
    emit_quad = _int(fields, "emit_quad_ns", fails, code, minimum=0)
    emit_quad_calls = _int(fields, "emit_quad_calls", fails, code, minimum=0)
    emit_res = _int(fields, "emit_residual_ns", fails, code, minimum=0)
    quad_res = _int(fields, "emit_quad_residual_ns", fails, code, minimum=0)
    outside_res = _int(fields, "outside_residual_ns", fails, code, minimum=0)
    emit_op = _int(fields, "emit_op_ns", fails, code, minimum=0)
    quad_op = _int(fields, "quad_op_ns", fails, code, minimum=0)
    outside_op = _int(fields, "outside_op_ns", fails, code, minimum=0)
    if None in (tick, anim, gap, render, op_sum, residual, emit, emit_calls,
                emit_quad, emit_quad_calls, emit_res, quad_res, outside_res,
                emit_op, quad_op, outside_op):
        return None
    ops = {}
    for key in OP_KEYS:
        ns = _int(fields, key + "_ns", fails, code, minimum=0)
        calls = _int(fields, key + "_calls", fails, code, minimum=0)
        px = _int(fields, key + "_px", fails, code, minimum=0)
        if None in (ns, calls, px):
            return None
        if calls == 0 and (ns != 0 or px != 0):
            fails.add(code, f"{key} calls=0 but ns/pixels nonzero")
        if calls > 0 and ns <= 0:
            fails.add(code, f"{key} calls={calls} but ns=0")
        if px > 0 and calls == 0:
            fails.add(code, f"{key} pixels>0 but calls=0")
        ops[key] = {"ns": ns, "calls": calls, "pixels": px}
    computed_op = sum(value["ns"] for value in ops.values())
    if op_sum != computed_op:
        fails.add(code, f"op_sum_ns {op_sum} != sum {computed_op}")
    if residual != render - computed_op:
        fails.add(code, f"residual_ns {residual} != render-op_sum {render - computed_op}")
    if computed_op > render:
        fails.add(code, "op sum exceeds render")
    if emit_quad > emit:
        fails.add(code, "emit_quad_ns > emit_ns")
    if emit > render:
        fails.add(code, "emit_ns > render_ns")
    if emit_res != emit - emit_op - quad_op:
        fails.add(code, "emit_residual_ns mismatch")
    if quad_res != emit_quad - quad_op:
        fails.add(code, "emit_quad_residual_ns mismatch")
    if outside_res != (render - emit) - outside_op:
        fails.add(code, "outside_residual_ns mismatch")
    if emit_op + quad_op + outside_op != computed_op:
        fails.add(code, "op attribution sum mismatch")
    emit_enter = _int(fields, "emit_enter_delta", fails, code, minimum=0)
    emit_leave = _int(fields, "emit_leave_delta", fails, code, minimum=0)
    emit_depth = _int(fields, "emit_depth", fails, code, minimum=0)
    quad_depth = _int(fields, "quad_depth", fails, code, minimum=0)
    if emit_enter is not None and emit_enter != emit_calls:
        fails.add(code, f"emit_enter_delta {emit_enter} != emit_calls {emit_calls}")
    if emit_leave is not None and emit_leave != emit_calls:
        fails.add(code, f"emit_leave_delta {emit_leave} != emit_calls {emit_calls}")
    if emit_depth not in (None, 0) or quad_depth not in (None, 0):
        fails.add(code, "emit/quad depth not zero")
    if emit_quad_calls > emit_calls:
        fails.add(code, "emit_quad_calls > emit_calls")
    for key, want in (("depth", 0), ("enabled", 0), ("interval_errors", 0),
                      ("nested_skips", 0), ("thread_mismatch", 0),
                      ("begin_count", 1), ("end_count", 1),
                      ("planned", 0), ("planned_counter", 0)):
        got = _int(fields, key, fails, code, minimum=0)
        if got is not None and got != want:
            fails.add(code, f"{key}={got} != {want}")
    for key in ("stats_read_ns", "raster", "pixels", "paint_ops", "resize",
                "loads", "shared", "nodes", "cache", "sounds"):
        _int(fields, key, fails, code, minimum=0)
    mem = _int(fields, "mem", fails, code, minimum=-1)
    if index == 0:
        if gap != 0:
            fails.add(code, f"first gap {gap} != 0")
        if anim != 0:
            fails.add(code, f"first anim {anim} != 0")
        if tick < 0:
            fails.add(code, "negative first tick")
    else:
        assert prev is not None
        if tick <= prev["tick"]:
            fails.add(code, "tick not strictly increasing")
        if gap != tick - prev["tick"]:
            fails.add(code, f"gap {gap} != tick delta {tick - prev['tick']}")
        if gate and gap < gate:
            fails.add(code, f"gap {gap} < frame gate {gate}")
        if anim < prev["anim"]:
            fails.add(code, "anim decreased")
    want_anim = min(max(tick - start_tick, 0), duration)
    if anim != want_anim:
        fails.add(code, f"anim {anim} != clamp(tick-start) {want_anim}")
    return {"pass": pass_no, "n": index, "tick": tick, "anim": anim, "gap": gap,
            "render_ns": render, "op_sum_ns": computed_op, "residual_ns": residual,
            "emit_ns": emit, "emit_quad_ns": emit_quad, "emit_calls": emit_calls,
            "emit_quad_calls": emit_quad_calls, "emit_op_ns": emit_op,
            "quad_op_ns": quad_op, "outside_op_ns": outside_op, "ops": ops,
            "stats_read_ns": int(fields.get("stats_read_ns", "0")),
            "raster": int(fields.get("raster", "0")),
            "pixels": int(fields.get("pixels", "0")),
            "planned": int(fields.get("planned", "0")),
            "mem": mem}


def _check_pass(pass_no: int, begin: dict, summary: dict, rows_header: dict,
                frames: list[dict], info: dict, fails: Failures) -> dict | None:
    code = f"pass{pass_no}"
    if begin.get("duration_ms") != "3000":
        fails.add(code, "PASS_BEGIN duration_ms != 3000")
    if summary.get("duration_ms") != "3000":
        fails.add(code, "PASS duration_ms != 3000")
    if begin.get("target_hz") != "60" or summary.get("target_hz") != "60":
        fails.add(code, "target_hz != 60")
    if begin.get("frame_gate_ms") != "16" or summary.get("frame_gate_ms") != "16":
        fails.add(code, "frame_gate_ms != 16")
    if begin.get("planned") != "0" or summary.get("planned") != "0":
        fails.add(code, "planned != 0")
    if begin.get("probe_ops_supported") != "1":
        fails.add(code, "PASS_BEGIN probe_ops_supported != 1")
    if begin.get("renderstats_detailed_supported") != "1":
        fails.add(code, "PASS_BEGIN renderstats_detailed_supported != 1")
    if rows_header.get("count") is None:
        fails.add(code, "ROWS count missing")
    elif int(rows_header["count"]) != len(frames):
        fails.add(code, f"ROWS count {rows_header['count']} != frames {len(frames)}")
    if len(frames) < 2:
        fails.add(code, f"too few frames {len(frames)}")
        return None
    summary_frames = _int(summary, "frames", fails, code, minimum=2)
    if summary_frames is not None and summary_frames != len(frames):
        fails.add(code, f"summary frames {summary_frames} != rows {len(frames)}")
    start_tick = frames[0]["tick"]
    last_tick = frames[-1]["tick"]
    last_anim = frames[-1]["anim"]
    sum_render = sum(frame["render_ns"] for frame in frames)
    max_render = max(frame["render_ns"] for frame in frames)
    op_total = sum(frame["op_sum_ns"] for frame in frames)
    skipped = sum(1 for a, b in zip(frames, frames[1:]) if b["anim"] - a["anim"] > 40)
    if frames[0]["anim"] != 0:
        fails.add(code, "first frame anim != 0")
    if last_anim != 3000:
        fails.add(code, f"last frame anim {last_anim} != 3000")
    if last_tick - start_tick < 3000:
        fails.add(code, f"last render tick-start {last_tick - start_tick} < 3000 (fake 3 s)")
    start_field = _int(summary, "start_tick", fails, code, minimum=0)
    last_field = _int(summary, "last_render_tick", fails, code, minimum=0)
    end_field = _int(summary, "end_tick", fails, code, minimum=0)
    drain = _int(summary, "drain_ticks", fails, code, minimum=1)
    if start_field is not None and start_field != start_tick:
        fails.add(code, f"start_tick {start_field} != first frame {start_tick}")
    if last_field is not None and last_field != last_tick:
        fails.add(code, f"last_render_tick {last_field} != last frame {last_tick}")
    wall = _int(summary, "wall_ms", fails, code, minimum=0)
    if wall is not None:
        if end_field is not None and wall != end_field - start_tick:
            fails.add(code, f"wall_ms {wall} != end-start {end_field - start_tick}")
        if wall < 3000:
            fails.add(code, f"wall_ms {wall} < 3000")
    if end_field is not None and last_field is not None:
        if end_field <= last_field:
            fails.add(code, "end_tick is not after last render")
        if drain is not None and drain != end_field - last_field:
            fails.add(code, f"drain_ticks {drain} != end-last_render {end_field - last_field}")
    first_anim = _int(summary, "first_anim_ms", fails, code, minimum=0)
    last_anim_field = _int(summary, "last_anim_ms", fails, code, minimum=0)
    if first_anim not in (None, 0):
        fails.add(code, f"first_anim_ms {first_anim} != 0")
    if last_anim_field is not None and last_anim_field != 3000:
        fails.add(code, f"last_anim_ms {last_anim_field} != 3000")
    skipped_field = _int(summary, "skipped_gt40ms", fails, code, minimum=0)
    if skipped_field is not None and skipped_field != skipped:
        fails.add(code, f"skipped_gt40ms {skipped_field} != {skipped}")
    sum_field = _int(summary, "sum_render_ns", fails, code, minimum=1)
    if sum_field is not None and sum_field != sum_render:
        fails.add(code, f"sum_render_ns {sum_field} != {sum_render}")
    max_field = _int(summary, "max_render_ns", fails, code, minimum=1)
    if max_field is not None and max_field != max_render:
        fails.add(code, f"max_render_ns {max_field} != {max_render}")
    for key, op in (("op_quad_ns", "quad"), ("op_affine_ns", "affine"),
                    ("op_fill_ns", "fill"), ("op_resize_ns", "resize"),
                    ("op_copy_ns", "copy"), ("op_gamma_ns", "gamma")):
        value = _int(summary, key, fails, code, minimum=0)
        actual = sum(frame["ops"][op]["ns"] for frame in frames)
        if value is not None and value != actual:
            fails.add(code, f"{key} {value} != {actual}")
    emit_op = _int(summary, "op_emit_ns", fails, code, minimum=0)
    quad_op = _int(summary, "op_quad_attrib_ns", fails, code, minimum=0)
    outside_op = _int(summary, "op_outside_ns", fails, code, minimum=0)
    if None not in (emit_op, quad_op, outside_op) and emit_op + quad_op + outside_op != op_total:
        fails.add(code, "op attribution total != op_sum")
    pair = _int(summary, "probe_clock_pair_ns", fails, code, minimum=1)
    total = _int(summary, "probe_clock_pair_total_ns", fails, code, minimum=1)
    if pair is not None and total is not None and pair > total:
        fails.add(code, "probe clock pair > total")
    for key in ("raster", "pixels", "paint_ops", "resize", "loads", "shared",
                "planned", "planned_counter", "nodes", "sounds",
                "cache0", "cache1"):
        _int(summary, key, fails, code, minimum=0)
    _int(summary, "memory0", fails, code, minimum=-1)
    _int(summary, "memory1", fails, code, minimum=-1)
    if summary.get("muted") != "1":
        fails.add(code, "muted != 1")
    if all(frame["ops"][op]["calls"] == 0 for frame in frames for op in ("quad", "affine", "fill", "resize")):
        fails.add(code, "all primary native ops are zero")
    if sum(frame["raster"] for frame in frames) <= 0:
        fails.add(code, "raster total <= 0")
    if sum(frame["pixels"] for frame in frames) <= 0:
        fails.add(code, "pixel total <= 0")
    c_valid = _int(summary, "c_valid", fails, code, minimum=0, maximum=1)
    c_renders = _int(summary, "c_renders", fails, code, minimum=0)
    if c_valid != 1:
        fails.add(code, "c_valid != 1")
    if c_renders is not None and c_renders != len(frames):
        fails.add(code, f"c_renders {c_renders} != frames {len(frames)}")
    tail_advance = _int(summary, "c_tail_advance", fails, code, minimum=0, maximum=1)
    tail_ticks = _int(summary, "c_tail_wait_ticks", fails, code, minimum=1)
    tail_max = _int(summary, "c_tail_max_ticks", fails, code, minimum=1, maximum=TAIL_MAX_TICKS)
    tail_start = _int(summary, "c_tail_start_tick", fails, code, minimum=0)
    tail_show = _int(summary, "c_tail_show_delta_ns", fails, code, minimum=1)
    tail_children = _int(summary, "c_tail_show_children_delta_ns", fails, code, minimum=0)
    if tail_advance != 1:
        fails.add(code, "c_tail_advance != 1 (no observed Show advancement)")
    if tail_ticks is not None and tail_max is not None and tail_ticks > tail_max:
        fails.add(code, "tail wait ticks exceed bound")
    if tail_start is not None and last_tick is not None and tail_start != last_tick:
        fails.add(code, f"tail start {tail_start} != last render {last_tick}")
    if tail_show is not None and tail_show <= 0:
        fails.add(code, "tail Show delta <= 0")
    if tail_children is not None and tail_children < 0:
        fails.add(code, "tail Show child delta < 0")
    c = {}
    for key in C_KEYS:
        value = _int(summary, "c_" + key, fails, code, minimum=0)
        c[key] = value if value is not None else 0
    wall_ns = (wall or 0) * 1_000_000
    if wall_ns:
        if c["frameUpdateNs"] + c["frameShowNs"] > wall_ns + 1_000_000:
            fails.add(code, "C update+show exceeds wall")
    if c["frameUpdateNs"] + 1000 < c["layerCmpWns"]:
        fails.add(code, "frameUpdate < layerCmpW")
    if c["layerCmpWns"] + 1000 < c["texUpdateNs"] + c["texRenderNs"]:
        fails.add(code, "layerCmpW < texUpdate+texRender")
    if c["showClearNs"] + c["showTexNs"] + c["showOverlayNs"] + c["showPresentNs"] > c["frameShowNs"] + 1000:
        fails.add(code, "show children exceed frameShow")
    for key in ("frameUpdateNs", "frameShowNs", "showPresentNs", "showTexNs", "layerCmpWns"):
        if c[key] <= 0:
            fails.add(code, f"{key} is not actually nonzero")
    if c["texUpdateNs"] + c["texRenderNs"] <= 0:
        fails.add(code, "texUpdate+texRender is not actually nonzero")
    result = {
        "pass": pass_no, "frames": len(frames), "wall_ms": wall, "start_tick": start_tick,
        "last_render_tick": last_tick, "end_tick": end_field, "drain_ticks": drain,
        "sum_render_ns": sum_render, "max_render_ns": max_render,
        "op_total_ns": op_total, "residual_ns": sum_render - op_total,
        "emit_ns": sum(frame["emit_ns"] for frame in frames),
        "emit_quad_ns": sum(frame["emit_quad_ns"] for frame in frames),
        "emit_calls": sum(frame["emit_calls"] for frame in frames),
        "emit_op_ns": emit_op, "quad_op_ns": quad_op, "outside_op_ns": outside_op,
        "stats_read_ns": sum(frame["stats_read_ns"] for frame in frames),
        "clock_pair_ns": pair, "clock_pair_total_ns": total,
        "c": c, "c_valid": c_valid, "c_tail_advance": tail_advance,
        "c_tail_wait_ticks": tail_ticks, "c_tail_show_delta_ns": tail_show,
    }
    info["passes"].append(result)
    return result


def _check_passes(parsed: list[tuple[int, str, dict | None]], info: dict,
                  fails: Failures) -> None:
    begins = _records(parsed, "SD_PR_PASS_BEGIN")
    summaries = _records(parsed, "SD_PR_PASS")
    rows = _records(parsed, "SD_PR_ROWS")
    frame_records = _records(parsed, "SD_PR_FRAME")
    if len(begins) != 2:
        fails.add("passes", f"PASS_BEGIN count {len(begins)} != 2")
    if len(summaries) != 2:
        fails.add("passes", f"PASS count {len(summaries)} != 2")
    if len(rows) != 2:
        fails.add("passes", f"ROWS count {len(rows)} != 2")
    begin_numbers = [int(f.get("pass", -1)) for _, f in begins]
    summary_numbers = [int(f.get("pass", -1)) for _, f in summaries]
    rows_numbers = [int(f.get("pass", -1)) for _, f in rows]
    if begin_numbers != [1, 2]:
        fails.add("passes", f"PASS_BEGIN ids {begin_numbers} != [1, 2]")
    if summary_numbers != [1, 2]:
        fails.add("passes", f"PASS ids {summary_numbers} != [1, 2]")
    if rows_numbers != [1, 2]:
        fails.add("passes", f"ROWS ids {rows_numbers} != [1, 2]")
    frames_by_pass: dict[int, list[tuple[int, dict]]] = {1: [], 2: []}
    seen = set()
    for index, fields in frame_records:
        pass_no = int(fields.get("pass", -1))
        if pass_no not in (1, 2):
            fails.add("passes", f"frame at line {index + 1} has pass={pass_no}")
            continue
        n = int(fields.get("n", -1))
        if (pass_no, n) in seen:
            fails.add("passes", f"duplicate frame pass={pass_no} n={n}")
        seen.add((pass_no, n))
        frames_by_pass[pass_no].append((index, fields))
    for pass_no in (1, 2):
        ordered = frames_by_pass[pass_no]
        if [int(f.get("n", -1)) for _, f in ordered] != list(range(len(ordered))):
            fails.add("passes", f"pass{pass_no} frame n sequence is not 0..N-1")
    begin_by = {int(f.get("pass", -1)): f for _, f in begins}
    summary_by = {int(f.get("pass", -1)): f for _, f in summaries}
    rows_by = {int(f.get("pass", -1)): f for _, f in rows}
    # Block ordering: PASS_BEGIN < PASS < ROWS < frames, pass 1 before pass 2.
    begin_pos = {pass_no: index for (index, _), pass_no in zip(begins, begin_numbers)}
    summary_pos = {pass_no: index for (index, _), pass_no in zip(summaries, summary_numbers)}
    rows_pos = {pass_no: index for (index, _), pass_no in zip(rows, rows_numbers)}
    for pass_no in (1, 2):
        if pass_no not in begin_pos or pass_no not in summary_pos or pass_no not in rows_pos:
            continue
        if not (begin_pos[pass_no] < summary_pos[pass_no] < rows_pos[pass_no]):
            fails.add("passes", f"pass{pass_no} record order is not BEGIN<PASS<ROWS")
        frame_positions = [index for index, _ in frames_by_pass[pass_no]]
        if frame_positions and min(frame_positions) < rows_pos[pass_no]:
            fails.add("passes", f"pass{pass_no} frames appear before ROWS")
    if 1 in rows_pos and 2 in begin_pos and rows_pos[1] > begin_pos[2]:
        fails.add("passes", "pass1 rows appear after pass2 begin")
    for pass_no in (1, 2):
        if pass_no not in begin_pos or pass_no not in summary_pos or pass_no not in rows_pos:
            continue
        frames = []
        start_tick = None
        prev = None
        gate = 16
        duration = 3000
        for index, fields in frames_by_pass[pass_no]:
            if start_tick is None:
                start_tick = int(fields.get("tick_ms", 0))
            frame = _check_frame(fields, pass_no, len(frames), start_tick, prev,
                                 gate, duration, fails)
            if frame is not None:
                frames.append(frame)
                prev = frame
        begin = dict(begin_by[pass_no])
        summary = dict(summary_by[pass_no])
        rows_header = dict(rows_by[pass_no])
        _check_pass(pass_no, begin, summary, rows_header, frames, info, fails)
    done = _records(parsed, "SD_PR_DONE")
    if len(done) != 1:
        fails.add("profile_done", f"count {len(done)} != 1")
    elif done[0][1].get("passes") != "2" or done[0][1].get("expected") != "2":
        fails.add("profile_done", "passes/expected != 2")


def _check_profile_headers(parsed: list[tuple[int, str, dict | None]], header: dict,
                           request: dict | None, identity: dict, fails: Failures) -> None:
    begin = _records(parsed, "SD_PROFILE_BEGIN")
    if len(begin) != 1:
        fails.add("profile", f"SD_PROFILE_BEGIN count {len(begin)} != 1")
    elif True:
        fields = begin[0][1]
        if fields.get("schema") != PROFILE_SCHEMA:
            fails.add("profile", f"schema {fields.get('schema')!r}")
        if fields.get("passes") != "2" or fields.get("duration_ms") != "3000":
            fails.add("profile", "passes/duration mismatch")
        if fields.get("planned") != "0" or fields.get("capture") != "none":
            fails.add("profile", "planned/capture mismatch")
        if fields.get("table") != (identity.get("profile") or {}).get("table_id", "T1"):
            fails.add("profile", "table differs from identity")
        try:
            image = _decode_enc(fields.get("image", ""))
        except ValueError as exc:
            fails.add("profile", f"image field undecodable: {exc}")
        else:
            if image != (identity.get("profile") or {}).get("image"):
                fails.add("profile", "image differs from identity")
    mute = _records(parsed, "SD_MUTE")
    if len(mute) != 1 or mute[0][1].get("muted") != "1":
        fails.add("profile", "SD_MUTE muted != 1")
    capture = _records(parsed, "SD_CAPTURE")
    if len(capture) != 1:
        fails.add("profile", f"SD_CAPTURE count {len(capture)} != 1")
    else:
        fields = capture[0][1]
        if fields.get("source") != "fixture_owned_canvas":
            fails.add("profile", "capture source is not fixture_owned_canvas")
        if fields.get("base") != "transparent_alpha":
            fails.add("profile", "capture base is not transparent_alpha")
        if fields.get("canvas") != "1280x720":
            fails.add("profile", "capture canvas != 1280x720")
    ready = _records(parsed, "SD_READY")
    if len(ready) != 1:
        fails.add("profile", f"SD_READY count {len(ready)} != 1")
    else:
        fields = ready[0][1]
        if fields.get("ready") != "1" or fields.get("mode") != "profile":
            fails.add("profile", "SD_READY not ready/profile")
        if fields.get("muted") != "1":
            fails.add("profile", "SD_READY muted != 1")
        if request is not None and fields.get("run") != request.get("run"):
            fails.add("profile", "SD_READY run differs from run-request")
    clock = _records(parsed, "SD_CLOCK")
    if len(clock) != 1 or clock[0][1].get("stats") != "cumulative_delta":
        fails.add("profile", "SD_CLOCK stats != cumulative_delta")
    # Required ordering.
    def first(prefix: str) -> int:
        pos = _positions(parsed, prefix)
        return pos[0] if pos else 1 << 30
    order = [("SD_PROFILE_BEGIN", "SD_PROFILE_BEGIN"),
             ("SD_PR_PREFLIGHT", "SD_PR_PREFLIGHT"),
             ("SD_PR_CALIB", "SD_PR_CALIB"),
             ("SD_PR_SENTINEL", "SD_PR_SENTINEL"),
             ("SD_PR_PASS_BEGIN", "SD_PR_PASS_BEGIN")]
    positions = [first(prefix) for _, prefix in order]
    if positions != sorted(positions):
        fails.add("profile", "record order is not PROFILE_BEGIN<PREFLIGHT<CALIB<SENTINEL<PASS")
    if header.get("mode") != "profile":
        fails.add("result", f"mode {header.get('mode')!r} != profile")


def validate_profile(run: Path, identity: dict, baseline: dict, *,
                     strict: bool = True, synthetic: bool = False) -> dict:
    fails = Failures()
    info: dict = {"schema": "R011-validation-1", "run": str(run), "synthetic": bool(synthetic),
                  "strict": bool(strict), "device_pass": False, "complete": False,
                  "failures": [], "sentinel": {}, "passes": [], "shares": {}}
    result_path = run / "result.trace.txt"
    if not result_path.is_file():
        result_path = run / "result.trace.bmp"
    if not result_path.is_file():
        fails.add("result", "result.trace.txt/.bmp missing")
        info["ok"] = False
        info["failures"] = fails.items
        return info
    info["result"] = str(result_path)
    info["result_sha256"] = sha256_path(result_path)
    try:
        lines = decode_result(result_path)
    except (ValueError, OSError) as exc:
        fails.add("result", f"parse: {exc}")
        info["ok"] = False
        info["failures"] = fails.items
        return info
    info["lines"] = len(lines)
    _check_fail_markers(lines, fails, "result")

    parsed: list[tuple[int, str, dict | None]] = []
    for index, line in enumerate(lines):
        try:
            parsed.append((index, line, parse_fields(line)))
        except ValueError as exc:
            fails.add("result", f"line {index + 1}: {exc}")
            parsed.append((index, line, None))
    header = _one(lines, "SD_RESULT", fails)
    input_fields = _one(lines, "SD_INPUT", fails)
    platform = _platform(lines, header.get("schema", ""), fails, "result")
    if not str(header.get("schema", "")).startswith(RESULT_SCHEMA_PREFIX):
        fails.add("result", f"schema {header.get('schema')!r} is not R010-*")
    if header.get("mode") != "profile":
        fails.add("result", f"mode {header.get('mode')!r} != profile")
    if header.get("canvas") != "1280x720":
        fails.add("result", "canvas != 1280x720")
    request = _load_request(run)
    _identity_binding(header, input_fields, identity, request, fails, True)

    baseline_points = _baseline_points(baseline, fails)
    # Stash copy paths for sentinel comparison without trusting record paths.
    copy_dir = Path(str(baseline.get("copy_dir", "")))
    for point in baseline_points.values():
        point["_copy_path"] = str(copy_dir / str(point.get("file", "")))
        point["_copy_dir"] = str(copy_dir)
    _check_identity_profile(identity, baseline_points, fails)
    _check_profile_headers(parsed, header, request, identity, fails)
    _check_preflight_and_calibration(parsed, identity, info, fails)
    _check_sentinels(run, parsed, baseline_points, info, fails)
    _check_passes(parsed, info, fails)

    # Strict terminal / sticky failure / clean / console / process.
    eof_lines = [line for line in lines if line.startswith("SD_EOF ")]
    if len(eof_lines) != 1:
        fails.add("result", f"SD_EOF count {len(eof_lines)} != 1")
    elif lines[-1] != eof_lines[0]:
        fails.add("result", "SD_EOF is not the final line")
    else:
        try:
            eof = parse_fields(lines[-1])
        except ValueError as exc:
            fails.add("result", f"SD_EOF parse: {exc}")
        else:
            declared = _int(eof, "lines", fails, "result", minimum=1)
            if declared is not None and declared != len(lines):
                fails.add("result", f"SD_EOF lines {declared} != actual {len(lines)}")
    if any(line.startswith("SD_PARTIAL ") for line in lines):
        fails.add("result", "SD_PARTIAL is not a complete result")
    if result_path.suffix.lower() != ".txt":
        fails.add("result", "result is not the text trace format")
    checkpoint = _check_checkpoint(run, fails, strict)
    clean = _check_clean(lines, fails)
    if clean:
        screens = _int(clean, "screens", fails, "clean", minimum=0)
        if screens not in (None, 0):
            fails.add("clean", f"screens={screens} != 0")
    end = _check_end(lines, fails, "profile")
    expected_engine = (identity.get("native", {}).get("libkrkrz.so") or {}).get("sha256")
    process = _check_process(run, fails, strict, expected_engine)
    console = _check_console(run, fails, "profile", end, strict,
                             request=request, schema=header.get("schema", ""))

    content_ok = not fails.items
    complete = bool(strict and content_ok and result_path.suffix.lower() == ".txt"
                    and len(eof_lines) == 1 and lines[-1].startswith("SD_EOF ")
                    and checkpoint.get("final_stage") in ("exit", "finish_written")
                    and process.get("state") == "known"
                    and console.get("present") is True
                    and console.get("complete") is True
                    and request is not None)
    info["ok"] = content_ok
    info["content_ok"] = content_ok
    info["complete"] = complete
    info["failures"] = fails.items
    info["platform"] = platform
    info["request"] = request
    info["checkpoint"] = checkpoint
    info["process"] = process
    info["console"] = console
    info["summary"] = end
    info["clean"] = clean
    if complete and not synthetic and info["passes"]:
        wall = sum(p["wall_ms"] * 1_000_000 for p in info["passes"])
        render = sum(p["sum_render_ns"] for p in info["passes"])
        op = sum(p["op_total_ns"] for p in info["passes"])
        c = {key: sum(p["c"][key] for p in info["passes"]) for key in C_KEYS}
        info["shares"] = {
            "wall_ns": wall, "render_ns": render, "op_ns": op,
            "residual_ns": render - op,
            "R_share_of_render": op / render if render else None,
            "residual_share_of_render": (render - op) / render if render else None,
            "residual_label": "render - six native ops; includes TJS and untimed native, not pure TJS",
            "C_share_of_wall": (c["frameUpdateNs"] + c["frameShowNs"]) / wall if wall else None,
            "C_tex_share_of_wall": (c["texUpdateNs"] + c["texRenderNs"]) / wall if wall else None,
            "C_present_share_of_wall": c["showPresentNs"] / wall if wall else None,
            "frameUpdate_share_of_wall": c["frameUpdateNs"] / wall if wall else None,
            "frameShow_share_of_wall": c["frameShowNs"] / wall if wall else None,
            "per_pass_R_share": [p["op_total_ns"] / p["sum_render_ns"]
                                 for p in info["passes"] if p["sum_render_ns"]],
            "per_pass_C_share": [(p["c"]["frameUpdateNs"] + p["c"]["frameShowNs"])
                                 / (p["wall_ms"] * 1_000_000) for p in info["passes"] if p["wall_ms"]],
            "present_is_swap_wall_not_gpu": True,
            "stats_read_ns_total": sum(p["stats_read_ns"] for p in info["passes"]),
            "calibration_pair_ns": info.get("calibration", {}).get("tjs_pair_ns", -1),
            "estimated_emit_wrapper_upper_ns": sum(
                p["emit_calls"] * info.get("calibration", {}).get("tjs_pair_ns", 0)
                for p in info["passes"]),
        }
    else:
        info["shares_withheld"] = ("synthetic" if synthetic else
                                   ("incomplete_evidence" if not complete else "no_passes"))
    return info


def validate_apk(apk: Path, identity: dict, fails: Failures) -> dict:
    out = {"apk": str(apk), "device_pass": False}
    if not apk.is_file():
        fails.add("apk", f"missing {apk}")
        return out
    out["bytes"] = apk.stat().st_size
    out["sha256"] = sha256_path(apk)
    asset_root = identity.get("asset_root", "tsuki-shutterprof")
    prefix = f"assets/{asset_root}/"
    try:
        with zipfile.ZipFile(apk) as archive:
            names = archive.namelist()
            data_entry = prefix + "data.xp3"
            if data_entry not in names:
                fails.add("apk", "data.xp3 missing")
                return out
            data_bytes = archive.read(data_entry)
            out["data_xp3_sha256"] = sha256_bytes(data_bytes)
            if out["data_xp3_sha256"] != identity.get("data_xp3_sha256"):
                fails.add("apk", "data.xp3 SHA != identity")
            for name in ("libkrkrz.so", "libSDL3.so", "libc++_shared.so"):
                entry = "lib/arm64-v8a/" + name
                if entry not in names:
                    fails.add("apk", f"missing {entry}")
                    continue
                got = sha256_bytes(archive.read(entry))
                want = (identity.get("native", {}).get(name) or {}).get("sha256")
                out.setdefault("native", {})[name] = got
                if got != want:
                    fails.add("apk", f"{name} SHA != identity")
            identity_entry = prefix + "diag-identity.json"
            if identity_entry not in names:
                fails.add("apk", "embedded diag-identity.json missing")
            else:
                try:
                    embedded = json.loads(archive.read(identity_entry).decode("utf-8"))
                except (ValueError, UnicodeDecodeError) as exc:
                    fails.add("apk", f"embedded identity unreadable: {exc}")
                else:
                    for key in ("app_id", "version_code", "version_name", "build_id",
                                "data_xp3_sha256", "schema"):
                        if embedded.get(key) != identity.get(key):
                            fails.add("apk", f"embedded identity {key} differs")
                    if (embedded.get("native") or {}) != (identity.get("native") or {}):
                        fails.add("apk", "embedded identity native differs")
                    if (embedded.get("profile") or {}) != (identity.get("profile") or {}):
                        fails.add("apk", "embedded identity profile differs")
            fixture_sha = (identity.get("source") or {}).get("fixture_sha256")
            fixture_path = Path((identity.get("source") or {}).get("fixture", ""))
            if not fixture_path.is_file():
                fails.add("apk", "fixture source missing")
            elif sha256_path(fixture_path) != fixture_sha:
                fails.add("apk", "fixture source SHA != identity")
            else:
                try:
                    from xp3_reader import XP3Reader
                    inner = XP3Reader(data_bytes)
                    after = inner.read("AfterInit.tjs")
                    text = decode_text_bytes(after)
                except Exception as exc:  # noqa: BLE001
                    fails.add("apk", f"AfterInit.tjs unreadable: {exc}")
                else:
                    if fixture_path.read_text(encoding="utf-8") not in text:
                        fails.add("apk", "embedded AfterInit does not contain the fixture source")
    except (OSError, zipfile.BadZipFile) as exc:
        fails.add("apk", f"unreadable: {exc}")
    return out


# ---------------------------------------------------------------------- selftest
def _synthetic_frames(pass_no: int, count: int, *, step: int = 16) -> list[dict]:
    frames = []
    for i in range(count):
        tick = i * step
        anim = min(tick, 3000)
        frames.append(dict(
            pass_no=pass_no, n=i, tick=tick, anim=anim, gap=(0 if i == 0 else step),
            render_ns=1_000_000,
            ops={"quad": (100_000, 1, 100), "affine": (200_000, 1, 200),
                 "fill": (50_000, 1, 50), "resize": (10_000, 1, 10),
                 "copy": (0, 0, 0), "gamma": (0, 0, 0)},
            emit_ns=400_000, emit_calls=2, emit_quad_ns=150_000, emit_quad_calls=1,
            emit_op_ns=250_000, quad_op_ns=60_000, outside_op_ns=50_000,
            stats_read_ns=20, raster=2, pixels=100, paint_ops=0, resize=1,
            loads=0, shared=0, nodes=3, cache=1000, sounds=0, mem=-1))
    return frames


def _frame_line(frame: dict) -> str:
    ops = frame["ops"]
    op_sum = sum(v[0] for v in ops.values())
    emit_res = frame["emit_ns"] - frame["emit_op_ns"] - frame["quad_op_ns"]
    quad_res = frame["emit_quad_ns"] - frame["quad_op_ns"]
    outside_res = (frame["render_ns"] - frame["emit_ns"]) - frame["outside_op_ns"]
    text = (f"SD_PR_FRAME pass={frame['pass_no']} n={frame['n']} "
            f"anim_ms={frame['anim']} tick_ms={frame['tick']} gap_ms={frame['gap']} "
            f"render_ns={frame['render_ns']} ")
    for key in OP_KEYS:
        ns, calls, px = ops[key]
        text += f"{key}_ns={ns} {key}_calls={calls} {key}_px={px} "
    text += (f"op_sum_ns={op_sum} residual_ns={frame['render_ns'] - op_sum} "
             f"emit_ns={frame['emit_ns']} emit_calls={frame['emit_calls']} "
             f"emit_quad_ns={frame['emit_quad_ns']} emit_quad_calls={frame['emit_quad_calls']} "
             f"emit_residual_ns={emit_res} emit_quad_residual_ns={quad_res} "
             f"outside_residual_ns={outside_res} "
             f"emit_op_ns={frame['emit_op_ns']} quad_op_ns={frame['quad_op_ns']} "
             f"outside_op_ns={frame['outside_op_ns']} "
             f"depth=0 enabled=0 owner_thread=0 interval_errors=0 nested_skips=0 "
             f"thread_mismatch=0 begin_count=1 end_count=1 "
             f"emit_leave_delta={frame['emit_calls']} emit_enter_delta={frame['emit_calls']} "
             f"emit_depth=0 quad_depth=0 stats_read_ns={frame['stats_read_ns']} "
             f"raster={frame['raster']} pixels={frame['pixels']} paint_ops={frame['paint_ops']} "
             f"resize={frame['resize']} loads={frame['loads']} shared={frame['shared']} "
             f"planned=0 planned_counter=0 nodes={frame['nodes']} cache={frame['cache']} "
             f"sounds={frame['sounds']} mem={frame['mem']}")
    return text


def _pass_lines(pass_no: int, frames: list[dict]) -> list[str]:
    op_total = sum(sum(v[0] for v in frame["ops"].values()) for frame in frames)
    emit_op = sum(frame["emit_op_ns"] for frame in frames)
    quad_op = sum(frame["quad_op_ns"] for frame in frames)
    outside_op = sum(frame["outside_op_ns"] for frame in frames)
    sum_render = sum(frame["render_ns"] for frame in frames)
    max_render = max(frame["render_ns"] for frame in frames)
    skipped = sum(1 for a, b in zip(frames, frames[1:]) if b["anim"] - a["anim"] > 40)
    start_tick = frames[0]["tick"]
    last_tick = frames[-1]["tick"]
    end_tick = last_tick + 16
    wall = end_tick - start_tick
    lines = [
        f"SD_PR_PASS_BEGIN pass={pass_no} duration_ms=3000 target_hz=60 frame_gate_ms=16 "
        f"planned=0 probe_ops_supported=1 renderstats_detailed_supported=1",
    ]
    c = dict(texUpdateNs=200_000_000, texRenderNs=300_000_000, texBytes=100, texRects=2,
             texRenderFrames=len(frames), showClearNs=100_000_000, showTexNs=200_000_000,
             showOverlayNs=100_000_000, showPresentNs=300_000_000,
             frameUpdateNs=1_000_000_000, frameShowNs=800_000_000,
             frameDispatchNs=2_000_000_000, layerCmpWns=600_000_000,
             layerCmpNs=400_000_000, layerDrawNs=300_000_000,
             layerBefNs=50_000_000, layerAftNs=50_000_000)
    ctext = " ".join(f"c_{key}={value}" for key, value in c.items())
    lines.append(
        f"SD_PR_PASS pass={pass_no} frames={len(frames)} duration_ms=3000 target_hz=60 "
        f"frame_gate_ms=16 wall_ms={wall} sum_render_ns={sum_render} max_render_ns={max_render} "
        f"first_anim_ms=0 last_anim_ms=3000 skipped_gt40ms={skipped} "
        f"start_tick={start_tick} last_render_tick={last_tick} end_tick={end_tick} "
        f"drain_ticks={end_tick - last_tick} c_tail_advance=1 c_tail_wait_ticks=1 "
        f"c_tail_max_ticks={TAIL_MAX_TICKS} c_tail_start_tick={last_tick} "
        f"c_tail_show_delta_ns=16000000 c_tail_show_children_delta_ns=16000000 "
        f"c_valid=1 c_renders={len(frames)} c_interval=pass_accumulated_not_per_present {ctext} "
        f"op_quad_ns={sum(f['ops']['quad'][0] for f in frames)} "
        f"op_affine_ns={sum(f['ops']['affine'][0] for f in frames)} "
        f"op_fill_ns={sum(f['ops']['fill'][0] for f in frames)} "
        f"op_resize_ns={sum(f['ops']['resize'][0] for f in frames)} "
        f"op_copy_ns=0 op_gamma_ns=0 op_emit_ns={emit_op} "
        f"op_quad_attrib_ns={quad_op} op_outside_ns={outside_op} "
        f"probe_clock_pair_ns=90 probe_clock_pair_total_ns=900000 "
        f"depth=0 enabled=0 interval_errors=0 nested_skips=0 thread_mismatch=0 "
        f"emit_depth=0 quad_depth=0 emit_depth_errors=0 "
        f"raster={sum(f['raster'] for f in frames)} pixels={sum(f['pixels'] for f in frames)} "
        f"paint_ops=0 resize={sum(f['resize'] for f in frames)} loads=0 shared=0 planned=0 "
        f"planned_counter=0 cache0=1000 cache1=1000 nodes=3 sounds=0 memory0=-1 memory1=-1 muted=1")
    lines.append(f"SD_PR_ROWS pass={pass_no} count={len(frames)}")
    lines.extend(_frame_line(frame) for frame in frames)
    return lines


def _console_text(run_id: str) -> str:
    return "\n".join([
        f"11-26 16:00:00.000  1234  1234 I SDL     : SD_BOOT mode=profile run={run_id} base=selftest",
        "11-26 16:00:00.001  1234  1234 I SDL     : engine initialized",
        f"11-26 16:00:00.002  1234  1234 I SDL     : SD_RUN_BEGIN mode=profile run={run_id}",
        "11-26 16:00:03.100  1234  1234 I SDL     : SD_CLEAN ok=1 errors=none planned=0 owners=0 temps=0 singles=0 screens=0 muted=1",
        "11-26 16:00:03.101  1234  1234 I SDL     : SD_END ok=1 mode=profile failed=0 error=none",
    ]) + "\n"


def write_synthetic_run(root: Path, identity: dict, baseline: dict,
                        mutate: str = "", *, missing_console: bool = False,
                        missing_request: bool = False, frames_count: int = 189,
                        sentinel_mutation: str = "") -> Path:
    run = root / "run"
    (run / "frames").mkdir(parents=True)
    points = {point["label"]: point for point in baseline["points"]}
    for label in ("t0", "t500"):
        point = points[label]
        src = Path(baseline["copy_dir"]) / point["file"]
        for phase in ("off", "on"):
            shutil.copy2(src, run / "frames" / f"sentinel_{phase}_{label}.png")
    if sentinel_mutation:
        target = run / "frames" / "sentinel_off_t0.png"
        image = load_rgba(target).copy()
        y, x = 0, 0
        if sentinel_mutation == "r_plus1":
            image[y, x, 0] = (int(image[y, x, 0]) + 1) % 256
        elif sentinel_mutation == "alpha_plus1":
            image[y, x, 3] = (int(image[y, x, 3]) + 1) % 256
        else:
            raise ValueError(sentinel_mutation)
        from PIL import Image
        Image.fromarray(image, "RGBA").save(target)
    run_id = "selftest"
    lines = [
        f"SD_RESULT schema={identity['schema']} mode=profile run={run_id} "
        f"app={identity['app_id']} version={identity['version_name']} "
        f"version_code={identity['version_code']} build={identity['build_id']} "
        f"canvas=1280x720 abi=arm64-v8a",
        f"SD_INPUT fixture_sha256={identity['source']['fixture_sha256']} "
        f"production_sha256={identity['source']['production_sha256']} "
        f"runtime_production_sha256={identity['source']['runtime_production_sha256']} "
        f"engine_sha256={identity['native']['libkrkrz.so']['sha256']} "
        f"data_xp3_sha256={identity['data_xp3_sha256']} "
        f"table_T1={identity['tables']['T1']['sha256']} table_T2={identity['tables']['T2']['sha256']} "
        f"image_a={identity['images']['A']['sha256']} image_b={identity['images']['B']['sha256']}",
        "SD_CLOCK tick_ms=1 timer=continuous stats=cumulative_delta file=array_save_text",
        "SD_PLATFORM platform=android openGLES=196608 os_enc=" + _encode_enc("Linux 6.1.0-android14") +
        " os_len=21 processors=8 exe_bits=64",
        "SD_MUTE muted=1 decode=unchanged",
        "SD_CAPTURE schema=R007-capture-1 source=fixture_owned_canvas pairs_per_callback=1 "
        "canvas=1280x720 progress_layer_excluded=1 base=transparent_alpha",
        f"SD_READY ready=1 mode=profile run={run_id} key={_encode_enc(identity['profile']['image'])} "
        f"muted=1 sysbuttons_inited=1 kag_stable=1 kag_click_waiting=0 modal={_encode_enc('undef')} "
        f"transitions_time=-1 ready_frames=3 ready_forced=0",
        f"SD_PROFILE_BEGIN schema=R010-profile-1 passes=2 duration_ms=3000 table=T1 "
        f"image={_encode_enc(identity['profile']['image'])} planned=0 capture=none",
        "SD_PR_PREFLIGHT noassign=1 begin_enabled=1 begin_depth=1 end_enabled=0 end_depth=0 "
        "begin_delta=1 end_delta=1 interval_errors=0",
        "SD_PR_CALIB pairs=2000 tjs_pair_total_ns=240000 tjs_pair_ns=120 stats_read_ns=4500 "
        "probe_clock_pair_ns=90 probe_clock_pair_total_ns=900000 probe_clock_pair_loops=10000 "
        "probe_clock_pair_consistent=1 probe_ops_supported=1 renderstats_detailed_supported=1",
    ]
    for label in ("t0", "t500"):
        point = points[label]
        for phase in ("off", "on"):
            lines.append(
                f"SD_PR_SENTINEL phase={phase} point={label} index={point['index']} "
                f"time_ms={point['time_ms']} fmt=png file=frames/sentinel_{phase}_{label}.png "
                f"w=1280 h=720 baseline_sha256={point['sha256']} "
                f"baseline_source={_encode_enc(point['source'])} "
                f"render_ns={-1 if phase == 'off' else 1000}")
    for pass_no in (1, 2):
        frames = _synthetic_frames(pass_no, frames_count)
        lines.extend(_pass_lines(pass_no, frames))
    lines.extend([
        "SD_PR_DONE passes=2 expected=2",
        "SD_CLEAN ok=1 errors=none planned=0 owners=0 temps=0 singles=0 screens=0 muted=1",
        "SD_END ok=1 mode=profile failed=0 error=none",
    ])
    lines.append(f"SD_EOF schema=R007-result-1 lines={len(lines) + 1}")
    if mutate == "late_sd_fail":
        lines.insert(len(lines) - 1, "SD_FAIL late_after_profile")
    elif mutate == "duplicate_pass_1":
        # Remove the whole pass-2 block and duplicate pass-1's summary row.
        out = []
        skipping = False
        for line in lines:
            if line.startswith("SD_PR_PASS_BEGIN pass=2"):
                skipping = True
                continue
            if skipping:
                if line.startswith("SD_PR_ROWS pass=2"):
                    skipping = False
                continue
            out.append(line)
        idx = next(i for i, line in enumerate(out) if line.startswith("SD_PR_PASS pass=1"))
        out.insert(idx + 1, out[idx])
        lines = out
        lines[-1] = f"SD_EOF schema=R007-result-1 lines={len(lines)}"
    elif mutate == "frozen_anim":
        lines = [re.sub(r"anim_ms=\d+", "anim_ms=0", line)
                 if line.startswith("SD_PR_FRAME") else line for line in lines]
    elif mutate == "missing_eof":
        lines = lines[:-1]
    elif mutate == "mode_benchmark":
        lines = [line.replace("mode=profile", "mode=benchmark") for line in lines]
    elif mutate == "duplicate_planned":
        lines = [line + " planned=1 planned=0"
                 if line.startswith("SD_PR_FRAME pass=1 n=0") else line for line in lines]
    if mutate == "fake_3s":
        # Two frames per pass, 16 ms apart, wall 32 ms, but still claiming 3 s.
        rebuilt = lines[:10]  # through calibration (10 header records)
        for label in ("t0", "t500"):
            point = points[label]
            for phase in ("off", "on"):
                rebuilt.append(
                    f"SD_PR_SENTINEL phase={phase} point={label} index={point['index']} "
                    f"time_ms={point['time_ms']} fmt=png file=frames/sentinel_{phase}_{label}.png "
                    f"w=1280 h=720 baseline_sha256={point['sha256']} "
                    f"baseline_source={_encode_enc(point['source'])} "
                    f"render_ns={-1 if phase == 'off' else 1000}")
        for pass_no in (1, 2):
            frames = _synthetic_frames(pass_no, 2)
            rebuilt.extend(_pass_lines(pass_no, frames))
        rebuilt.extend([
            "SD_PR_DONE passes=2 expected=2",
            "SD_CLEAN ok=1 errors=none planned=0 owners=0 temps=0 singles=0 screens=0 muted=1",
            "SD_END ok=1 mode=profile failed=0 error=none",
        ])
        rebuilt.append(f"SD_EOF schema=R007-result-1 lines={len(rebuilt) + 1}")
        lines = rebuilt
    (run / "result.trace.txt").write_bytes(b"\xff\xfe" + ("\n".join(lines) + "\n").encode("utf-16-le"))
    # Progress checkpoint.
    progress = [
        "SD_CKPT_HEADER schema=R007-progress-1 run=selftest mode=profile",
        "SD_CKPT seq=1 stage=probe_preflight mode=profile run=selftest ticks=1 done=0 total=378",
        "SD_CKPT seq=2 stage=finish_written mode=profile run=selftest ticks=3100 done=378 total=378",
    ]
    progress.append(f"SD_CKPT_EOF lines={len(progress) + 1}")
    (run / "progress.txt").write_bytes(b"\xff\xfe" + ("\n".join(progress) + "\n").encode("utf-16-le"))
    # Run request.
    request = {
        "schema": "R010-run-request-1", "mode": "profile", "run": "selftest",
        "app_id": identity["app_id"], "version_code": identity["version_code"],
        "version_name": identity["version_name"], "identity_build": identity["build_id"],
        "data_xp3_sha256": identity["data_xp3_sha256"],
        "fixture_sha256": identity["source"]["fixture_sha256"], "pid": 1234,
        "uid": 10000, "canvas": "1280x720",
    }
    if not missing_request:
        (run / "run-request.json").write_text(json.dumps(request, indent=2), encoding="utf-8")
    (run / "process.json").write_text(json.dumps({
        "schema": "R010-device-process-1", "exit_code": 0, "timed_out": False,
        "engine_sha256": identity["native"]["libkrkrz.so"]["sha256"],
    }, indent=2), encoding="utf-8")
    console_path = run / "console.logcat.txt"
    text = _console_text("selftest")
    if missing_console:
        if console_path.exists():
            console_path.unlink()
    else:
        console_path.write_text(text, encoding="utf-8")
        raw = console_path.read_bytes()
        (run / "console-source.json").write_text(json.dumps({
            "schema": "R010-console-source-1", "run": "selftest", "mode": "profile",
            "platform": "android", "found": True, "complete": True,
            "engine_file_logging": {"supported": False, "reason": "Android file logging stubbed"},
            "file_search": [{"path": str(console_path), "exists": True}],
            "capture": {
                "kind": "android_logcat", "method": "logcat -d -v threadtime",
                "command": "/system/bin/logcat -d -v threadtime", "pid": 1234, "uid": 10000,
                "path": str(console_path), "bytes": len(raw), "sha256": sha256_bytes(raw),
                "lines": len(text.splitlines()), "engine_tag_lines": len(text.splitlines()),
                "has_engine_tag": True, "non_sd_engine_lines": 1,
                "has_non_sd_engine_line": True, "sd_end_count": 1, "sd_clean_count": 1,
                "has_sd_end": True, "has_sd_clean": True, "truncated": False, "complete": True,
            },
        }, indent=2), encoding="utf-8")
    return run


def _selftest_dir() -> Path:
    base = Path("D:/Projects/tsuki-otome/.local")
    base.mkdir(parents=True, exist_ok=True)
    stamp = time.strftime("%Y%m%d-%H%M%S")
    path = base / f"r011-selftest-{stamp}-{os.getpid()}"
    path.mkdir()
    (path / "marker.json").write_text(json.dumps({
        "schema": "R011-selftest-marker-1", "created": stamp, "pid": os.getpid(),
    }), encoding="utf-8")
    # Bounded cleanup: only sibling r011-selftest-* dirs with our marker, keep two.
    siblings = []
    for child in base.glob("r011-selftest-*"):
        try:
            resolved = child.resolve()
            if resolved.parent != base.resolve() or not resolved.name.startswith("r011-selftest-"):
                continue
            if (resolved / "marker.json").is_file() and resolved != path.resolve():
                siblings.append(resolved)
        except OSError:
            continue
    siblings.sort(key=lambda item: item.stat().st_mtime, reverse=True)
    for old in siblings[1:]:
        if old.parent == base.resolve():
            shutil.rmtree(old, ignore_errors=True)
    return path


def run_selftest(baseline_path: Path) -> int:
    baseline = json.loads(baseline_path.read_text(encoding="utf-8"))
    identity = {
        "schema": "R010-diagnostic-1", "app_id": "org.tsukiotome.shutterprof",
        "asset_root": "tsuki-shutterprof", "version_name": "R011-0.1",
        "version_code": 5007, "build_id": "R011-SELFTEST", "canvas": "1280x720",
        "abi": "arm64-v8a",
        "source": {
            "fixture": str(AUDIT / "android/probe/shutter_android_fixture.tjs"),
            "fixture_sha256": "1" * 64,
            "production_sha256": PRODUCTION_SHA,
            "runtime_production_sha256": "2" * 64,
            "production_default_planned": False,
        },
        "data_xp3_sha256": "3" * 64, "data_xp3_bytes": 1234, "data_xp3_file_count": 7,
        "tables": {"T1": {"sha256": "4" * 64}, "T2": {"sha256": "5" * 64}},
        "images": {"A": {"sha256": "6" * 64}, "B": {"sha256": "7" * 64}},
        "native": {name: {"sha256": "8" * 64}
                   for name in ("libkrkrz.so", "libSDL3.so", "libc++_shared.so")},
        "expected_media": ["system/qlie_abmp.ks"],
        "profile": {
            "schema": PROFILE_SCHEMA, "duration_ms": 3000, "passes": 2,
            "table_id": "T1", "image": "dpng_fixed/data2/画像/bg/ec01.png",
            "calibration_pairs": 2000, "sentinel_points": baseline["points"],
            "planned_enabled": False, "capture": "none", "overlay": False,
        },
    }
    root = _selftest_dir()
    cases = {
        "positive_complete": ({}, True, True),
        "late_sd_fail": ({"mutate": "late_sd_fail"}, False, False),
        "duplicate_pass_1": ({"mutate": "duplicate_pass_1"}, False, False),
        "frozen_anim": ({"mutate": "frozen_anim"}, False, False),
        "missing_eof": ({"mutate": "missing_eof"}, False, False),
        "mode_benchmark": ({"mutate": "mode_benchmark"}, False, False),
        "duplicate_planned": ({"mutate": "duplicate_planned"}, False, False),
        "fake_3s": ({"mutate": "fake_3s"}, False, False),
        "sentinel_r_plus1": ({"sentinel_mutation": "r_plus1"}, False, False),
        "sentinel_alpha_plus1": ({"sentinel_mutation": "alpha_plus1"}, False, False),
        "missing_console": ({"missing_console": True}, False, False),
        "missing_request": ({"missing_request": True}, False, False),
    }
    checks = {}
    for name, (opts, expect_ok, expect_complete) in cases.items():
        case_root = root / name
        case_root.mkdir()
        run = write_synthetic_run(case_root, identity, baseline, **opts)
        result = validate_profile(run, identity, baseline, strict=True, synthetic=True)
        good = (bool(result["ok"]) == expect_ok and
                bool(result["complete"]) == expect_complete)
        checks[name] = {
            "expect_ok": expect_ok, "expect_complete": expect_complete,
            "ok": result["ok"], "complete": result["complete"],
            "failures": result["failures"], "pass": good,
        }
    ok = all(value["pass"] for value in checks.values())
    summary = {"schema": "R011-selftest-1", "ok": ok, "root": str(root),
               "cases": checks}
    (root / "selftest.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2),
                                       encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))
    return 0 if ok else 1


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", default="")
    parser.add_argument("--identity", default="")
    parser.add_argument("--baseline", default=str(DEFAULT_BASELINE))
    parser.add_argument("--apk", default="")
    parser.add_argument("--json-out", default="")
    parser.add_argument("--selftest", action="store_true")
    parser.add_argument("--synthetic", action="store_true")
    args = parser.parse_args()
    if args.selftest:
        return run_selftest(Path(args.baseline))
    if not args.run or not args.identity:
        parser.error("--run and --identity are required unless --selftest")
    identity = json.loads(Path(args.identity).read_text(encoding="utf-8"))
    baseline = json.loads(Path(args.baseline).read_text(encoding="utf-8"))
    fails = Failures()
    info = validate_profile(Path(args.run), identity, baseline,
                            strict=True, synthetic=args.synthetic)
    fails.extend(info["failures"])
    if args.apk:
        info["apk"] = validate_apk(Path(args.apk), identity, fails)
        info["ok"] = not fails.items
        info["failures"] = fails.items
        info["complete"] = bool(info["complete"] and info["ok"])
    text = json.dumps(info, ensure_ascii=False, indent=2)
    if args.json_out:
        Path(args.json_out).write_text(text, encoding="utf-8")
    print(text)
    return 0 if info["ok"] else 1


if __name__ == "__main__":
    raise SystemExit(main())