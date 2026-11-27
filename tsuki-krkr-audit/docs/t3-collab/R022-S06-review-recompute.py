"""S06 independent patch/raw review; run the actual adapter corner assignment."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOC = ROOT / "tsuki-krkr-audit/docs/t3-collab"
CORE = Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V = CORE / "common/visual"
OUT = ROOT / ".local/r022s06-gpt-review"
ART = json.loads((DOC/"R022-S06-artifacts.json").read_text(encoding="utf-8"))
FIX = json.loads((DOC/"R022-S06-gpt-fix.json").read_text(encoding="utf-8"))

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def run(cmd, name, cwd=ROOT):
    p = subprocess.run([str(a) for a in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+".log")).write_bytes(p.stdout+p.stderr)
    assert p.returncode == 0,(name,p.stderr[-1500:])
    return p.stdout.decode(errors="replace")

scratch = Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S06-gpt-patch-review")
for f in ART["production"]["files"]:
    p = scratch/f["name"]
    p.parent.mkdir(parents=True,exist_ok=True)
    for k in ("before","after"):
        item = f[k]
        path = Path(item["path"])
        if k=="after" and f["name"]=="sdl3/visual/SDLOGLDrawDevice.cpp":
            path = OUT/"SDLOGLDrawDevice.cpp.candidate"
        if k=="after" and f["name"]=="common/visual/tsuki_title_gpu_gl.h":
            path = OUT/"tsuki_title_gpu_gl.h.candidate"
        assert path.stat().st_size == item["bytes"] and sha(path) == item["sha256"]
    p.write_bytes(Path(f["before"]["path"]).read_bytes())
patch = Path(ART["production"]["patch"]["path"])
assert sha(patch)==ART["production"]["patch"]["sha256"]
run(["git","-c","core.autocrlf=false","apply","-p1",patch],"candidate-forward",scratch)
for f in ART["production"]["files"]:
    assert sha(scratch/f["name"]) == f["after"]["sha256"]
run(["git","-c","core.autocrlf=false","apply","-p1","-R",patch],"candidate-reverse",scratch)
for f in ART["production"]["files"]:
    assert sha(scratch/f["name"]) == f["before"]["sha256"]
p = scratch/"sdl3/visual/SDLOGLDrawDevice.cpp"
p.write_bytes((OUT/"SDLOGLDrawDevice.cpp.candidate").read_bytes())
glp = scratch/"common/visual/tsuki_title_gpu_gl.h"
glp.write_bytes((OUT/"tsuki_title_gpu_gl.h.candidate").read_bytes())
run(["git","-c","core.autocrlf=false","apply","-p1",DOC/"R022-S06-gpt-wiring.patch"],"parent-forward",scratch)
assert sha(p)==FIX["after_sha256"]
assert sha(glp)==FIX["shared_gl_fix"]["after_sha256"]
run(["git","-c","core.autocrlf=false","apply","-p1","-R",DOC/"R022-S06-gpt-wiring.patch"],"parent-reverse",scratch)
assert sha(p)==FIX["before_sha256"]
assert sha(glp)==FIX["shared_gl_fix"]["before_sha256"]

device = Path(FIX["file"]).read_text(encoding="utf-8")
assignment = re.search(r"std::memcpy\(op\.proj_quad, pit->leaf\.[a-z_]+, sizeof\(op\.proj_quad\)\);",device).group()
assert "leaf.local_quad" in assignment
assert "!Render.HasAlphaTables()" in device and "Render.SetAlphaTables(TVPOpacityOnOpacityTable, TVPNegativeMulTable)" in device
replay = device[device.index("    void ReplayAll()") :]
assert "bmAlphaOnAlpha, op.opacity, false);" in replay.split("if (op.petal)")[0]

src = (DOC/"r022s06/r022s06_consumer_harness.cpp").read_text(encoding="utf-8")
adapter = '''
static bool ReviewedAdapterCorners(double *out){
    struct Rec { TsukiTitleGpu::ProjectedLeaf leaf; } rec;
    auto pit=&rec;
    struct Tmp { double proj_quad[8]; } op;
    double absolute[8]={1169.82413403235,695.76047482236,1209.56498291589,684.416800970168,1225.53498063149,695.195485547374,1186.04689281159,706.118813525955};
    bool ok=TsukiTitleGpu::BuildProjectedLeaf(reinterpret_cast<tTVPBaseBitmap*>(1),reinterpret_cast<tTVPBaseBitmap*>(2),0,0,79,66,absolute,1169,684,1226,707,255,0,rec.leaf);
    ADAPTER_ASSIGNMENT
    std::memcpy(out,op.proj_quad,sizeof(op.proj_quad));return ok;
}
'''.replace("ADAPTER_ASSIGNMENT",assignment)
src = src.replace("int main(int argc, char **argv)",adapter+"\nint main(int argc, char **argv)")
src = src.replace("const int NW = 57, NH = 23, W = 120, H = 80;", "const int NW = 57, NH = 23, W = 120, H = 80;\n    double adapter_quad[8];if(!ReviewedAdapterCorners(adapter_quad))return 5;")
src = src.replace("BuildProjectedGlOp(srcv, NW, NH, kQuad", "BuildProjectedGlOp(srcv, NW, NH, adapter_quad")
cpp = OUT/"adapter-check.cpp"
cpp.write_text(src,encoding="utf-8")
run(["gcc","-O2","-std=c11","-c",V/"tvpgl.c","-I"+str(V),"-I"+str(CORE/"common/base"),"-I"+str(CORE/"common"),"-I"+str(CORE/"common/tjs2"),"-o",OUT/"tvpgl.o"],"cpu-table-build")
run(["g++","-O2","-std=c++17","-DTSUKI_TITLE_GL_DESKTOP","-o",OUT/"gpu.exe",cpp,OUT/"tvpgl.o","-I"+str(V),"-I"+str(V/"gl"),"-I"+str(CORE/"common/base"),"-I"+str(CORE/"common/tjs2"),"-lopengl32","-lgdi32","-luser32","-lm"],"gpu-build")
log = run([OUT/"gpu.exe","--src",ROOT/"tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp","--out",OUT],"gpu-run")
cases=[]
for name in ("case1_full","case2_clip"):
    cpu=(OUT/(name+"_cpu.rgba")).read_bytes()
    gpu=(OUT/(name+"_gpu.rgba")).read_bytes()
    assert len(cpu)==120*80*4 and cpu==gpu==(ROOT/".local/r022s06"/(name+"_gpu.rgba")).read_bytes()
    cases.append({"case":name,"diff_pixels":0,"sha256":hashlib.sha256(gpu).hexdigest()})
build=json.loads((DOC/"R022-S06-gpt-build.json").read_text(encoding="utf-8"))
assert build["exit"]==0 and sha(build["so"])==build["sha256"]
evidence={"verdict":"PARTIAL_KERNEL_ACCEPTED_DEVICE_CONSUMER_NEEDS_REPLAY_REWORK","patches_byte_exact":True,"parent_small_fix":FIX,"parent_incremental_native_build":build,"adapter_assignment_extracted_from_production":assignment,"cases":cases,"gpu_log":log,
    "not_accepted":["original native consumer wiring", "unsupported SubmitLayer early return loses CPU replay op", "host replay simulation is identical hand-built CPU sequences, not production ReplayAll", "non-overlap overlay in separate Composite does not prove batch/order", "native/device execution and performance"],
    "test_scope":"shared helper/GPU kernel plus source-extracted assignment, not native class runtime"}
batch_path = DOC/"R022-S06-gpt-batch-check.json"
if batch_path.exists():
    evidence["overlapping_batch_kernel_sanity_only"] = json.loads(batch_path.read_text(encoding="utf-8"))
(DOC/"R022-S06-review-evidence.json").write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print(json.dumps({"verdict":evidence["verdict"],"cases":cases}))
print(log)
