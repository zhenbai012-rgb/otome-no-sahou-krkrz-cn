#!/usr/bin/env python3
"""R017 node-raster oracle driver.

Builds a host payload that runs the *actual* CPU Layer.affineCopy /
Layer.qlieQuad for a generated case list, then runs the 32-bit desktop GL
harness (same plan/shader headers as the Android backend) and compares the
per-case BGRA bytes.

This is a desktop GL node-raster equivalence test.  It is not Android GLES,
not a phone performance result, and not the full KAG compositor.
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
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
LOCAL = AUDIT.parent / ".local"
sys.path.insert(0, str(AUDIT / "pipeline"))
import build_shutter_android_diag as builder  # noqa: E402
from host_process import wait_engine  # noqa: E402

ROOT = AUDIT / "runtime/run"
ENGINE = ROOT / "tvpwin32.exe"
PLUGIN = ROOT / "plugin"
FIXTURE = AUDIT / "android/probe/r017_node_oracle_fixture.tjs"
P_SAKURA = ROOT / "data/image/qabmp/d8526dbd9a4712d2b20e93c32725672837740642f02619f993fd14df09d87ad1.png"
EC02 = AUDIT / "dpng_fixed/data2/画像/bg/ec02.png"
TRACE = LOCAL / "R017-host-c1-19/run-correctness/diag/host-correctness-20261126-214602/traces-c1-advance-t1-ec01.txt"


def sha256_path(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def tjs_float(v: float) -> str:
    s = ("%.9f" % v).rstrip("0").rstrip(".")
    return s if s not in ("", "-0") else "0"


def project_quad(mat, w, h):
    uv = [0.0, 0.0, w, 0.0, w, h, 0.0, h]
    xy = []
    inside = False
    for i in range(4):
        u, v = uv[i * 2], uv[i * 2 + 1]
        z = 1000.0 + mat[6] * u + mat[7] * v + mat[11]
        if z >= 10:
            inside = True
        scale = 1000.0 / max(10.0, z)
        xy.append(640.0 + (mat[0] * u + mat[1] * v + mat[9] - 640.0) * scale)
        xy.append(360.0 + (mat[3] * u + mat[4] * v + mat[10] - 360.0) * scale)
    return xy if inside else None


def bbox_of(xy):
    import math
    left = max(0, math.floor(min(xy[0], xy[2], xy[4], xy[6])))
    top = max(0, math.floor(min(xy[1], xy[3], xy[5], xy[7])))
    right = min(1280, math.ceil(max(xy[0], xy[2], xy[4], xy[6])))
    bottom = min(720, math.ceil(max(xy[1], xy[3], xy[5], xy[7])))
    return left, top, right, bottom


def bbox_of_mat(mat, w, h):
    xs = [mat[9], mat[9] + mat[0] * w, mat[9] + mat[1] * h, mat[9] + mat[0] * w + mat[1] * h]
    ys = [mat[10], mat[10] + mat[3] * w, mat[10] + mat[4] * h, mat[10] + mat[3] * w + mat[4] * h]
    return bbox_of([xs[0], ys[0], xs[1], ys[1], xs[2], ys[2], xs[3], ys[3]])


def affine_case(name, src, rect, original_mat, project=True):
    # Replicates QABMP.emit: emitQuad is chosen first when m6/m7 != 0.
    if project and (original_mat[6] != 0 or original_mat[7] != 0):
        return proj_case(name, src, rect, original_mat)
    mat = list(original_mat)
    if project:
        z = 1000.0 + mat[11]
        if z < 10:
            return None
        f = 1000.0 / z
        mat = list(mat)
        mat[0] *= f
        mat[1] *= f
        mat[3] *= f
        mat[4] *= f
        mat[9] = 640.0 + (mat[9] - 640.0) * f
        mat[10] = 360.0 + (mat[10] - 360.0) * f
    left, top, right, bottom = bbox_of_mat(mat, rect[2], rect[3])
    if right <= left or bottom <= top:
        return None
    return dict(name=name, mode=0, src=src, rect=rect, dw=right - left, dh=bottom - top,
                mat=[mat[0], mat[3], mat[1], mat[4], mat[9] - left, mat[10] - top],
                xy=[0, 0, 0, 0, 0, 0, 0, 0], bbox=[left, top, right, bottom])


def proj_case(name, src, rect, original_mat):
    xy = project_quad(original_mat, rect[2], rect[3])
    if xy is None:
        return None
    left, top, right, bottom = bbox_of(xy)
    if right <= left or bottom <= top:
        return None
    rel = [xy[i] - (left if i % 2 == 0 else top) for i in range(8)]
    return dict(name=name, mode=1, src=src, rect=rect, dw=right - left, dh=bottom - top,
                mat=[1, 0, 0, 1, 0, 0], xy=rel, bbox=[left, top, right, bottom])


def parse_trace_items(path: Path):
    raw = path.read_bytes().decode("utf-16-le")
    lines = [l for l in raw.splitlines() if l.startswith("T|")]
    items = []
    for line in lines:
        body = "|".join(line.split("|")[3:])
        for m in __import__("re").finditer(
                r"n=(\d+);src=[^;]*;rev=-?\d+;w=(\d+);h=(\d+);rect=([^;]*);mat=([^;]*);o=(\d+);b=(\d+)", body):
            w, h = int(m.group(2)), int(m.group(3))
            rect = [int(x) for x in m.group(4).split(",")]
            mat = [float(x) for x in m.group(5).split(",")]
            items.append(dict(n=int(m.group(1)), w=w, h=h, rect=rect, mat=mat))
    return items


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--round", default="R017-node-oracle")
    ap.add_argument("--atlas", type=int, default=2048)
    args = ap.parse_args()

    work = LOCAL / args.round
    if work.exists():
        shutil.rmtree(work)
    work.mkdir(parents=True)
    out = work / "oracle-out"
    out.mkdir()
    (out / "pixels").mkdir()
    (out / "sources").mkdir()

    # Synthetic sentinels (R016 failures) + actual c1 node transforms.
    p_sakura = "oracle/p_sakura.png"
    ec02 = "oracle/ec02.png"
    sakura_rect = [0, 0, 79, 66]
    ec02_rect = [100, 80, 640, 360]
    cases = [
        dict(name="projected_identity", mode=1, src=p_sakura, rect=sakura_rect, dw=79, dh=66,
             mat=[1, 0, 0, 1, 0, 0], xy=[0, 0, 79, 0, 79, 66, 0, 66], bbox=[0, 0, 79, 66]),
        dict(name="projected_fractional_translate", mode=1, src=p_sakura, rect=sakura_rect, dw=80, dh=67,
             mat=[1, 0, 0, 1, 0, 0], xy=[0.5, 0.25, 79.5, 0.25, 79.5, 66.25, 0.5, 66.25], bbox=[0, 0, 80, 67]),
        dict(name="projected_scaled_rotate", mode=1, src=p_sakura, rect=sakura_rect, dw=83, dh=80,
             mat=[1, 0, 0, 1, 0, 0], xy=[0.25, 4.5, 60.75, -3.5, 82.5, 70.25, 18.0, 80.0], bbox=[10, 0, 93, 80]),
        dict(name="projected_out_of_bounds_uv", mode=1, src=p_sakura, rect=[-7, -5, 79, 66], dw=74, dh=60,
             mat=[1, 0, 0, 1, 0, 0], xy=[0, 0, 72, 1, 74, 58, 2, 60], bbox=[2, 2, 76, 62]),
        dict(name="projected_thin_near_edge", mode=1, src=p_sakura, rect=sakura_rect, dw=78, dh=1,
             mat=[1, 0, 0, 1, 0, 0], xy=[0, 0, 78, 0, 78, 1, 0, 1], bbox=[0, 20, 78, 21]),
        dict(name="projected_ec02_crop_rotate", mode=1, src=ec02, rect=ec02_rect, dw=509, dh=291,
             mat=[1, 0, 0, 1, 0, 0], xy=[0, 0, 509, 35, 469, 291, 15, 271], bbox=[11, 9, 520, 300]),
        dict(name="affine_identity", mode=0, src=p_sakura, rect=sakura_rect, dw=79, dh=66,
             mat=[1, 0, 0, 1, 0, 0], xy=[0, 0, 0, 0, 0, 0, 0, 0], bbox=[0, 0, 79, 66]),
    ]
    for name, mat, rect in [
        ("affine_translate_fractional", [1, 0, 0, 0, 1, 0, 0, 0, 1, 0.5, 0.25, 0], sakura_rect),
        ("affine_scale_rotate", [0.62, -0.21, 0, 0.19, 0.71, 0, 0, 0, 1, 30.25, 12.5, 0], sakura_rect),
        ("affine_ec02_crop", [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0], ec02_rect),
    ]:
        c = affine_case(name, p_sakura if "ec02" not in name else ec02, rect, mat, project=False)
        if c:
            cases.append(c)

    # Actual c1 transforms (frame 1) through the production project scaling.
    if TRACE.exists():
        items = parse_trace_items(TRACE)
        picks = {}
        for it in items:
            if (it["w"], it["h"]) == (1280, 720) and "bg0" not in picks:
                picks["bg0"] = it
            if (it["w"], it["h"]) == (51, 61) and abs(it["mat"][6]) < 1e-12 and abs(it["mat"][7]) < 1e-12 and "aff51" not in picks:
                picks["aff51"] = it
            if (it["w"], it["h"]) == (79, 66) and (abs(it["mat"][6]) > 0 or abs(it["mat"][7]) > 0) and "proj79" not in picks:
                picks["proj79"] = it
            if (it["w"], it["h"]) == (79, 66) and abs(it["mat"][6]) < 1e-12 and abs(it["mat"][7]) < 1e-12 and "aff79" not in picks:
                picks["aff79"] = it
        for key, it in picks.items():
            c = affine_case("c1_transform_" + key, p_sakura if it["w"] < 100 else ec02,
                            it["rect"], it["mat"], project=True)
            if c:
                cases.append(c)

    # TJS case literal.
    lines = []
    for c in cases:
        lines.append(' %%[name:"%s",mode:%d,src:"%s",rect:[%d,%d,%d,%d],dw:%d,dh:%d,mat:[%s],xy:[%s]]'
                     % (c["name"], c["mode"], c["src"], *c["rect"], c["dw"], c["dh"],
                        ",".join(tjs_float(v) for v in c["mat"]),
                        ",".join(tjs_float(v) for v in c["xy"])))
    cases_tjs = "global.ORACLE_CASES=[\n" + ",\n".join(lines) + "\n];\n"
    (work / "cases.tjs").write_text(cases_tjs, encoding="utf-8")
    print("ORACLE cases", len(cases))

    build_id = "R017-ORACLE-" + time.strftime("%Y%m%d-%H%M%S")
    files, info, xp3, identity = builder.prepare_payload("host", work, build_id, fixture_path=str(FIXTURE))
    production = AUDIT / "krkr/system/qlie_abmp.ks"
    files["system/qlie_abmp.ks"] = production.read_bytes()
    files["oracle/cases.tjs"] = cases_tjs.encode("utf-8")
    files["oracle/p_sakura.png"] = P_SAKURA.read_bytes()
    files["oracle/ec02.png"] = EC02.read_bytes()
    xp3 = builder.write_data_xp3(files, work / "data.xp3")
    embedded_tjs_sha = hashlib.sha256(files["system/qlie_abmp.ks"]).hexdigest()

    run = work / "run"
    run.mkdir()
    shutil.copy2(ENGINE, run / "tvpwin32.exe")
    shutil.copytree(PLUGIN, run / "plugin")
    shutil.copy2(xp3["path"], run / "data.xp3")
    (run / "diag/r017-node-oracle/pixels").mkdir(parents=True)
    (run / "diag/r017-node-oracle").mkdir(exist_ok=True)

    stdout = (run / "stdout.txt").open("w", encoding="utf-8", errors="replace")
    stderr = (run / "stderr.txt").open("w", encoding="utf-8", errors="replace")
    proc = subprocess.Popen([str(run / "tvpwin32.exe")], cwd=str(run), stdout=stdout, stderr=stderr)
    try:
        code = wait_engine(proc, 240)
    except subprocess.TimeoutExpired:
        proc.kill()
        code = proc.wait()
    stdout.close()
    stderr.close()

    oracle_dir = run / "diag/r017-node-oracle"
    meta_path = oracle_dir / "meta.txt"
    ok = code == 0 and meta_path.is_file()
    meta = meta_path.read_text(encoding="utf-16") if meta_path.is_file() else ""
    if "ORACLE_END" not in meta:
        ok = False

    def hex_to_bgra(path: Path, w: int, h: int) -> bytes:
        rows = path.read_text(encoding="utf-16").splitlines()
        out = bytearray(w * h * 4)
        for y in range(h):
            row = rows[y]
            for x in range(w):
                v = int(row[x * 8:(x + 1) * 8], 16)
                o = (y * w + x) * 4
                out[o + 0] = v & 0xFF
                out[o + 1] = (v >> 8) & 0xFF
                out[o + 2] = (v >> 16) & 0xFF
                out[o + 3] = (v >> 24) & 0xFF
        return bytes(out)

    # Source metadata from the fixture.
    source_files = {}
    for line in meta.splitlines():
        if line.startswith("source="):
            name, path = line[len("source="):].split("|", 1)
            source_files[path] = name
    source_dims = {}
    for c in cases:
        if c["src"] not in source_dims:
            from PIL import Image
            im = Image.open(P_SAKURA if "sakura" in c["src"] else EC02)
            source_dims[c["src"]] = im.size
    src_raw_dir = work / "src-raw"
    src_raw_dir.mkdir()
    src_raw_path = {}
    for c in cases:
        sp = c["src"]
        if sp in src_raw_path:
            continue
        name = source_files[sp]
        w, h = source_dims[sp]
        raw = hex_to_bgra(oracle_dir / name, w, h)
        p = src_raw_dir / (Path(name).stem + ".raw")
        p.write_bytes(b"R17RAW1 %d %d\n" % (w, h) + raw)
        src_raw_path[sp] = str(p)

    # CPU oracle pixels.
    cpu_raw = {}
    for c in cases:
        p = oracle_dir / "pixels" / (c["name"] + ".txt")
        if not p.is_file():
            continue
        cpu_raw[c["name"]] = hex_to_bgra(p, c["dw"], c["dh"])

    # Harness case file.
    case_lines = []
    for c in cases:
        case_lines.append("%s|%d|%s|%d|%d|%s|%s|%s" % (
            c["name"], c["mode"], src_raw_path[c["src"]], c["dw"], c["dh"],
            ",".join(str(v) for v in c["rect"]),
            ",".join(tjs_float(v) for v in c["mat"]),
            ",".join(tjs_float(v) for v in c["xy"])))
    cases_txt = work / "cases.txt"
    cases_txt.write_text("\n".join(case_lines) + "\n", encoding="utf-8")

    harness = LOCAL / "r017-harness/r017_atlas_harness.exe"
    gpu_raw_dir = work / "gpu-raw"
    gpu_raw_dir.mkdir()
    harness_ok = False
    harness_out = ""
    if harness.is_file() and ok:
        hp = subprocess.run([str(harness), "--cases", str(cases_txt), "--out", str(gpu_raw_dir),
                             "--atlas", str(args.atlas)], capture_output=True, text=True)
        harness_ok = hp.returncode == 0
        harness_out = hp.stdout + hp.stderr

    results = []
    for c in cases:
        name = c["name"]
        cpu = cpu_raw.get(name)
        gp = gpu_raw_dir / (name + ".raw")
        plan = gpu_raw_dir / (name + ".plan.raw")
        if cpu is None or not gp.is_file():
            results.append(dict(name=name, tested=False, reason="missing cpu/gpu output"))
            continue
        gpu = gp.read_bytes()
        plan_bytes = plan.read_bytes() if plan.is_file() else b""
        n = min(len(cpu), len(gpu))
        diff_pixels = 0
        diff_channels = 0
        maxdiff = 0
        first = None
        for i in range(0, n, 4):
            a = cpu[i:i + 4]
            b = gpu[i:i + 4]
            if a != b:
                diff_pixels += 1
                for k in range(4):
                    d = abs(a[k] - b[k])
                    if d:
                        diff_channels += 1
                        maxdiff = max(maxdiff, d)
                if first is None:
                    px = (i // 4) % c["dw"]
                    py = (i // 4) // c["dw"]
                    first = dict(pixel=[px, py], cpu_bgra=list(a), gpu_bgra=list(b))
        plan_diff = 0
        plan_first = None
        for i in range(0, min(len(cpu), len(plan_bytes)), 4):
            a = cpu[i:i + 4]
            b = plan_bytes[i:i + 4]
            if a != b:
                plan_diff += 1
                if plan_first is None:
                    plan_first = dict(pixel=[(i // 4) % c["dw"], (i // 4) // c["dw"]],
                                      cpu_bgra=list(a), plan_bgra=list(b))
        results.append(dict(name=name, tested=True, mode=c["mode"], dw=c["dw"], dh=c["dh"],
                            bbox=c["bbox"], rect=c["rect"], mat=c["mat"], xy=c["xy"],
                            pixels=c["dw"] * c["dh"], diff_pixels=diff_pixels,
                            diff_channels=diff_channels, max_channel_diff=maxdiff,
                            first_diff=first, exact=diff_pixels == 0 and len(cpu) == len(gpu),
                            plan_diff_pixels=plan_diff, plan_first_diff=plan_first,
                            plan_exact=plan_diff == 0 and len(cpu) == len(plan_bytes)))

    report = dict(
        schema="R017-node-oracle-1",
        desktop_gl="32-bit WGL/OpenGL 3.3 compatibility context",
        note="Desktop GL node raster only; not Android GLES, not the KAG compositor, not phone performance.",
        production_tjs_sha256=sha256_path(production),
        embedded_production_tjs_sha256=embedded_tjs_sha,
        xp3_sha256=xp3["sha256"],
        fixture_sha256=sha256_path(FIXTURE),
        host_exit=code,
        oracle_ok=ok,
        harness_ok=harness_ok,
        harness_stdout=harness_out[-4000:],
        cases=results,
        exact=all(r.get("tested") and r.get("exact") for r in results),
    )
    (work / "report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(dict(exact=report["exact"], cases=len(results),
                          failed=[r["name"] for r in results if not r.get("exact")],
                          report=str(work / "report.json")), indent=2))
    for r in results:
        if r.get("tested") and not r.get("exact"):
            print(r["name"], "diff", r["diff_pixels"], "/", r["pixels"], "max", r["max_channel_diff"], r["first_diff"])
    return 0 if report["exact"] else 1


if __name__ == "__main__":
    raise SystemExit(main())