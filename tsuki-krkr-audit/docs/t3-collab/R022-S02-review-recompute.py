"""Read-only byte/input review and isolated exact patch replay. Run from repo root."""
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
AUDIT = ROOT / "tsuki-krkr-audit"
DOC = AUDIT / "docs/t3-collab"
ART = json.loads((DOC / "R022-S02-artifacts.json").read_text(encoding="utf-8"))

def digest(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def verify(item):
    p = Path(item["path"])
    assert p.stat().st_size == item["bytes"], str(p)
    assert digest(p) == item["sha256"].lower(), str(p)
    return {"path": str(p), "bytes": p.stat().st_size, "sha256": digest(p)}

records = [verify(ART["production"][k]) for k in ("before", "after", "patch")]
records += [verify(ART["input_fixture"]["source"]), verify(ART["cpu_reference"]["header"])]
case = json.loads((AUDIT / "r022s01-work/contract-results.json").read_text(encoding="utf-8"))["new-rec-4500"]
reg = case["reg"][0]
assert reg["node"] == "3" and reg["quad"] == "1"
assert reg["srchash"] == ART["input_fixture"]["source"]["sha256"]
assert list(map(float, reg["pts"].split(","))) == ART["input_fixture"]["pts_absolute"]
assert list(map(int, reg["clip"].split(","))) == ART["input_fixture"]["clip"]
assert list(map(int, reg["rect"].split(","))) == ART["input_fixture"]["rect"]
clip = ART["input_fixture"]["clip"]
xy = ART["input_fixture"]["xy_relative"]
assert all(abs(v - (ART["input_fixture"]["pts_absolute"][i] - clip[i % 2])) < 1e-10 for i, v in enumerate(xy))

original_cpu = (ROOT / ".local/r022s02/r022s02_cpu.rgba").read_bytes()
original_gpu = (ROOT / ".local/r022s02/r022s02_gpu.rgba").read_bytes()
rerun_cpu = (ROOT / ".local/r022s02-gpt-review/r022s02_cpu.rgba").read_bytes()
rerun_gpu = (ROOT / ".local/r022s02-gpt-review/r022s02_gpu.rgba").read_bytes()
assert len(original_cpu) == 57 * 23 * 4
assert original_cpu == original_gpu == rerun_cpu == rerun_gpu
alpha = original_cpu[3::4]
transparent_rgb = sum(original_cpu[i+3] == 0 and any(original_cpu[i:i+3]) for i in range(0, len(original_cpu), 4))

# Outside the parent repo: git apply inside a repo subdir can silently skip paths.
scratch = Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S02-gpt-patch-review")
scratch.mkdir(parents=True, exist_ok=True)
target = scratch / "common/visual/tsuki_title_gpu_gl.h"
target.parent.mkdir(parents=True, exist_ok=True)
before = Path(ART["production"]["before"]["path"]).read_bytes()
after = Path(ART["production"]["after"]["path"]).read_bytes()
target.write_bytes(before)
patch = str(Path(ART["production"]["patch"]["path"]).resolve())
for reverse, expected in ((False, after), (True, before)):
    args = ["git", "-c", "core.autocrlf=false", "apply", "-p1"]
    if reverse:
        args += ["-R"]
    subprocess.run(args + [patch], cwd=scratch, check=True, capture_output=True)
    assert target.read_bytes() == expected, "patch replay is not byte-exact"

evidence = {
    "verdict": "ACCEPT_SINGLE_PROJECTED_NODE_RAW_RASTER_ONLY",
    "hashes_verified": records,
    "input_bound_to_original_S01_registration": True,
    "independent_rebuild_command": "g++ -O2 -std=c++17 -DTSUKI_TITLE_GL_DESKTOP -o .local/r022s02/r022s02_gpt_harness.exe tsuki-krkr-audit/docs/t3-collab/r022s02/r022s02_raw_harness.cpp -ID:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual -lopengl32 -lgdi32 -luser32",
    "independent_rebuild_exit": 0,
    "independent_execution_exit": 0,
    "rebuild_binary_sha256": digest(ROOT / ".local/r022s02/r022s02_gpt_harness.exe"),
    "output_bytes": len(original_cpu),
    "cpu_gpu_and_independent_rerun_identical": True,
    "sha256": hashlib.sha256(original_cpu).hexdigest(),
    "channel_storage": "BGRA native memory order; .rgba filename does not imply swizzle; all four channels compared",
    "diff_pixels": 0, "max_channel_diff": 0,
    "alpha_distinct": len(set(alpha)), "alpha_min": min(alpha), "alpha_max": max(alpha),
    "alpha_zero_count": alpha.count(0), "transparent_nonzero_rgb_count": transparent_rgb,
    "forward_and_reverse_patch_byte_exact": True,
    "not_verified": ["other quads or full-precision game arguments", "GLES compilation or Android", "Layer registration/consumption", "composition/blend", "whole frame/fallback", "performance/APK"],
    "code_review_limits": ["double CPU vs float GPU can diverge for other inputs", "raw operation currently uploads its source each call; no texture cache/performance claim", "standalone GL pack/unpack buffer and sampler-object states not exercised; audit before engine integration"]
}
(DOC / "R022-S02-review-evidence.json").write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps({k: evidence[k] for k in ("verdict", "diff_pixels", "alpha_distinct", "transparent_nonzero_rgb_count", "forward_and_reverse_patch_byte_exact")}))
