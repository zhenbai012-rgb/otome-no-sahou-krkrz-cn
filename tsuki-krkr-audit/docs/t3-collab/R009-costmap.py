#!/usr/bin/env python3
"""R009 read-only cost map over the accepted R008 Xiaomi14 raw benchmark.

Inputs (never modified):
  D:/Dev/TsukiAndroid/shutter-android-diagnostic/R008-android-20261126-1/device-return/benchmark-raw.csv
  .../runs/20261126-151152/result.trace.txt   (per-pass SD_BM_PASS counters)

Outputs (this round's derivative, written next to this script):
  R009-costmap.csv   one row per formal pass
  R009-costmap.json  band table + per-pass table + invariants

The script deliberately does not compare A/B totals: the two paths render
different callback trajectories.  It only decomposes each pass additively.
"""
import csv
import json
import statistics
import sys
from pathlib import Path

BASE = Path(r"D:/Dev/TsukiAndroid/shutter-android-diagnostic/R008-android-20261126-1")
RAW = BASE / "device-return" / "benchmark-raw.csv"
TRACE = BASE / "device-return" / "runs" / "20261126-151152" / "result.trace.txt"
OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(r"D:/Projects/tsuki-otome/r009-work")
BANDS = [(0, 1000), (1000, 2000), (2000, 3001)]


def read_text_auto(path):
    b = path.read_bytes()
    if b.startswith(b"\xff\xfe"):
        return b[2:].decode("utf-16-le", errors="replace")
    if b.startswith(b"\xfe\xff"):
        return b[2:].decode("utf-16-be", errors="replace")
    return b.decode("utf-8", errors="replace")


def parse_trace():
    rows = {}
    for line in read_text_auto(TRACE).splitlines():
        if not line.startswith("SD_BM_PASS "):
            continue
        f = dict(part.split("=", 1) for part in line.split(" ")[1:] if "=" in part)
        rows[int(f["seq"])] = f
    return rows


def pct(values, q):
    if not values:
        return None
    s = sorted(values)
    k = (len(s) - 1) * q
    lo, hi = int(k), min(int(k) + 1, len(s) - 1)
    return s[lo] + (s[hi] - s[lo]) * (k - lo)


def main():
    if not RAW.exists() or not TRACE.exists():
        print("missing input", RAW, TRACE, file=sys.stderr)
        return 2
    trace = parse_trace()
    frames = []
    with RAW.open(encoding="utf-8", newline="") as fh:
        for r in csv.DictReader(fh):
            if r["phase"] != "formal":
                continue
            frames.append({
                "seq": int(r["seq"]), "pass": int(r["pass"]), "path": r["path"],
                "n": int(r["n"]), "anim_ms": int(r["anim_ms"]),
                "tick_ms": int(r["tick_ms"]), "gap_ms": int(r["gap_ms"]),
                "render_ms": int(r["render_ms"]), "planned": int(r["planned"]),
            })

    band_rows = []
    for lo, hi in BANDS:
        for path in ("A", "B"):
            vals = [f["render_ms"] for f in frames
                    if f["path"] == path and lo < f["anim_ms"] <= hi]
            if lo == 0:
                # the first rendered frame is sampled at animation time 0
                vals += [f["render_ms"] for f in frames
                         if f["path"] == path and f["anim_ms"] == 0]
            band_rows.append({
                "band": f"{lo}-{hi}ms", "path": path, "n": len(vals),
                "median_ms": statistics.median(vals) if vals else None,
                "p95_ms": round(pct(vals, 0.95), 2) if vals else None,
                "max_ms": max(vals) if vals else None,
                "sum_ms": sum(vals),
                "over_16_7ms": sum(1 for v in vals if v > 16.7),
            })

    pass_rows = []
    for seq in sorted(trace):
        t = trace[seq]
        if t["phase"] != "formal":
            continue
        fr = [f for f in frames if f["seq"] == seq]
        vals = [f["render_ms"] for f in fr]
        wall = int(t["wall_ms"])
        ssum = sum(vals)
        upload_us = int(t["rs_tex_us"])
        raster = int(t["raster"])
        resize = int(t["resize"])
        pixels = int(t["pixels"])
        pass_rows.append({
            "seq": seq, "pass": int(t["pass"]), "path": t["path"],
            "frames": len(vals), "wall_ms": wall, "sum_render_ms": ssum,
            "render_scope_pct_of_wall": round(100.0 * ssum / wall, 2),
            "outside_render_upper_bound_ms": wall - ssum,
            "median_render_ms": statistics.median(vals),
            "p95_render_ms": round(pct(vals, 0.95), 2),
            "max_render_ms": max(vals),
            "over_16_7ms": sum(1 for v in vals if v > 16.7),
            "raster": raster, "resize": resize, "paint": int(t["paint_ops"]),
            "shared": int(t["shared"]), "pixels": pixels, "planned": int(t["planned"]),
            "pixels_per_raster": round(pixels / raster, 1) if raster else None,
            "resize_per_raster": round(resize / raster, 3) if raster else None,
            "upload_us": upload_us, "uploads": int(t["rs_uploads"]),
            "upload_bytes": int(t["rs_bytes"]),
            "upload_pct_of_wall": round(100.0 * upload_us / 1000.0 / wall, 3),
            "upload_us_per_call": round(upload_us / int(t["rs_uploads"]), 2) if int(t["rs_uploads"]) else None,
        })

    def agg(path):
        rows = [p for p in pass_rows if p["path"] == path]
        frames_n = sum(p["frames"] for p in rows)
        wall = sum(p["wall_ms"] for p in rows)
        render = sum(p["sum_render_ms"] for p in rows)
        upload = sum(p["upload_us"] for p in rows)
        raster = sum(p["raster"] for p in rows)
        resize = sum(p["resize"] for p in rows)
        pixels = sum(p["pixels"] for p in rows)
        return {
            "passes": len(rows), "frames": frames_n, "wall_ms": wall,
            "sum_render_ms": render, "render_scope_pct_of_wall": round(100.0 * render / wall, 2),
            "upload_us": upload, "upload_pct_of_wall": round(100.0 * upload / 1000.0 / wall, 3),
            "raster": raster, "resize": resize, "resize_per_raster": round(resize / raster, 3),
            "pixels": pixels, "pixels_per_raster": round(pixels / raster, 1),
            "paint": sum(p["paint"] for p in rows), "shared": sum(p["shared"] for p in rows),
            "planned": sum(p["planned"] for p in rows),
        }

    out = {
        "schema": "R009-costmap-1",
        "inputs": {"raw_csv": str(RAW), "trace": str(TRACE)},
        "scope": "formal passes only; per-pass additive decomposition; no A/B total comparison",
        "method_notes": [
            "render_ms is integer-millisecond System.getTickCount around QABMP.render only; it excludes engine Update/Show/present.",
            "wall - sum_render is an upper bound on all non-render work and idle; it is not a measured segment.",
            "sum_render can overstate sub-millisecond calls by <1 ms each (at most ~3 percentage points of a 3 s pass).",
            "texUploadUs is CPU time inside the GL upload call; it is not GPU execution time.",
            "A and B have different callback trajectories/counts; their totals are not a same-workload comparison.",
        ],
        "bands": band_rows,
        "passes": pass_rows,
        "formal_aggregate": {"A": agg("A"), "B": agg("B")},
        "invariants": {
            "formal_frames": len(frames),
            "all_render_nonzero": all(f["render_ms"] > 0 for f in frames),
            "paint_ops_total": sum(p["paint"] for p in pass_rows),
            "shared_total": sum(p["shared"] for p in pass_rows),
            "planned_A_total": sum(p["planned"] for p in pass_rows if p["path"] == "A"),
            "planned_B_total": sum(p["planned"] for p in pass_rows if p["path"] == "B"),
        },
    }
    (OUT / "R009-costmap.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    with (OUT / "R009-costmap.csv").open("w", encoding="utf-8", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(pass_rows[0]))
        w.writeheader()
        w.writerows(pass_rows)
    print(json.dumps(out["invariants"], ensure_ascii=False))
    for p in pass_rows:
        print(p["seq"], p["path"], p["frames"], p["sum_render_ms"], p["render_scope_pct_of_wall"],
              p["upload_pct_of_wall"], p["pixels_per_raster"], p["resize_per_raster"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())