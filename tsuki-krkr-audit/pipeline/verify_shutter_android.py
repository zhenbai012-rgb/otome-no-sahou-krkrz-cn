#!/usr/bin/env python3
"""R005 Android diagnostic result validator.

The APK writes bounded raw artifacts; this host-side tool decodes them and applies
the same failure rules as the R004 comparator (full RGBA equality, trace
semantics, complete pass/frame sets). It never claims a device PASS: the Android
device outcome remains the user's run + GPT review.

Usage:
  py -3.14 -X utf8 pipeline/verify_shutter_android.py --run <run_dir> --identity <diag-identity.json>
  py -3.14 -X utf8 pipeline/verify_shutter_android.py --selftest
"""
from __future__ import annotations

import argparse
import json
import statistics
import sys
from pathlib import Path

import numpy as np
from PIL import Image

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
from verify_shutter_ab import TRACE_ALPHA, compare_rgba, load_bmp32, trace_hash  # noqa: E402

CASES = ["c1-advance-t1-ec01", "c2-advance-t2-idea", "c3-seek-t2-ec01",
         "c4-rebind-t1", "c5-cancel-t1", "c6-replace-all-t1"]
EXPECTED_FRAMES = {CASES[0]: 19, CASES[1]: 19, CASES[2]: 10, CASES[3]: 6, CASES[4]: 4, CASES[5]: 4}
EXPECTED_PLAN = ([("warmup", "A"), ("warmup", "B"), ("drift", "A")] +
                 [("formal", p) for p in "ABBAABBA"] + [("drift", "A")])
PAIRS = [(1, 2), (4, 3), (5, 6), (8, 7)]


def load_text_bmp(path: Path) -> str:
    pixels = load_bmp32(path)
    raw = pixels[:, :, :3].tobytes()
    return "".join(TRACE_ALPHA[b] if b < len(TRACE_ALPHA) else " " for b in raw)


def decode_result(path: Path) -> list[str]:
    text = load_text_bmp(path)
    end = text.find("|END")
    if end < 0:
        raise ValueError("result trace has no END marker")
    return [line for line in text[:end].split("|") if line]


def parse_fields(line: str) -> dict:
    out = {}
    for token in line.split(" "):
        if "=" not in token:
            continue
        k, v = token.split("=", 1)
        out[k] = v
    return out


def decode_traces(path: Path) -> list[dict]:
    text = load_text_bmp(path)
    if not text.startswith("T|"):
        raise ValueError("bad trace header")
    pos = 2
    def take_int():
        nonlocal pos
        nxt = text.index("|", pos)
        value = int(text[pos:nxt])
        pos = nxt + 1
        return value
    count = take_int()
    records = []
    for _ in range(count):
        nxt = text.index("|", pos)
        sample = text[pos:nxt]
        pos = nxt + 1
        na = take_int()
        a = text[pos:pos + na]
        pos += na + 1
        nb = take_int()
        b = text[pos:pos + nb]
        pos += nb + 1
        records.append(dict(sample=sample, a=a, b=b))
    if not text.startswith("END", pos):
        raise ValueError("trace payload not terminated")
    return records


def load_rgba(path: Path) -> np.ndarray:
    if path.suffix.lower() == ".bmp":
        return load_bmp32(path)
    with Image.open(path) as image:
        return np.asarray(image.convert("RGBA"))


def compare_images(a: Path, b: Path) -> dict:
    aa = load_rgba(a)
    bb = load_rgba(b)
    if aa.shape[:2] != (720, 1280) or bb.shape[:2] != (720, 1280):
        return dict(equal=False, reason="canvas", a_size=list(aa.shape), b_size=list(bb.shape))
    result = compare_rgba(aa, bb)
    result["a"] = str(a)
    result["b"] = str(b)
    result["canvas"] = [int(aa.shape[1]), int(aa.shape[0])]
    return result


def validate_correctness(run: Path, identity: dict | None) -> dict:
    failures: list[str] = []
    lines = decode_result(run / "result.trace.bmp")
    header = next((l for l in lines if l.startswith("SD_RESULT ")), None)
    if header is None:
        failures.append("missing SD_RESULT")
        return dict(ok=False, failures=failures)
    h = parse_fields(header)
    if h.get("mode") != "correctness":
        failures.append("mode != correctness")
    if h.get("canvas") != "1280x720":
        failures.append("canvas != 1280x720")
    if identity:
        if h.get("build") != identity.get("build_id"):
            failures.append("build id mismatch")
        if h.get("data_xp3_sha256") and identity.get("data_xp3_sha256") and \
                h["data_xp3_sha256"] != identity["data_xp3_sha256"]:
            failures.append("data.xp3 identity mismatch")
        if h.get("fixture_sha256") and identity.get("source", {}).get("fixture_sha256") and \
                h["fixture_sha256"] != identity["source"]["fixture_sha256"]:
            failures.append("fixture identity mismatch")
    input_line = next((l for l in lines if l.startswith("SD_INPUT ")), "")
    inp = parse_fields(input_line)
    if identity:
        tables = identity.get("tables", {})
        if inp.get("table_T1") != tables.get("T1", {}).get("sha256"):
            failures.append("T1 table hash mismatch")
        if inp.get("table_T2") != tables.get("T2", {}).get("sha256"):
            failures.append("T2 table hash mismatch")
    frames = [parse_fields(l) for l in lines if l.startswith("SD_FRAME ")]
    if len(frames) != 62:
        failures.append(f"frame count {len(frames)} != 62")
    for case in CASES:
        if sum(1 for f in frames if f.get("sample", "").startswith(case + "-")) != EXPECTED_FRAMES[case]:
            failures.append(f"{case} frame count != {EXPECTED_FRAMES[case]}")
    planned_a = 0
    planned_b = 0
    for f in frames:
        if f.get("trace_diff") != "0":
            failures.append("trace_diff " + f.get("sample", "?"))
        if f.get("traceA") != f.get("traceB"):
            failures.append("trace hash A/B differ " + f.get("sample", "?"))
        if f.get("traceA_len") != f.get("traceB_len"):
            failures.append("trace length A/B differ " + f.get("sample", "?"))
        if f.get("canvasA") != "1280x720" or f.get("canvasB") != "1280x720":
            failures.append("frame canvas != 1280x720 " + f.get("sample", "?"))
        try:
            planned_a += int(f.get("plannedA", "-1"))
            planned_b += int(f.get("plannedB", "-1"))
        except ValueError:
            failures.append("planned parse " + f.get("sample", "?"))
    if planned_a != 0:
        failures.append(f"A planned total {planned_a} != 0")
    if planned_b <= 0:
        failures.append("B planned path never used")
    if any(int(f.get("plannedB", "0")) < 0 for f in frames):
        failures.append("negative planned B")
    # traces
    trace_total = 0
    for case in CASES:
        path = run / f"traces-{case}.bmp"
        if not path.is_file():
            failures.append("missing " + path.name)
            continue
        recs = decode_traces(path)
        trace_total += len(recs)
        expected = EXPECTED_FRAMES.get(case, -1)
        if len(recs) != expected:
            failures.append(f"{case} traces {len(recs)} != {expected}")
        for rec in recs:
            if rec["a"] != rec["b"]:
                failures.append(f"{case} semantic trace differs {rec['sample']}")
            if trace_hash(rec["a"]) != trace_hash(rec["b"]):
                failures.append(f"{case} trace hash differs {rec['sample']}")
    if trace_total != 62:
        failures.append(f"trace records {trace_total} != 62")
    # images
    image_pairs = 0
    diff_frames = 0
    for f in frames:
        sample = f.get("sample", "")
        a = run / "frames" / f"{sample}_a.png"
        b = run / "frames" / f"{sample}_b.png"
        if not a.is_file() or not b.is_file():
            a = run / "frames" / f"{sample}_a.bmp"
            b = run / "frames" / f"{sample}_b.bmp"
        if not a.is_file() or not b.is_file():
            failures.append("missing image pair " + sample)
            continue
        image_pairs += 1
        cmp = compare_images(a, b)
        if not cmp["equal"]:
            diff_frames += 1
            failures.append(f"RGBA mismatch {sample} diff={cmp.get('diff_pixels')} max={cmp.get('max_rgba')}")
    if image_pairs != 62:
        failures.append(f"image pairs {image_pairs} != 62")
    end = next((parse_fields(l) for l in lines if l.startswith("SD_END ")), {})
    clean = next((parse_fields(l) for l in lines if l.startswith("SD_CLEAN ")), {})
    if end.get("ok") != "1":
        failures.append("SD_END ok != 1")
    if clean.get("ok") != "1" or clean.get("planned") != "0" or clean.get("owners") != "0":
        failures.append("cleanup not clean")
    if clean.get("muted") != "1":
        failures.append("not muted")
    return dict(ok=not failures, failures=failures, frames=len(frames), traces=trace_total,
                image_pairs=image_pairs, diff_frames=diff_frames, planned_a=planned_a,
                planned_b=planned_b, mode="correctness", summary=end)


def _stats(values: list[float]) -> dict:
    if not values:
        return dict(n=0)
    ordered = sorted(values)
    p95 = ordered[min(len(ordered) - 1, int(round(0.95 * (len(ordered) - 1))))]
    return dict(n=len(values), median=round(statistics.median(values), 3),
                mean=round(statistics.fmean(values), 3), p95=p95, max=max(values), min=min(values))


def validate_benchmark(run: Path, identity: dict | None) -> dict:
    failures: list[str] = []
    lines = decode_result(run / "result.trace.bmp")
    header = next((l for l in lines if l.startswith("SD_RESULT ")), None)
    if header is None:
        return dict(ok=False, failures=["missing SD_RESULT"])
    h = parse_fields(header)
    if h.get("mode") != "benchmark":
        failures.append("mode != benchmark")
    if h.get("canvas") != "1280x720":
        failures.append("canvas != 1280x720")
    if identity and h.get("build") != identity.get("build_id"):
        failures.append("build id mismatch")
    passes = [parse_fields(l) for l in lines if l.startswith("SD_BM_PASS ")]
    frames = [parse_fields(l) for l in lines if l.startswith("SD_BM_FRAME ")]
    if len(passes) != 12:
        failures.append(f"passes {len(passes)} != 12")
    try:
        passes.sort(key=lambda p: int(p["seq"]))
    except (KeyError, ValueError):
        failures.append("missing seq in pass summaries")
    actual_plan = [(p.get("phase"), p.get("path")) for p in passes]
    if actual_plan != EXPECTED_PLAN:
        failures.append(f"plan order {actual_plan} != {EXPECTED_PLAN}")
    by_seq: dict[int, list[dict]] = {}
    for f in frames:
        try:
            by_seq.setdefault(int(f["seq"]), []).append(f)
        except (KeyError, ValueError):
            failures.append("bad frame seq")
    if len(frames) == 0:
        failures.append("no frame rows")
    zero_ms = sum(1 for f in frames if f.get("render_ms") == "0")
    total_frames = 0
    formal: dict[int, dict] = {}
    for seq, (entry, p) in enumerate(zip(EXPECTED_PLAN, passes)):
        if p.get("seq") != str(seq) or (p.get("phase"), p.get("path")) != entry:
            failures.append(f"pass seq {seq} identity mismatch")
            continue
        try:
            summary_frames = int(p["frames"])
        except (KeyError, ValueError):
            failures.append(f"bad pass summary seq {seq}")
            continue
        summary_values = [float(r["render_ms"]) for r in by_seq.get(seq, []) if "render_ms" in r]
        rows = by_seq.get(seq, [])
        if len(rows) != summary_frames:
            failures.append(f"seq {seq} rows {len(rows)} != summary {summary_frames}")
        if summary_frames < 2:
            failures.append(f"seq {seq} too few frames")
        total_frames += len(rows)
        for r in rows:
            if r.get("phase") != entry[0] or r.get("path") != entry[1]:
                failures.append(f"seq {seq} row phase/path mismatch")
                break
        if p.get("planned_after") != "0":
            failures.append(f"seq {seq} planned not restored")
        if entry[1] == "A" and p.get("planned") not in (None, "0"):
            failures.append(f"seq {seq} A planned delta {p.get('planned')}")
        if entry[1] == "B" and int(p.get("planned", "0")) <= 0:
            failures.append(f"seq {seq} B planned path not used")
        if p.get("target_hz") is None:
            failures.append(f"seq {seq} missing target_hz")
        if p.get("rs_supported") is None:
            failures.append(f"seq {seq} missing rs_supported")
        try:
            summary_sum = float(p["sum_render_ms"])
        except (KeyError, ValueError):
            failures.append(f"seq {seq} missing sum_render_ms")
            summary_sum = None
        if summary_sum is not None and abs(summary_sum - sum(summary_values)) > 0.01:
            failures.append(f"seq {seq} sum mismatch")
        if entry[0] == "formal":
            pid = int(p["pass"])
            formal[pid] = dict(path=entry[1], seq=seq, frames=len(rows),
                               sum_ms=sum(summary_values), stats=_stats(summary_values),
                               summary_sum=summary_sum,
                               planned=int(p.get("planned", "0")))
    if len(by_seq) != 12 or sorted(by_seq) != list(range(12)):
        failures.append(f"frame seqs {sorted(by_seq)} != 0..11")
    pairs = []
    for a, b in PAIRS:
        sa = formal.get(a, {}).get("sum_ms", 0)
        sb = formal.get(b, {}).get("sum_ms", 0)
        pairs.append(dict(a=a, b=b, a_ms=sa, b_ms=sb,
                          ratio=(sb / sa) if sa else None,
                          a_p95=formal.get(a, {}).get("stats", {}).get("p95"),
                          b_p95=formal.get(b, {}).get("stats", {}).get("p95")))
    drift = []
    for seq in (2, 11):
        values = [float(r["render_ms"]) for r in by_seq.get(seq, []) if "render_ms" in r]
        drift.append(_stats(values).get("median", 0))
    drift_ratio = None
    if len(drift) == 2 and drift[0]:
        drift_ratio = abs(drift[1] - drift[0]) / drift[0]
    rs_effective = [p.get("rs_effective") for p in passes]
    end = next((parse_fields(l) for l in lines if l.startswith("SD_END ")), {})
    clean = next((parse_fields(l) for l in lines if l.startswith("SD_CLEAN ")), {})
    if end.get("ok") != "1":
        failures.append("SD_END ok != 1")
    if clean.get("ok") != "1" or clean.get("planned") != "0" or clean.get("owners") != "0":
        failures.append("cleanup not clean")
    if clean.get("muted") != "1":
        failures.append("not muted")
    return dict(ok=not failures, failures=failures, mode="benchmark", passes=len(passes),
                frames=total_frames, zero_ms=zero_ms, formal=formal, pairs=pairs,
                drift_medians=drift, drift_ratio=drift_ratio,
                rs_effective=rs_effective,
                rs_supported_any=any(x == "1" for x in rs_effective if x is not None),
                target_hz=passes[0].get("target_hz") if passes else None,
                note="Protocol/data validation only; no retain/reject decision is made here.",
                summary=end)


def _synthetic_benchmark(root: Path, mutate=None) -> Path:
    entries = [
        ("warmup", 0, "A", 3), ("warmup", 0, "B", 3), ("drift", 0, "A", 2),
        ("formal", 1, "A", 3), ("formal", 2, "B", 3), ("formal", 3, "B", 3),
        ("formal", 4, "A", 3), ("formal", 5, "A", 3), ("formal", 6, "B", 3),
        ("formal", 7, "B", 3), ("formal", 8, "A", 3), ("drift", 1, "A", 2),
    ]
    lines = ["SD_RESULT schema=R005-host-proto-1 mode=benchmark run=synthetic app=org.tsukiotome.shutterdiag "
             "version=R005-0.1 build=synthetic canvas=1280x720 abi=host",
             "SD_INPUT fixture_sha256=x production_sha256=y engine_sha256=z data_identity=external_manifest_sha256 "
             "table_T1=t1 table_T2=t2 image_a=a image_b=b"]
    for seq, (phase, pid, path, n) in enumerate(entries):
        rows = []
        for i in range(n):
            ms = 5 + (i % 2)
            rows.append(f"SD_BM_FRAME seq={seq} phase={phase} pass={pid} path={path} n={i} anim_ms={i * 16} "
                        f"tick_ms={i * 16} gap_ms=16 render_ms={ms} planned={1 if path == 'B' else 0} mem=-1")
        lines.append(f"SD_BM_PASS seq={seq} phase={phase} pass={pid} path={path} frames={n} duration_ms=3000 "
                     f"target_hz=60 frame_gate_ms=16 wall_ms=3000 sum_render_ms={sum(5 + (i % 2) for i in range(n))} "
                     f"zero_ms=0 max_render_ms=6 first_anim_ms=0 last_anim_ms=32 skipped_gt40ms=0 raster=0 paint_ops=0 "
                     f"resize=0 loads=0 planned={sum(1 if path == 'B' else 0 for _ in range(n))} pixels=0 shared=0 "
                     f"rs_supported=0 rs_effective=0 cache0=0 cache1=0 nodes=6 paint_entries=6 sounds=0 memory0=-1 "
                     f"memory1=-1 muted=1 planned_after=0")
        lines.extend(rows)
    lines += ["SD_CLEAN ok=1 errors=none planned=0 owners=0 temps=0 muted=1", "SD_END ok=1 mode=benchmark failed=0 error=none"]
    if mutate:
        lines = mutate(lines)
    path = root / "result.trace.bmp"
    from verify_shutter_ab import write_trace_bmp
    write_trace_bmp(path, "|".join(lines) + "|END")
    return root
    """Synthetic negatives for the parser/gate. No engine is launched."""
    failures = []
    # 1. tiny RGBA difference must be detected by the shared comparator
    a = np.zeros((8, 8, 4), dtype=np.uint8)
    b = a.copy()
    b[1, 1, 0] = 1
    if compare_rgba(a, b)["equal"]:
        failures.append("RGBA R+1 not detected")
    b = a.copy()
    b[3, 4, 3] = 1
    if compare_rgba(a, b)["equal"]:
        failures.append("RGBA alpha+1 not detected")
    # 2. trace parser rejects truncated/extra payloads through the caller
    good = "T|1|s|3|abc|3|abc|END"
    pos = 2
    count = int(good[pos:good.index("|", pos)])
    if count != 1:
        failures.append("trace count")
    # 3. benchmark plan order is fixed
    if EXPECTED_PLAN[3:11] != [("formal", p) for p in "ABBAABBA"]:
        failures.append("ABBAABBA order")
    # 4. completeness map
    if sum(EXPECTED_FRAMES.values()) != 62:
        failures.append("frame map != 62")
    # 5. hash stability of the fixture text encoder
    if trace_hash("abc") != trace_hash("abc") or trace_hash("abc") == trace_hash("abd"):
        failures.append("trace hash unstable")
    print(json.dumps(dict(ok=not failures, failures=failures, engine_launches=0), indent=2))
    return 0 if not failures else 1


def run_selftest() -> int:
    """Synthetic negatives for the parser/gate. No engine is launched."""
    import tempfile
    failures = []
    # 1. tiny RGBA difference must be detected by the shared comparator
    a = np.zeros((8, 8, 4), dtype=np.uint8)
    b = a.copy()
    b[1, 1, 0] = 1
    if compare_rgba(a, b)["equal"]:
        failures.append("RGBA R+1 not detected")
    b = a.copy()
    b[3, 4, 3] = 1
    if compare_rgba(a, b)["equal"]:
        failures.append("RGBA alpha+1 not detected")
    if sum(EXPECTED_FRAMES.values()) != 62:
        failures.append("frame map != 62")
    if EXPECTED_PLAN[3:11] != [("formal", p) for p in "ABBAABBA"]:
        failures.append("ABBAABBA order")
    if trace_hash("abc") != trace_hash("abc") or trace_hash("abc") == trace_hash("abd"):
        failures.append("trace hash unstable")
    base = Path(r"D:/Projects/tsuki-otome/.local/r005-selftest")
    if base.exists():
        import shutil as _sh
        _sh.rmtree(base, ignore_errors=True)
    base.mkdir(parents=True, exist_ok=True)
    root = base
    try:
        case = root / "good"
        case.mkdir()
        _synthetic_benchmark(case)
        good = validate_benchmark(case, None)
        if not good["ok"]:
            failures.append("synthetic benchmark rejected: " + repr(good["failures"]))
        missing = root / "missing"
        missing.mkdir()
        _synthetic_benchmark(missing, lambda lines: [l for l in lines if not l.startswith("SD_BM_PASS seq=5 ")])
        if validate_benchmark(missing, None)["ok"]:
            failures.append("missing pass accepted")
        wrong = root / "wrong"
        wrong.mkdir()
        _synthetic_benchmark(wrong, lambda lines: [
            l.replace("path=A", "path=B", 1) if l.startswith("SD_BM_PASS seq=3 ") else l for l in lines])
        if validate_benchmark(wrong, None)["ok"]:
            failures.append("wrong plan accepted")
        ident = root / "ident"
        ident.mkdir()
        _synthetic_benchmark(ident)
        if validate_benchmark(ident, {"build_id": "different"})["ok"]:
            failures.append("identity mismatch accepted")
        # correctness trace mismatch must be rejected even if other artifacts are absent
        cf = root / "cf"
        cf.mkdir()
        lines = ["SD_RESULT schema=x mode=correctness run=x build=x canvas=1280x720 abi=x",
                 "SD_FRAME sample=c1-advance-t1-ec01-00 trace_diff=1 traceA=1 traceB=2 "
                 "canvasA=1280x720 canvasB=1280x720 plannedA=0 plannedB=0"]
        from verify_shutter_ab import write_trace_bmp
        write_trace_bmp(cf / "result.trace.bmp", "|".join(lines) + "|END")
        res = validate_correctness(cf, None)
        if res["ok"] or not any("trace_diff" in f for f in res["failures"]):
            failures.append("trace_diff accepted")
    finally:
        import shutil
        shutil.rmtree(root, ignore_errors=True)
    print(json.dumps(dict(ok=not failures, failures=failures, engine_launches=0), indent=2))
    return 0 if not failures else 1


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--run", default="")
    ap.add_argument("--identity", default="")
    ap.add_argument("--mode", choices=["auto", "correctness", "benchmark"], default="auto")
    ap.add_argument("--json-out", default="")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return run_selftest()
    if not args.run:
        ap.error("--run is required")
    run = Path(args.run)
    identity = json.loads(Path(args.identity).read_text(encoding="utf-8")) if args.identity else None
    lines = decode_result(run / "result.trace.bmp")
    header = parse_fields(next(l for l in lines if l.startswith("SD_RESULT ")))
    mode = args.mode if args.mode != "auto" else header.get("mode", "")
    if mode == "correctness":
        result = validate_correctness(run, identity)
    elif mode == "benchmark":
        result = validate_benchmark(run, identity)
    else:
        result = dict(ok=False, failures=["unknown mode"])
    result["run"] = str(run)
    text = json.dumps(result, ensure_ascii=False, indent=2)
    if args.json_out:
        Path(args.json_out).write_text(text, encoding="utf-8")
    print(text)
    return 0 if result.get("ok") else 1


if __name__ == "__main__":
    raise SystemExit(main())