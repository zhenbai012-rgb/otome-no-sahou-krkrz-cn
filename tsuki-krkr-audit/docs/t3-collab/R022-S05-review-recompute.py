"""S05 independent raw pixels, parameter/source binding, patch and helper review."""
import hashlib
import json
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
AUDIT = ROOT / "tsuki-krkr-audit"
DOC = AUDIT / "docs/t3-collab"
OUT = ROOT / ".local/r022s05-gpt-review"
OUT.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(AUDIT / "pipeline"))
from xp3_reader import XP3Reader

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def check(item):
    p = Path(item["path"])
    assert p.stat().st_size == item["bytes"] and sha(p) == item["sha256"]

def bmp(p):
    data = Path(p).read_bytes()
    assert data[:2] == b"BM"
    off = struct.unpack_from("<I", data, 10)[0]
    w, h = struct.unpack_from("<ii", data, 18)
    assert w == 1280 and abs(h) == 720 and struct.unpack_from("<H", data, 28)[0] == 32
    stride = w * 4
    assert len(data) >= off + stride * abs(h)
    return b"".join(data[off + (y if h < 0 else abs(h)-1-y)*stride:off + (y if h < 0 else abs(h)-1-y)*stride + stride] for y in range(abs(h)))

art = json.loads((DOC/"R022-S05-artifacts.json").read_text(encoding="utf-8"))
files = art["production"]["files"]
for item in files:
    check(item["before"])
    check(item["after"])
for k in ("shared_gl_before", "shared_gl_after", "native_patch", "tjs_patch"):
    check(art["production"][k])
for item in art["native_build"]["objects"] + [art["native_build"]["so"]]:
    check(item)
scratch = Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S05-gpt-patch-review")
for item in files:
    p = scratch/item["name"]
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_bytes(Path(item["before"]["path"]).read_bytes())
for kind, group in (("native_patch", files[:3]), ("tjs_patch", files[3:])):
    patch = art["production"][kind]["path"]
    for rev in (False, True):
        cmd = ["git", "-c", "core.autocrlf=false", "apply", "-p1"] + (["-R"] if rev else []) + [patch]
        subprocess.run(cmd, cwd=scratch, capture_output=True, check=True)
        for item in group:
            assert (scratch/item["name"]).read_bytes() == Path(item["before" if rev else "after"]["path"]).read_bytes()

s01 = json.loads((AUDIT/"r022s01-work/contract-results.json").read_text(encoding="utf-8"))
s05 = json.loads((AUDIT/"r022s05-work/contract-results.json").read_text(encoding="utf-8"))
frames, params = [], []
for name, case in s05.items():
    pose = case["pose"]
    current = bmp(Path(case["cap"])/"frame.bmp")
    base = s01[f"new-off-{pose}"]
    assert current == bmp(Path(base["cap"])/"frame.bmp")
    assert current == bmp(Path(s01[f"new-rec-{pose}"]["cap"])/"frame.bmp")
    # Inspect the actual tested XP3, not just current source or report metadata.
    archive = Path(case["case"])/"patch.xp3"
    xp = XP3Reader(archive.read_bytes())
    source = xp.read("system/qlie_abmp.ks").decode("utf-16").replace("\r\n", "\n")
    assert source == (AUDIT/"krkr/system/qlie_abmp.ks").read_text(encoding="utf-8").replace("\r\n", "\n")
    frames.append({"case":name,"sha256":hashlib.sha256(current).hexdigest(),"diff_bytes":0,"alpha_min":min(current[3::4]),"nonopaque":sum(x!=255 for x in current[3::4]),"patch_sha256":sha(archive),"state":case["state"]})
    if case["mode"] == "quadstub":
        cpu = [r for r in base["trace"] if r["type"] == "Q"]
        assert len(cpu) == len(case["qreg"])
        for a,b in zip(cpu,case["qreg"]):
            for field in ("rect","clip","opa","blend"):
                assert a[field] == b[field]
            assert list(map(float,a["pts"].split(","))) == list(map(float,b["quad"].split(",")))
            assert a["srchash"] == b["srchash"] == sha(Path(case["cap"])/b["src"])
        params.append({"pose":pose,"CPU_quad_calls":len(cpu),"new_entry_calls":len(case["qreg"]),"all_values_and_source_hashes_exact":True})

exe = OUT/"helper.exe"
p = subprocess.run(["g++","-O2","-std=c++17","-o",str(exe),str(DOC/"r022s05/r022s05_contract_check.cpp"),"-ID:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual"],capture_output=True)
assert p.returncode == 0,p.stderr
p = subprocess.run([str(exe)],capture_output=True)
(OUT/"helper.log").write_bytes(p.stdout+p.stderr)
assert p.returncode == 0 and b"PASS=1" in p.stdout
evidence = {"verdict":"ACCEPT_PROJECTED_REGISTRATION_CONTRACT_WITH_LIMITS","patches_both_directions_byte_exact":True,"actual_tested_xp3_source_matches":True,"frames":frames,"params":params,"helper_log":p.stdout.decode(errors="replace"),"native_objects_and_so_hashes_verified":True,
    "limits":["native entry not executed; TJS receiver is a stub", "same-frame bitmap pointers are non-owning and not yet consumed; ownership needed before GPU use", "integer source rect only; native int conversion not validated for general fractional rectangles", "9000 failed=1 and resize counter difference retained; not full resource equivalence", "generation cleanup reviewed as source, not executed device state machine", "no whole-frame/device/performance/APK"]}
(DOC/"R022-S05-review-evidence.json").write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print(json.dumps({"verdict":evidence["verdict"],"cases":len(frames),"parameters":params}))
