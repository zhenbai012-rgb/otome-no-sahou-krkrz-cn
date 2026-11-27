"""Independent S03 patch/data review, instrumented GL rerun, real C oracle rebuild."""
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOC = ROOT / "tsuki-krkr-audit/docs/t3-collab"
CORE = Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V = CORE / "common/visual"
ART = json.loads((DOC / "R022-S03-artifacts.json").read_text(encoding="utf-8"))
OUT = ROOT / ".local/r022s03-gpt-review"
OUT.mkdir(parents=True, exist_ok=True)

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def run(args, name, cwd=ROOT):
    p = subprocess.run([str(a) for a in args], cwd=cwd, capture_output=True)
    (OUT / (name + ".log")).write_bytes(p.stdout + p.stderr)
    assert p.returncode == 0, (name, p.returncode, p.stderr[-1500:])
    return p.stdout.decode(errors="replace")

checked = []
def check(item):
    p = Path(item["path"])
    assert p.stat().st_size == item["bytes"] and sha(p) == item["sha256"].lower(), str(p)
    checked.append({"path": str(p), "sha256": sha(p)})
for k in ("before", "after", "patch"):
    item = ART["production"][k].copy()
    if k == "after":
        saved = OUT / "s03-candidate.h"
        if sha(item["path"]) == item["sha256"]:
            saved.write_bytes(Path(item["path"]).read_bytes())
        item["path"] = str(saved)  # preserve DSH candidate before the parent review fix
    check(item)
for item in ART["cpu_oracle"]["headers"] + ART["cpu_oracle"]["mapping_sources"]:
    check(item)
check(ART["cpu_oracle"]["tables_source"])

scratch = Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S03-gpt-patch-review")
target = scratch / "common/visual/tsuki_title_gpu_gl.h"
target.parent.mkdir(parents=True, exist_ok=True)
before = Path(ART["production"]["before"]["path"]).read_bytes()
after = (OUT / "s03-candidate.h").read_bytes()
target.write_bytes(before)
patch = Path(ART["production"]["patch"]["path"])
for flag, expected in (([], after), (["-R"], before)):
    run(["git", "-c", "core.autocrlf=false", "apply", "-p1", *flag, patch], "patch" + str(bool(flag)), scratch)
    assert target.read_bytes() == expected

# Intercept real calls; original report's stage_readbacks/node_cpu_upload fields
# are literals, not independent runtime instrumentation.
src = (DOC / "r022s03/r022s03_composite_harness.cpp").read_text(encoding="utf-8")
hooks = r'''
static int reviewRead=0, reviewGet=0, reviewFinish=0, reviewImage=0, reviewSub=0, reviewCpuNode=0;
static void APIENTRY ReviewRead(GLint x,GLint y,GLsizei w,GLsizei h,GLenum fmt,GLenum type,void* p){++reviewRead;glReadPixels(x,y,w,h,fmt,type,p);}
static void APIENTRY ReviewGet(GLenum t,GLint l,GLenum f,GLenum ty,void*p){++reviewGet;glGetTexImage(t,l,f,ty,p);}
static void APIENTRY ReviewFinish(){++reviewFinish;glFinish();}
static void APIENTRY ReviewImage(GLenum t,GLint l,GLint in,GLsizei w,GLsizei h,GLint b,GLenum f,GLenum ty,const void*p){if(p){++reviewImage;if(w==57&&h==23)++reviewCpuNode;}glTexImage2D(t,l,in,w,h,b,f,ty,p);}
static void APIENTRY ReviewSub(GLenum t,GLint l,GLint x,GLint y,GLsizei w,GLsizei h,GLenum f,GLenum ty,const void*p){if(p){++reviewSub;if(w==57&&h==23)++reviewCpuNode;}glTexSubImage2D(t,l,x,y,w,h,f,ty,p);}
#define glReadPixels ReviewRead
#define glGetTexImage ReviewGet
#define glFinish ReviewFinish
#define glTexImage2D ReviewImage
#define glTexSubImage2D ReviewSub
'''
src = src.replace('#include "tsuki_title_gpu_gl.h"', hooks + '\n#include "tsuki_title_gpu_gl.h"')
needle = "bool ok = r.Composite(ops, W, H, false);"
assert needle in src
src = src.replace(needle, '''reviewRead=reviewGet=reviewFinish=reviewImage=reviewSub=reviewCpuNode=0;
        bool ok = r.Composite(ops, W, H, false);
        std::printf("GPT_STAGE %s read=%d get=%d finish=%d image_data=%d sub_data=%d cpu_node=%d\\n", c.name, reviewRead,reviewGet,reviewFinish,reviewImage,reviewSub,reviewCpuNode);
        if(reviewRead||reviewGet||reviewFinish||reviewCpuNode||reviewImage+reviewSub!=1) ok=false;''')
src = src.replace("    r.Release();", '''
    TsukiTitleGpuGl::GlOp bad;
    bad.projected=true;bad.quad=kQuad;bad.raw_w=NW;bad.raw_h=NH;
    bad.src=&sv;bad.src_cw=79;bad.src_ch=66;
    bad.w=bad.clip_w=NW;bad.h=bad.clip_h=NH;bad.type=12;bad.opacity=128;
    int before_bad_draws=r.stats.raw_draws+r.stats.draws;
    bool bad_accepted=r.Composite(std::vector<TsukiTitleGpuGl::GlOp>{bad},W,H,false);
    int bad_draws=r.stats.raw_draws+r.stats.draws-before_bad_draws;
    std::printf("GPT_UNSUPPORTED accepted=%d draws=%d error=%s\\n",(int)bad_accepted,bad_draws,r.last_error.c_str());
    if(bad_accepted||bad_draws) failures++;
    r.Release();''')
cpp = OUT / "instrumented.cpp"
cpp.write_text(src, encoding="utf-8")
run(["g++", "-O2", "-std=c++17", "-DTSUKI_TITLE_GL_DESKTOP", "-o", OUT / "gpu.exe", cpp, "-I"+str(V), "-lopengl32", "-lgdi32", "-luser32"], "gpu-build")
source = ROOT / "tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp"
log = run([OUT / "gpu.exe", "--src", source, "--out", OUT], "gpu-run")
run(["gcc", "-O2", "-std=c11", "-c", V / "tvpgl.c", "-I"+str(V), "-I"+str(CORE/"common/base"), "-I"+str(CORE/"common"), "-I"+str(CORE/"common/tjs2"), "-o", OUT / "tvpgl.o"], "table-build")
run(["g++", "-O2", "-std=c++17", "-o", OUT / "cpu.exe", DOC / "r022s03/r022s03_cpu_kernel_oracle.cpp", OUT / "tvpgl.o", "-I"+str(V), "-I"+str(V/"gl"), "-I"+str(CORE/"common/base"), "-I"+str(CORE/"common/tjs2"), "-lm"], "cpu-build")
run([OUT / "cpu.exe", "--dir", OUT], "cpu-run")
cases = []
for i, name in enumerate(("case1_opaque", "case2_alpha_clip"), 1):
    cpu, gpu = (OUT / f"cpu{i}_kernel.rgba").read_bytes(), (OUT / f"{name}.rgba").read_bytes()
    original = (ROOT / f".local/r022s03/{name}.rgba").read_bytes()
    assert len(cpu) == 120 * 80 * 4 and cpu == gpu == original
    cases.append({"case": name, "bytes": len(cpu), "sha256": hashlib.sha256(cpu).hexdigest(), "diff_pixels": 0,
                  "alpha_distinct": len(set(cpu[3::4])), "alpha_zero": cpu[3::4].count(0),
                  "transparent_nonzero_rgb": sum(cpu[j+3]==0 and any(cpu[j:j+3]) for j in range(0,len(cpu),4))})
evidence = {"verdict": "ACCEPT_SINGLE_PROJECTED_COMPOSITE_AGAINST_CURRENT_C_REFERENCE_ONLY", "patch_replay_both_directions": True,
            "checked": checked, "independent_rebuild_and_gpu_cpu_execution": True, "cases": cases,
            "instrumented_log": log, "instrumented_source_sha256": sha(cpp),
            "limits": ["dfAlpha reference operation only; not actual title LayerManager destination/blend dispatch", "host-built float tables not verified against ARM64 runtime tables", "single projected node, not other quads", "no Android/device/frame-time/full-frame/fallback"]}
fix_path = DOC / "R022-S03-gpt-fix.json"
if fix_path.exists():
    fix = json.loads(fix_path.read_text(encoding="utf-8"))
    fixed = Path(fix["file"]).read_bytes()
    assert hashlib.sha256(fixed).hexdigest() == fix["after_sha256"]
    target.write_bytes(after)
    run(["git", "-c", "core.autocrlf=false", "apply", "-p1", DOC/"R022-S03-gpt-unsupported-opacity.patch"], "gpt-fix-forward", scratch)
    assert target.read_bytes() == fixed
    run(["git", "-c", "core.autocrlf=false", "apply", "-p1", "-R", DOC/"R022-S03-gpt-unsupported-opacity.patch"], "gpt-fix-reverse", scratch)
    assert target.read_bytes() == after
    evidence["parent_small_fix"] = fix
    evidence["unsupported_opacity_rejected_before_draw"] = "GPT_UNSUPPORTED accepted=0 draws=0" in log
    assert evidence["unsupported_opacity_rejected_before_draw"]
(DOC / "R022-S03-review-evidence.json").write_text(json.dumps(evidence, ensure_ascii=False, indent=2)+"\n",encoding="utf-8")
print(log)
print(json.dumps(cases))
