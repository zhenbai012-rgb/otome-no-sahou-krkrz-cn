#!/usr/bin/env python3
"""R010: validate the isolated shutter profile protocol and its negative cases.

This is not a general test framework. It understands only the R010 result
records produced by android/probe/shutter_android_fixture.tjs and checks:

  * the two accepted R007 RGBA sentinels (OFF, ON) against the baseline;
  * per-frame arithmetic: render >= six native ops, emit >= emitQuad,
    op attribution sums to the op total, and no negative residual;
  * per-pass C counters with the R009 parent/child tree, c_valid/drain markers;
  * APK/identity package, version, native and data hashes.

`--selftest` builds a synthetic positive run and focused negative mutations.
It proves the validator, not Android performance or native correctness.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import sys
import tempfile
import zipfile
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
DEFAULT_BASELINE = AUDIT / "android/probe/R010-baseline.json"
PROFILE_SCHEMA = "R010-profile-1"
RESULT_SCHEMA_PREFIX = "R010-"
C_KEYS = ["texUpdateNs", "texRenderNs", "texBytes", "texRects", "texRenderFrames",
          "showClearNs", "showTexNs", "showOverlayNs", "showPresentNs",
          "frameUpdateNs", "frameShowNs", "frameDispatchNs",
          "layerCmpWns", "layerCmpNs", "layerDrawNs", "layerBefNs", "layerAftNs"]
OP_KEYS = ["quad", "affine", "fill", "resize", "copy", "gamma"]


def sha256_path(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(4 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def decode_text(raw: bytes) -> str:
    if raw.startswith(b"\xff\xfe"):
        return raw[2:].decode("utf-16-le", errors="replace")
    if raw.startswith(b"\xfe\xff"):
        return raw[2:].decode("utf-16-be", errors="replace")
    if raw.startswith(b"\xef\xbb\xbf"):
        return raw[3:].decode("utf-8", errors="replace")
    return raw.decode("utf-8", errors="replace")


def read_result(path: Path) -> list[str]:
    return decode_text(path.read_bytes()).splitlines()


def parse_kv(line: str) -> dict:
    out = {}
    for token in line.split():
        if "=" in token:
            k, v = token.split("=", 1)
            out[k] = v
    return out


def to_int(value, default=-1) -> int:
    try:
        return int(value)
    except (TypeError, ValueError):
        return default


class Failures:
    def __init__(self):
        self.items: list[str] = []

    def add(self, code: str, detail: str = ""):
        text = code if not detail else f"{code}:{detail}"
        if text not in self.items:
            self.items.append(text)

    def extend(self, other: "Failures"):
        for item in other.items:
            if item not in self.items:
                self.items.append(item)


def compare_rgba(new_path: Path, base_path: Path) -> dict:
    from PIL import Image
    a = Image.open(new_path).convert("RGBA")
    b = Image.open(base_path).convert("RGBA")
    if a.size != b.size:
        return {"size_match": False, "a": a.size, "b": b.size}
    ba, bb = a.tobytes(), b.tobytes()
    max_diff = 0
    changed = 0
    min_x, min_y, max_x, max_y = a.size[0], a.size[1], -1, -1
    w = a.size[0]
    for i in range(0, len(ba), 4):
        d = max(abs(ba[i] - bb[i]), abs(ba[i + 1] - bb[i + 1]),
                abs(ba[i + 2] - bb[i + 2]), abs(ba[i + 3] - bb[i + 3]))
        if d:
            changed += 1
            if d > max_diff:
                max_diff = d
            x = (i // 4) % w
            y = (i // 4) // w
            min_x = min(min_x, x); max_x = max(max_x, x)
            min_y = min(min_y, y); max_y = max(max_y, y)
    return {"size_match": True, "width": a.size[0], "height": a.size[1],
            "rgba_equal": changed == 0, "changed_pixels": changed,
            "max_channel_difference": max_diff,
            "changed_bbox": None if changed == 0 else [min_x, min_y, max_x, max_y],
            "new_rgba_sha256": hashlib.sha256(ba).hexdigest(),
            "baseline_rgba_sha256": hashlib.sha256(bb).hexdigest(),
            "new_png_sha256": sha256_path(new_path),
            "baseline_png_sha256": sha256_path(base_path)}


def check_frame(line: str, prev: dict | None, fails: Failures) -> tuple[dict | None, dict | None]:
    f = parse_kv(line)
    required = ["pass", "n", "render_ns", "op_sum_ns", "residual_ns",
                "emit_ns", "emit_quad_ns", "emit_residual_ns", "emit_quad_residual_ns",
                "outside_residual_ns", "emit_op_ns", "quad_op_ns", "outside_op_ns",
                "depth", "enabled", "interval_errors", "nested_skips", "thread_mismatch",
                "begin_count", "end_count", "planned"]
    if any(k not in f for k in required):
        fails.add("frame_missing_field", ",".join(k for k in required if k not in f))
        return None, None
    try:
        vals = {k: int(f[k]) for k in required if k not in ("pass",)}
    except ValueError as exc:
        fails.add("frame_non_integer", str(exc))
        return None, None
    ops = {}
    for key in OP_KEYS:
        ns = to_int(f.get(key + "_ns"), None)
        calls = to_int(f.get(key + "_calls"), None)
        px = to_int(f.get(key + "_px"), None)
        if ns is None or calls is None or px is None:
            fails.add("frame_missing_op", key)
            return None, None
        if ns < 0 or calls < 0 or px < 0:
            fails.add("frame_negative_op", key)
        ops[key] = {"ns": ns, "calls": calls, "pixels": px}
    op_sum = sum(v["ns"] for v in ops.values())
    if vals["render_ns"] <= 0:
        fails.add("frame_nonpositive_render_ns", f"{f['pass']}/{f['n']}")
    if vals["op_sum_ns"] != op_sum:
        fails.add("frame_op_sum_mismatch", f"{f['pass']}/{f['n']}")
    if vals["residual_ns"] != vals["render_ns"] - op_sum:
        fails.add("frame_residual_mismatch", f"{f['pass']}/{f['n']}")
    if vals["residual_ns"] < 0:
        fails.add("frame_negative_residual", f"{f['pass']}/{f['n']}")
    if vals["op_sum_ns"] > vals["render_ns"]:
        fails.add("frame_ops_exceed_render", f"{f['pass']}/{f['n']}")
    if vals["emit_ns"] < 0 or vals["emit_quad_ns"] < 0:
        fails.add("frame_negative_emit", f"{f['pass']}/{f['n']}")
    if vals["emit_quad_ns"] > vals["emit_ns"]:
        fails.add("frame_quad_exceeds_emit", f"{f['pass']}/{f['n']}")
    if vals["emit_ns"] > vals["render_ns"]:
        fails.add("frame_emit_exceeds_render", f"{f['pass']}/{f['n']}")
    if vals["emit_residual_ns"] != vals["emit_ns"] - vals["emit_op_ns"] - vals["quad_op_ns"]:
        fails.add("frame_emit_residual_mismatch", f"{f['pass']}/{f['n']}")
    if vals["emit_residual_ns"] < 0:
        fails.add("frame_negative_emit_residual", f"{f['pass']}/{f['n']}")
    if vals["emit_quad_residual_ns"] != vals["emit_quad_ns"] - vals["quad_op_ns"]:
        fails.add("frame_quad_residual_mismatch", f"{f['pass']}/{f['n']}")
    if vals["emit_quad_residual_ns"] < 0:
        fails.add("frame_negative_quad_residual", f"{f['pass']}/{f['n']}")
    if vals["outside_residual_ns"] != (vals["render_ns"] - vals["emit_ns"]) - vals["outside_op_ns"]:
        fails.add("frame_outside_residual_mismatch", f"{f['pass']}/{f['n']}")
    if vals["outside_residual_ns"] < 0:
        fails.add("frame_negative_outside_residual", f"{f['pass']}/{f['n']}")
    if vals["emit_op_ns"] + vals["quad_op_ns"] + vals["outside_op_ns"] != op_sum:
        fails.add("frame_op_attribution_mismatch", f"{f['pass']}/{f['n']}")
    if vals["depth"] != 0 or vals["enabled"] != 0:
        fails.add("frame_probe_not_closed", f"{f['pass']}/{f['n']}")
    if vals["interval_errors"] != 0:
        fails.add("frame_interval_error", f"{f['pass']}/{f['n']}")
    if vals["nested_skips"] != 0:
        fails.add("frame_nested_skips", f"{f['pass']}/{f['n']}")
    if vals["thread_mismatch"] != 0:
        fails.add("frame_thread_mismatch", f"{f['pass']}/{f['n']}")
    if vals["begin_count"] != 1 or vals["end_count"] != 1:
        fails.add("frame_interval_count", f"{f['pass']}/{f['n']}")
    if vals["planned"] != 0:
        fails.add("frame_planned_enabled", f"{f['pass']}/{f['n']}")
    frame = {"pass": to_int(f["pass"]), "n": to_int(f["n"]), "anim_ms": to_int(f.get("anim_ms")),
             "render_ns": vals["render_ns"], "op_sum_ns": op_sum,
             "residual_ns": vals["residual_ns"], "emit_ns": vals["emit_ns"],
             "emit_quad_ns": vals["emit_quad_ns"], "emit_calls": to_int(f.get("emit_calls")),
             "emit_quad_calls": to_int(f.get("emit_quad_calls")),
             "emit_op_ns": vals["emit_op_ns"], "quad_op_ns": vals["quad_op_ns"],
             "outside_op_ns": vals["outside_op_ns"], "ops": ops,
             "stats_read_ns": to_int(f.get("stats_read_ns")),
             "raster": to_int(f.get("raster")), "pixels": to_int(f.get("pixels")),
             "nodes": to_int(f.get("nodes")), "planned": vals["planned"]}
    return frame, vals


def check_pass(line: str, frames: list[dict], fails: Failures) -> dict | None:
    p = parse_kv(line)
    required = ["pass", "frames", "duration_ms", "wall_ms", "sum_render_ns",
                "c_valid", "c_renders", "drain_ticks", "depth", "enabled",
                "interval_errors", "nested_skips", "thread_mismatch",
                "emit_depth", "quad_depth", "emit_depth_errors", "planned",
                "planned_counter"] + ["c_" + k for k in C_KEYS]
    if any(k not in p for k in required):
        fails.add("pass_missing_field", ",".join(k for k in required if k not in p))
        return None
    if to_int(p["c_valid"]) != 1:
        fails.add("pass_c_invalid", p["pass"])
    if to_int(p["c_renders"]) != to_int(p["frames"]):
        fails.add("pass_c_render_count", p["pass"])
    if to_int(p["drain_ticks"]) < 1:
        fails.add("pass_no_drain", p["pass"])
    if int(p["frames"]) <= 0:
        fails.add("pass_no_frames", p["pass"])
    if to_int(p["duration_ms"]) != 3000:
        fails.add("pass_duration", p["pass"])
    for key in ("depth", "enabled", "interval_errors", "nested_skips",
                "thread_mismatch", "emit_depth", "quad_depth", "emit_depth_errors"):
        if to_int(p[key]) != 0:
            fails.add("pass_" + key, p["pass"])
    if to_int(p["planned"]) != 0 or to_int(p["planned_counter"]) != 0:
        fails.add("pass_planned", p["pass"])
    if p.get("op_unsupported") == "1" or p.get("c_unsupported") == "1":
        fails.add("pass_unsupported_zero", p["pass"])
    c = {k: to_int(p["c_" + k]) for k in C_KEYS}
    if any(v < 0 for v in c.values()):
        fails.add("pass_negative_c", p["pass"])
    if c["frameUpdateNs"] + c["frameShowNs"] > 0 and c["frameUpdateNs"] < c["layerCmpWns"] - 1000:
        fails.add("pass_frameUpdate_lt_layerCmpW", p["pass"])
    if c["layerCmpWns"] < c["texUpdateNs"] + c["texRenderNs"] - 1000:
        fails.add("pass_layerCmpW_lt_tex", p["pass"])
    show_sum = c["showClearNs"] + c["showTexNs"] + c["showOverlayNs"] + c["showPresentNs"]
    if show_sum > c["frameShowNs"] + 1000:
        fails.add("pass_show_children_exceed_parent", p["pass"])
    if c["frameUpdateNs"] + c["frameShowNs"] > to_int(p["wall_ms"]) * 1_000_000:
        fails.add("pass_c_exceeds_wall", p["pass"])
    sum_render = sum(f["render_ns"] for f in frames)
    if sum_render <= 0 or to_int(p["sum_render_ns"]) != sum_render:
        fails.add("pass_sum_render_mismatch", p["pass"])
    op_total = sum(f["op_sum_ns"] for f in frames)
    if op_total > sum_render:
        fails.add("pass_ops_exceed_render", p["pass"])
    for key, val in (("op_quad_ns", "quad"), ("op_affine_ns", "affine"),
                     ("op_fill_ns", "fill"), ("op_resize_ns", "resize"),
                     ("op_copy_ns", "copy"), ("op_gamma_ns", "gamma")):
        if to_int(p.get(key)) != sum(f["ops"][val]["ns"] for f in frames):
            fails.add("pass_op_total_mismatch", key)
    if to_int(p.get("op_emit_ns")) + to_int(p.get("op_quad_attrib_ns")) + to_int(p.get("op_outside_ns")) != op_total:
        fails.add("pass_op_attribution_mismatch", p["pass"])
    return {"pass": to_int(p["pass"]), "frames": to_int(p["frames"]),
            "duration_ms": to_int(p["duration_ms"]), "wall_ns": to_int(p["wall_ms"]) * 1_000_000,
            "sum_render_ns": sum_render, "op_total_ns": op_total,
            "residual_ns": sum_render - op_total,
            "emit_ns": sum(f["emit_ns"] for f in frames),
            "emit_quad_ns": sum(f["emit_quad_ns"] for f in frames),
            "emit_calls": sum(f["emit_calls"] for f in frames),
            "stats_read_ns": sum(f["stats_read_ns"] for f in frames),
            "emit_op_ns": to_int(p.get("op_emit_ns")),
            "quad_op_ns": to_int(p.get("op_quad_attrib_ns")),
            "outside_op_ns": to_int(p.get("op_outside_ns")),
            "clock_pair_ns": to_int(p.get("probe_clock_pair_ns")),
            "clock_pair_total_ns": to_int(p.get("probe_clock_pair_total_ns")),
            "c": c, "c_valid": to_int(p["c_valid"]),
            "drain_ticks": to_int(p["drain_ticks"])}


def validate_profile(run: Path, identity: dict, baseline: dict) -> dict:
    fails = Failures()
    result_path = run / "result.trace.txt"
    if not result_path.is_file():
        result_path = run / "result.trace.bmp"
    if not result_path.is_file():
        return {"ok": False, "failures": ["result_missing"], "schema": "R010-validation-1"}
    lines = read_result(result_path)
    info = {"schema": "R010-validation-1", "result": str(result_path),
            "result_sha256": sha256_path(result_path), "lines": len(lines),
            "failures": [], "sentinel": {}, "passes": [], "shares": {}}

    header = next((l for l in lines if l.startswith("SD_RESULT ")), "")
    hp = parse_kv(header)
    if not header or not hp.get("schema", "").startswith(RESULT_SCHEMA_PREFIX):
        fails.add("result_schema")
    if hp.get("app") != identity.get("app_id"):
        fails.add("result_app_mismatch")
    if hp.get("version") != identity.get("version_name"):
        fails.add("result_version_mismatch")
    if to_int(hp.get("version_code")) != to_int(identity.get("version_code")):
        fails.add("result_version_code_mismatch")
    if hp.get("build") != identity.get("build_id"):
        fails.add("result_build_mismatch")

    prof = identity.get("profile") or {}
    if prof.get("schema") != PROFILE_SCHEMA or to_int(prof.get("passes")) != 2 or to_int(prof.get("duration_ms")) != 3000:
        fails.add("identity_profile_contract")
    if prof.get("planned_enabled") is not False or prof.get("capture") != "none" or prof.get("overlay") is not False:
        fails.add("identity_profile_planned_or_capture")

    # Sentinels: exactly four references (off/on for both accepted points).
    baseline_points = {p["label"]: p for p in baseline.get("points", [])}
    sent = {}
    for line in lines:
        if not line.startswith("SD_PR_SENTINEL "):
            continue
        s = parse_kv(line)
        key = (s.get("phase"), s.get("point"))
        if key in sent:
            fails.add("sentinel_duplicate", str(key))
        sent[key] = s
    if len(sent) != 4:
        fails.add("sentinel_count", str(len(sent)))
    baseline_dir = Path(baseline.get("copy_dir", ""))
    for (phase, label), s in sorted(sent.items(), key=lambda kv: str(kv[0])):
        if phase not in ("off", "on") or label not in baseline_points:
            fails.add("sentinel_unknown", f"{phase}/{label}")
            continue
        rel = s.get("file", "")
        new_path = run / rel
        base_point = baseline_points[label]
        base_path = baseline_dir / base_point["file"]
        if not new_path.is_file():
            fails.add("sentinel_missing_image", rel)
            continue
        if not base_path.is_file():
            fails.add("sentinel_missing_baseline", str(base_path))
            continue
        if sha256_path(base_path) != base_point["sha256"]:
            fails.add("sentinel_baseline_hash_mismatch", label)
        cmp = compare_rgba(new_path, base_path)
        info["sentinel"][f"{phase}_{label}"] = cmp
        if not cmp.get("size_match"):
            fails.add("sentinel_size", f"{phase}/{label}")
        elif not cmp.get("rgba_equal"):
            fails.add("sentinel_rgba_diff", f"{phase}/{label}:{cmp.get('max_channel_difference')}")
    # OFF and ON must also equal each other at both points.
    for label in baseline_points:
        off = sent.get(("off", label))
        on = sent.get(("on", label))
        if not off or not on:
            continue
        p_off, p_on = run / off.get("file", ""), run / on.get("file", "")
        if p_off.is_file() and p_on.is_file():
            cmp = compare_rgba(p_on, p_off)
            info["sentinel"][f"on_vs_off_{label}"] = cmp
            if not cmp.get("rgba_equal", False):
                fails.add("sentinel_off_on_diff", label)

    # Frames and passes.
    frames: list[dict] = []
    prev = None
    seen = set()
    for line in lines:
        if line.startswith("SD_PR_FRAME "):
            frame, raw = check_frame(line, prev, fails)
            if frame:
                key = (frame["pass"], frame["n"])
                if key in seen:
                    fails.add("frame_duplicate", f"{key}")
                seen.add(key)
                frames.append(frame)
                prev = raw
    pass_rows = [parse_kv(l) for l in lines if l.startswith("SD_PR_PASS ") and not l.startswith("SD_PR_PASS_BEGIN")]
    if len(pass_rows) != 2:
        fails.add("pass_count", str(len(pass_rows)))
    passes = []
    for row in pass_rows:
        pframes = [f for f in frames if f["pass"] == to_int(row.get("pass"))]
        p = check_pass("SD_PR_PASS " + " ".join(f"{k}={v}" for k, v in row.items()), pframes, fails)
        if p:
            passes.append(p)
    if len(passes) == 2:
        if not (passes[0]["duration_ms"] == passes[1]["duration_ms"] == 3000):
            fails.add("pass_duration_mismatch")
    # Header/calibration fields.
    calib = next((parse_kv(l) for l in lines if l.startswith("SD_PR_CALIB ")), None)
    if not calib:
        fails.add("calibration_missing")
    else:
        info["calibration"] = {k: to_int(v) for k, v in calib.items()
                               if k in ("tjs_pair_ns", "tjs_pair_total_ns", "stats_read_ns",
                                        "probe_clock_pair_ns", "probe_clock_pair_total_ns",
                                        "probe_clock_pair_loops")}
        if to_int(calib.get("probe_ops_supported")) != 1:
            fails.add("probe_unsupported")
        if to_int(calib.get("renderstats_detailed_supported")) != 1:
            fails.add("renderstats_unsupported")
    # Shares (reported only; no route table).
    totals = {}
    if passes:
        wall = sum(p["wall_ns"] for p in passes)
        render = sum(p["sum_render_ns"] for p in passes)
        op = sum(p["op_total_ns"] for p in passes)
        c = {k: sum(p["c"][k] for p in passes) for k in C_KEYS}
        info["shares"] = {
            "wall_ns": wall, "render_ns": render, "op_ns": op,
            "residual_ns": render - op,
            "R_share_of_render": op / render if render else None,
            "residual_share_of_render": (render - op) / render if render else None,
            "residual_label": "render - six native ops; includes TJS and untimed native, not pure TJS",
            "emit_share_of_render": sum(p["emit_ns"] for p in passes) / render if render else None,
            "emit_op_share_of_emit": (sum(p["emit_op_ns"] for p in passes)
                                      / max(1, sum(p["emit_ns"] for p in passes))),
            "C_share_of_wall": (sum(p["c"]["frameUpdateNs"] + p["c"]["frameShowNs"] for p in passes)
                                / wall if wall else None),
            "C_tex_share_of_wall": (sum(p["c"]["texUpdateNs"] + p["c"]["texRenderNs"] for p in passes)
                                    / wall if wall else None),
            "C_present_share_of_wall": (sum(p["c"]["showPresentNs"] for p in passes) / wall
                                        if wall else None),
            "frameUpdate_share_of_wall": (sum(p["c"]["frameUpdateNs"] for p in passes) / wall
                                          if wall else None),
            "frameShow_share_of_wall": (sum(p["c"]["frameShowNs"] for p in passes) / wall
                                        if wall else None),
            "per_pass_R_share": [p["op_total_ns"] / p["sum_render_ns"] if p["sum_render_ns"] else None
                                 for p in passes],
            "per_pass_C_share": [(p["c"]["frameUpdateNs"] + p["c"]["frameShowNs"]) / p["wall_ns"]
                                 if p["wall_ns"] else None for p in passes],
            "present_is_swap_wall_not_gpu": True,
            "stats_read_ns_total": sum(p["stats_read_ns"] for p in passes),
            "calibration_pair_ns": info.get("calibration", {}).get("tjs_pair_ns", -1),
            "estimated_emit_wrapper_upper_ns": sum(
                p["emit_calls"] * info.get("calibration", {}).get("tjs_pair_ns", 0) for p in passes),
        }
        # 2/2 direction consistency is reported, not turned into a route.
        pr = [x for x in info["shares"]["per_pass_R_share"] if x is not None]
        if len(pr) == 2:
            info["shares"]["R_two_pass_same_side_of_50"] = (pr[0] >= 0.5) == (pr[1] >= 0.5)
    if not any(l.startswith("SD_END ok=1 ") for l in lines):
        fails.add("result_end_not_ok")
    if not any(l.startswith("SD_PR_DONE ") for l in lines):
        fails.add("profile_done_missing")
    info["passes"] = passes
    info["frames"] = len(frames)
    info["ok"] = not fails.items
    info["failures"] = fails.items
    return info


def validate_apk(apk: Path, identity: dict, fails: Failures) -> dict:
    out = {"apk": str(apk), "bytes": apk.stat().st_size, "sha256": sha256_path(apk)}
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        prefix = f"assets/{identity.get('asset_root', 'tsuki-shutterprof')}/"
        data = prefix + "data.xp3"
        if data not in names:
            fails.add("apk_data_missing")
        else:
            out["data_xp3_sha256"] = hashlib.sha256(z.read(data)).hexdigest()
            if out["data_xp3_sha256"] != identity.get("data_xp3_sha256"):
                fails.add("apk_data_hash")
        for name in ("libkrkrz.so", "libSDL3.so", "libc++_shared.so"):
            entry = "lib/arm64-v8a/" + name
            if entry not in names:
                fails.add("apk_lib_missing", name)
                continue
            got = hashlib.sha256(z.read(entry)).hexdigest()
            want = (identity.get("native", {}).get(name) or {}).get("sha256")
            if got != want:
                fails.add("apk_lib_hash", name)
        if "assets/" + identity.get("asset_root", "") + "/diag-identity.json" not in names:
            fails.add("apk_identity_missing")
    return out


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--run", default="")
    ap.add_argument("--identity", default="")
    ap.add_argument("--baseline", default=str(DEFAULT_BASELINE))
    ap.add_argument("--apk", default="")
    ap.add_argument("--json-out", default="")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()

    if args.selftest:
        return run_selftest(Path(args.baseline))
    if not args.run or not args.identity:
        ap.error("--run and --identity are required unless --selftest")
    identity = json.loads(Path(args.identity).read_text(encoding="utf-8"))
    baseline = json.loads(Path(args.baseline).read_text(encoding="utf-8"))
    fails = Failures()
    info = validate_profile(Path(args.run), identity, baseline)
    fails.items = info["failures"]
    if args.apk:
        info["apk"] = validate_apk(Path(args.apk), identity, fails)
        info["ok"] = not fails.items
        info["failures"] = fails.items
    text = json.dumps(info, ensure_ascii=False, indent=2)
    if args.json_out:
        Path(args.json_out).write_text(text, encoding="utf-8")
    print(text)
    return 0 if info["ok"] else 1


# --------------------------------------------------------------------- selftest
def synthetic_result(identity: dict, baseline: dict, mutate: str = "") -> list[str]:
    lines = [
        f"SD_RESULT schema={identity['schema']} mode=profile run=selftest app={identity['app_id']} "
        f"version={identity['version_name']} version_code={identity['version_code']} "
        f"build={identity['build_id']} canvas=1280x720 abi=arm64-v8a",
        "SD_PR_CALIB pairs=2000 tjs_pair_total_ns=240000 tjs_pair_ns=120 stats_read_ns=4500 "
        "probe_clock_pair_ns=90 probe_clock_pair_total_ns=900000 probe_clock_pair_loops=10000 "
        "probe_ops_supported=1 renderstats_detailed_supported=1",
    ]
    for label in ("t0", "t500"):
        for phase in ("off", "on"):
            lines.append(f"SD_PR_SENTINEL phase={phase} point={label} index=0 time_ms="
                         f"{0 if label == 't0' else 500} fmt=png file=frames/sentinel_{phase}_{label}.png "
                         f"w=1280 h=720 baseline_sha256=x baseline_source=y render_ns=1000")
    for p in (1, 2):
        lines.append(f"SD_PR_PASS_BEGIN pass={p} duration_ms=3000 target_hz=60 frame_gate_ms=16 planned=0 "
                     "probe_ops_supported=1 renderstats_detailed_supported=1")
        for n in range(2):
            lines.append(
                f"SD_PR_FRAME pass={p} n={n} anim_ms={n * 16} tick_ms={1000 + n * 16} gap_ms=16 "
                f"render_ns=1000 quad_ns=100 quad_calls=1 quad_px=100 "
                f"affine_ns=200 affine_calls=1 affine_px=200 fill_ns=50 fill_calls=1 fill_px=50 "
                f"resize_ns=10 resize_calls=1 resize_px=10 copy_ns=0 copy_calls=0 copy_px=0 "
                f"gamma_ns=0 gamma_calls=0 gamma_px=0 op_sum_ns=360 residual_ns=640 "
                f"emit_ns=400 emit_calls=2 emit_quad_ns=150 emit_quad_calls=1 "
                f"emit_residual_ns=90 emit_quad_residual_ns=90 outside_residual_ns=550 "
                f"emit_op_ns=250 quad_op_ns=60 outside_op_ns=50 depth=0 enabled=0 owner_thread=1 "
                f"interval_errors=0 nested_skips=0 thread_mismatch=0 begin_count=1 end_count=1 "
                f"emit_leave_delta=2 emit_enter_delta=2 emit_depth=0 quad_depth=0 stats_read_ns=20 "
                f"raster=2 pixels=100 paint_ops=0 resize=1 loads=0 shared=0 planned=0 planned_counter=0 "
                f"nodes=3 cache=1000 sounds=0 mem=-1")
        c = dict(texUpdateNs=200000, texRenderNs=300000, texBytes=100, texRects=2, texRenderFrames=2,
                 showClearNs=100000, showTexNs=200000, showOverlayNs=100000, showPresentNs=300000,
                 frameUpdateNs=1000000, frameShowNs=800000, frameDispatchNs=2000000,
                 layerCmpWns=600000, layerCmpNs=400000, layerDrawNs=300000,
                 layerBefNs=50000, layerAftNs=50000)
        ctext = " ".join(f"c_{k}={v}" for k, v in c.items())
        lines.append(
            f"SD_PR_PASS pass={p} frames=2 duration_ms=3000 target_hz=60 frame_gate_ms=16 wall_ms=6 "
            f"sum_render_ns=2000 max_render_ns=1000 first_anim_ms=0 last_anim_ms=16 skipped_gt40ms=0 "
            f"start_tick=1000 last_render_tick=1016 end_tick=1032 drain_ticks=1 c_valid=1 c_renders=2 "
            f"c_interval=pass_accumulated_not_per_present {ctext} "
            f"op_quad_ns=200 op_affine_ns=400 op_fill_ns=100 op_resize_ns=20 op_copy_ns=0 op_gamma_ns=0 "
            f"op_emit_ns=500 op_quad_attrib_ns=120 op_outside_ns=100 probe_clock_pair_ns=90 "
            f"probe_clock_pair_total_ns=900000 depth=0 enabled=0 interval_errors=0 nested_skips=0 "
            f"thread_mismatch=0 emit_depth=0 quad_depth=0 emit_depth_errors=0 raster=4 pixels=200 "
            f"paint_ops=0 resize=2 loads=0 shared=0 planned=0 planned_counter=0 cache0=1000 cache1=1000 "
            f"nodes=3 sounds=0 memory0=-1 memory1=-1 muted=1")
        lines.append(f"SD_PR_ROWS pass={p} count=2")
    lines.append("SD_PR_DONE passes=2 expected=2")
    lines.append("SD_END ok=1 mode=profile failed=0 error=none")
    lines.append("SD_EOF schema=R007-result-1 lines=99")
    if mutate == "missing_pass":
        lines = [l for l in lines if not (l.startswith("SD_PR_PASS pass=2") and "c_valid" in l)]
    elif mutate == "missing_field":
        lines = [l.replace(" c_valid=1", "") if l.startswith("SD_PR_PASS pass=1") else l for l in lines]
    elif mutate == "negative_residual":
        lines = [l.replace("residual_ns=640", "residual_ns=-640") for l in lines]
    elif mutate == "unsupported_zero":
        lines = [l.replace("probe_ops_supported=1", "probe_ops_supported=0") for l in lines]
        lines = [l.replace("op_sum_ns=360", "op_sum_ns=0").replace("quad_ns=100", "quad_ns=0")
                 for l in lines]
    elif mutate == "depth_not_zero":
        lines = [l.replace("depth=0 enabled=0", "depth=1 enabled=1") for l in lines]
    elif mutate == "duplicate_count":
        lines = [l.replace("begin_count=1 end_count=1", "begin_count=2 end_count=2") for l in lines]
    elif mutate == "emit_quad_exceeds":
        lines = [l.replace("emit_quad_ns=150", "emit_quad_ns=500") for l in lines]
    elif mutate == "c_parent_violation":
        lines = [l.replace("c_frameUpdateNs=1000000", "c_frameUpdateNs=1000") for l in lines]
    elif mutate == "duplicate_frame":
        idx = next(i for i, l in enumerate(lines) if l.startswith("SD_PR_FRAME "))
        lines.insert(idx + 1, lines[idx])
    return lines


def write_run(root: Path, identity: dict, baseline: dict, mutate: str = "",
              drop_image: bool = False, wrong_baseline: bool = False) -> Path:
    run = root / "run"
    (run / "frames").mkdir(parents=True)
    for label in ("t0", "t500"):
        base = next(p for p in baseline["points"] if p["label"] == label)
        src = Path(baseline["copy_dir"]) / base["file"]
        for phase in ("off", "on"):
            dst = run / "frames" / f"sentinel_{phase}_{label}.png"
            if not (drop_image and phase == "off" and label == "t0"):
                shutil.copy2(src, dst)
    (run / "result.trace.txt").write_text("\n".join(synthetic_result(identity, baseline, mutate)) + "\n",
                                          encoding="utf-16-le")
    (run / "result.trace.txt").write_bytes(b"\xff\xfe" + (run / "result.trace.txt").read_bytes())
    (root / "diag-identity.json").write_text(json.dumps(identity, indent=2), encoding="utf-8")
    return run


def run_selftest(baseline_path: Path) -> int:
    baseline = json.loads(baseline_path.read_text(encoding="utf-8"))
    for p in baseline["points"]:
        if not (Path(baseline["copy_dir"]) / p["file"]).is_file():
            print(f"baseline copy missing: {p['copy']}", file=sys.stderr)
            return 2
    identity = {
        "schema": "R010-diagnostic-1", "app_id": "org.tsukiotome.shutterprof",
        "asset_root": "tsuki-shutterprof", "version_name": "R010-0.1", "version_code": 5006,
        "build_id": "R010-SELFTEST", "profile": {
            "schema": PROFILE_SCHEMA, "duration_ms": 3000, "passes": 2,
            "planned_enabled": False, "capture": "none", "overlay": False,
            "sentinel_points": baseline["points"]},
        "data_xp3_sha256": "0" * 64,
        "native": {n: {"sha256": "0" * 64} for n in ("libkrkrz.so", "libSDL3.so", "libc++_shared.so")},
    }
    checks = {}
    tmp = Path("D:/Projects/tsuki-otome/.local/r010-selftest")
    if tmp.exists():
        shutil.rmtree(tmp)
    tmp.mkdir(parents=True)
    if True:
        cases = {
            "positive": ({}, True),
            "missing_pass": ({"mutate": "missing_pass"}, False),
            "missing_field": ({"mutate": "missing_field"}, False),
            "missing_image": ({"drop_image": True}, False),
            "wrong_baseline_hash": ({"wrong_baseline": True}, False),
            "unsupported_zero": ({"mutate": "unsupported_zero"}, False),
            "negative_residual": ({"mutate": "negative_residual"}, False),
            "depth_not_zero": ({"mutate": "depth_not_zero"}, False),
            "duplicate_count": ({"mutate": "duplicate_count"}, False),
            "emit_quad_exceeds": ({"mutate": "emit_quad_exceeds"}, False),
            "c_parent_violation": ({"mutate": "c_parent_violation"}, False),
            "duplicate_frame": ({"mutate": "duplicate_frame"}, False),
        }
        for name, (opts, expect_ok) in cases.items():
            case_root = tmp / name
            case_root.mkdir()
            local_baseline = json.loads(json.dumps(baseline))
            if opts.get("wrong_baseline"):
                local_baseline["points"][0]["sha256"] = "f" * 64
            run = write_run(case_root, identity, local_baseline, mutate=opts.get("mutate", ""),
                            drop_image=opts.get("drop_image", False))
            info = validate_profile(run, identity, local_baseline)
            good = bool(info["ok"]) == expect_ok
            checks[name] = {"expect_ok": expect_ok, "ok": info["ok"],
                            "failures": info["failures"], "pass": good}
    ok = all(v["pass"] for v in checks.values())
    print(json.dumps({"schema": "R010-selftest-1", "ok": ok, "checks": checks}, ensure_ascii=False, indent=2))
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())