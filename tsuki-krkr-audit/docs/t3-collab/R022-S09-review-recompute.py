"""Independent S09 patch replay, full-channel comparison, shared-component run."""
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOC = ROOT / "tsuki-krkr-audit/docs/t3-collab"
CORE = Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V = CORE / "common/visual"
OUT = ROOT / ".local/r022s09-gpt-review"
OUT.mkdir(parents=True, exist_ok=True)
ART = json.loads((DOC / "R022-S09-artifacts.json").read_text(encoding="utf-8"))
FIX = json.loads((DOC / "R022-S09-gpt-fix.json").read_text(encoding="utf-8"))

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def run(cmd, name, cwd=ROOT):
    p = subprocess.run([str(x) for x in cmd], cwd=cwd, capture_output=True)
    (OUT / (name + ".log")).write_bytes(p.stdout + p.stderr)
    assert p.returncode == 0, (name, p.stderr[-1800:])
    return p.stdout.decode(errors="replace")

scratch = OUT / "patch-replay"
scratch.mkdir(exist_ok=True)
for f in FIX["files"]:
    assert sha(f["candidate_snapshot"]) == f["before_sha256"]
    assert sha(f["file"]) == f["after_sha256"]
    p = scratch / f["name"]
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_bytes(Path(f["candidate_snapshot"]).read_bytes())
# Reverse/forward S09 itself, including deletion/creation of the new header.
patch = DOC / "R022-S09-native-frame-adapter.patch"
assert sha(patch) == "41c1801a5a0d548317c203b3608432a1881e1eaed50298a4d369b2b1d5cfc193"
run(["git", "-c", "core.autocrlf=false", "apply", "-p1", "-R", patch], "child-reverse", scratch)
assert not (scratch / "common/visual/tsuki_title_gpu_frame.h").exists()
assert sha(scratch / "sdl3/visual/SDLOGLDrawDevice.cpp") == "cb0e12086308de919ff91472b82a1231211f249450927575d7dc095f560d9c2f"
run(["git", "-c", "core.autocrlf=false", "apply", "-p1", patch], "child-forward", scratch)
for f in FIX["files"]:
    assert sha(scratch / f["name"]) == f["before_sha256"]
parent = DOC / "R022-S09-gpt-cleanup-stats.patch"
for reverse in (False, True):
    run(["git", "-c", "core.autocrlf=false", "apply", "--unidiff-zero", "-p1", *(["-R"] if reverse else []), parent], "parent-" + str(reverse), scratch)
    for f in FIX["files"]:
        assert sha(scratch / f["name"]) == f["before_sha256" if reverse else "after_sha256"]

src = (DOC / "r022s09/r022s09_shared_frame_harness.cpp").read_text(encoding="utf-8")
extra = r'''
    // Independent valid-first/invalid-second rejection, then reuse after providers die.
    {
        HostBitmap bm(N);
        auto good = make_normal(26,22,32,32,&bm,255);
        auto bad = good; bad.opacity=256;
        TsukiTitleGpuFrame::FrameItem items[2]={good,bad};
        TsukiTitleGpuFrame::FrameInput in;
        in.items=items;in.count=2;in.opacity_table=TVPOpacityOnOpacityTable;
        in.negative_table=TVPNegativeMulTable;
        std::string err;int d0=r.stats.draws;
        bool ok=assembler.Render(r,W,H,in,false,&err);
        std::printf("GPT_PARTIAL_REJECT accepted=%d draws_delta=%d\n",int(ok),r.stats.draws-d0);
        if(ok||r.stats.draws!=d0)failures++;
    }
    {
        HostBitmap bm(N);
        auto it=make_normal(26,22,32,32,&bm,128);
        TsukiTitleGpuFrame::FrameInput in;
        in.items=&it;in.count=1;in.opacity_table=TVPOpacityOnOpacityTable;
        in.negative_table=TVPNegativeMulTable;
        if(!UploadSurface(r,W,H,bg.bgra))return 3;
        std::string err;auto cpu=bg.bgra;std::vector<uint8_t>gpu;
        bool ok=assembler.Render(r,W,H,in,false,&err);
        if(ok)ok=ReadSurface(r,W,H,gpu);
        cpu_opa(cpu,W,N.bgra,32,26,22,0,0,32,32,128);
        int d=diff_bytes(cpu,gpu);
        WriteRaw(outdir+"reuse_cpu.rgba",cpu);WriteRaw(outdir+"reuse_gpu.rgba",gpu);
        std::printf("GPT_REUSE ok=%d diff=%d\n",int(ok),d);
        if(!ok||d)failures++;
    }
'''
needle = '    std::printf("table_uploads=%d table_bytes=%d gl_errors=%d live=%d\\n",'
assert src.count(needle) == 1
src = src.replace(needle, extra + "\n" + needle)
cpp = OUT / "review_harness.cpp"
cpp.write_text(src, encoding="utf-8")
incs = ["-I" + str(p) for p in (V, V / "gl", CORE / "common/base", CORE / "common", CORE / "common/tjs2")]
run(["gcc", "-O2", "-std=c11", "-c", V / "tvpgl.c", *incs, "-o", OUT / "tvpgl.o"], "tables-build")
run(["g++", "-O2", "-std=c++17", "-DTSUKI_TITLE_GL_DESKTOP", "-o", OUT / "review.exe", cpp, OUT / "tvpgl.o", *incs, "-lopengl32", "-lgdi32", "-luser32", "-lm"], "host-build")
log = run([OUT / "review.exe", "--src", ROOT / "tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp", "--out", OUT], "host-run")
assert "GPT_PARTIAL_REJECT accepted=0 draws_delta=0" in log
assert "GPT_REUSE ok=1 diff=0" in log
assert "gl_errors=0 live=0" in log
raw = {}
for name in ("shared_opa0", "shared_opa128", "shared_opa255", "shared_overlap", "reuse"):
    a = (OUT / (name + "_cpu.rgba")).read_bytes()
    b = (OUT / (name + "_gpu.rgba")).read_bytes()
    assert len(a) == len(b) == 120*80*4
    d = sum(x != y for x,y in zip(a,b))
    assert d == 0
    raw[name] = {"bytes":len(a), "different_bytes":d, "sha256":hashlib.sha256(a).hexdigest()}
for item in ART["host"]["normal_only"] + [ART["host"]["overlap"]]:
    for k in ("cpu", "gpu"):
        assert sha(item[k]["path"]) == item[k]["sha256"]
    assert Path(item["cpu"]["path"]).read_bytes() == Path(item["gpu"]["path"]).read_bytes()
evidence = {
    "verdict":"ACCEPT_SHARED_FRAME_ASSEMBLY_POSITIVE_PITCH_WITH_LIMITS",
    "patch_replay":True,"parent_patch_replay":True,
    "original_native_build_hashes_verified_before_parent_build": FIX["original_native_build_hashes_verified"],
    "raw":raw,"partial_reject_zero_draw":True,"reuse_after_reject":True,
    "parent_fixes":FIX,"host_log":str(OUT / "host-run.log"),
    "production_blocker":"GetPitchBytes is negative; FrameAssembler rejects <=0 and Upload cannot accept negative GL_UNPACK_ROW_LENGTH",
    "native_executed":False,"android_verified":False,"performance_accepted":False
}
build = DOC / "R022-S09-gpt-build.json"
if build.exists():
    evidence["native_build"] = json.loads(build.read_text(encoding="utf-8"))
(DOC / "R022-S09-review-evidence.json").write_text(json.dumps(evidence,indent=2)+"\n",encoding="utf-8")
print(json.dumps({"patch_replay":True,"raw":raw,"partial_reject":True,"reuse":True}))
