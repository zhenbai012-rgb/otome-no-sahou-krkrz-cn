"""S04 independent table/GPU review plus targeted parent-fix failure/retry test."""
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOC = ROOT / "tsuki-krkr-audit/docs/t3-collab"
CORE = Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V = CORE / "common/visual"
OUT = ROOT / ".local/r022s04-gpt-review"
ART = json.loads((DOC / "R022-S04-artifacts.json").read_text(encoding="utf-8"))
FIX = json.loads((DOC / "R022-S04-gpt-fix.json").read_text(encoding="utf-8"))

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def run(args, name, cwd=ROOT):
    p = subprocess.run([str(a) for a in args], cwd=cwd, capture_output=True)
    (OUT / (name + ".log")).write_bytes(p.stdout + p.stderr)
    assert p.returncode == 0, (name, p.returncode, p.stderr[-1500:])
    return p.stdout.decode(errors="replace")

checked = []
for item in [ART["production"]["before"], ART["production"]["patch"], ART["cpu_tables"]["source"], *ART["cpu_tables"]["headers"]]:
    p = Path(item["path"])
    assert p.stat().st_size == item["bytes"] and sha(p) == item["sha256"]
    checked.append({"path": str(p), "sha256": sha(p)})
candidate = OUT / "s04-candidate.h"
assert sha(candidate) == ART["production"]["after"]["sha256"]
assert sha(FIX["file"]) == FIX["after_sha256"]
scratch = Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S04-gpt-patch-review")
target = scratch / "common/visual/tsuki_title_gpu_gl.h"
target.parent.mkdir(parents=True, exist_ok=True)
before = Path(ART["production"]["before"]["path"]).read_bytes()
target.write_bytes(before)
for patch, expected in [(Path(ART["production"]["patch"]["path"]), candidate.read_bytes()), (DOC / "R022-S04-gpt-fallback-upload.patch", Path(FIX["file"]).read_bytes())]:
    base = target.read_bytes()
    run(["git", "-c", "core.autocrlf=false", "apply", "-p1", patch], patch.stem+"-forward", scratch)
    assert target.read_bytes() == expected
    run(["git", "-c", "core.autocrlf=false", "apply", "-p1", "-R", patch], patch.stem+"-reverse", scratch)
    assert target.read_bytes() == base
    target.write_bytes(expected)

src = (DOC / "r022s04/r022s04_alpha_tables_harness.cpp").read_text(encoding="utf-8")
src = src.replace("static int g_teximage_calls, g_texsubimage_calls;", "static int g_teximage_calls, g_texsubimage_calls;\nstatic bool g_fail_fallback=false; static int g_fallback_attempts=0,g_bad_unpack=0;")
needle = "{ ++g_teximage_calls; real_glTexImage2D(target, level, internal, w, h, border, f, t, p); }"
assert needle in src
src = src.replace(needle, '''{ ++g_teximage_calls;
 if(internal==GL_RG8UI && w==1 && h==1){
   ++g_fallback_attempts; GLint row,px,rows;
   glGetIntegerv(GL_UNPACK_ROW_LENGTH,&row);glGetIntegerv(GL_UNPACK_SKIP_PIXELS,&px);glGetIntegerv(GL_UNPACK_SKIP_ROWS,&rows);
   if(row||px||rows)++g_bad_unpack;
   if(g_fail_fallback){g_fail_fallback=false;real_glTexImage2D(target,level,internal,-1,h,border,f,t,p);return;}
 }
 real_glTexImage2D(target, level, internal, w, h, border, f, t, p); }''')
needle = "    r2.Release(); r3.Release();"
assert needle in src
src = src.replace(needle, '''
    TsukiTitleGpuGl::Renderer retry;
    bool setup=retry.EnsureResources()&&retry.EnsureSurface(4,4);
    glPixelStorei(GL_UNPACK_ALIGNMENT,8);glPixelStorei(GL_UNPACK_ROW_LENGTH,9);
    glPixelStorei(GL_UNPACK_SKIP_PIXELS,2);glPixelStorei(GL_UNPACK_SKIP_ROWS,1);
    int attempt0=g_fallback_attempts;g_fail_fallback=true;
    bool first=setup&&retry.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop},4,4,true);
    GLint align,row,px,rows;
    glGetIntegerv(GL_UNPACK_ALIGNMENT,&align);glGetIntegerv(GL_UNPACK_ROW_LENGTH,&row);
    glGetIntegerv(GL_UNPACK_SKIP_PIXELS,&px);glGetIntegerv(GL_UNPACK_SKIP_ROWS,&rows);
    bool restored=align==8&&row==9&&px==2&&rows==1;
    bool second=retry.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop},4,4,true);
    int attempts=g_fallback_attempts-attempt0;
    std::printf("GPT_FALLBACK first=%d second=%d attempts=%d restored=%d bad_unpack=%d\\n",(int)first,(int)second,attempts,(int)restored,g_bad_unpack);
    if(first||!second||attempts!=2||!restored||g_bad_unpack)failures++;
    glPixelStorei(GL_UNPACK_ALIGNMENT,4);glPixelStorei(GL_UNPACK_ROW_LENGTH,0);
    glPixelStorei(GL_UNPACK_SKIP_PIXELS,0);glPixelStorei(GL_UNPACK_SKIP_ROWS,0);
    retry.Release();
    int old_uploads=r2.stats.alpha_table_uploads;
    r2.Release(); sop.type=12;sop.opacity=255;
    bool same=r2.EnsureResources()&&r2.EnsureSurface(4,4)&&r2.Composite(std::vector<TsukiTitleGpuGl::GlOp>{sop},4,4,true);
    int new_uploads=r2.stats.alpha_table_uploads-old_uploads;
    std::printf("GPT_SAME_RENDERER_RELEASE ok=%d uploads_delta=%d\\n",(int)same,new_uploads);
    if(!same||new_uploads!=1)failures++;
    r2.Release(); r3.Release();''')
cpp = OUT / "instrumented.cpp"
cpp.write_text(src, encoding="utf-8")
run(["gcc", "-O2", "-std=c11", "-c", V / "tvpgl.c", "-I"+str(V), "-I"+str(CORE/"common/base"), "-I"+str(CORE/"common"), "-I"+str(CORE/"common/tjs2"), "-o", OUT / "tvpgl.o"], "cpu-table-build")
logs, cases = {}, []
for mode, flags in (("desktop", ["-DTSUKI_TITLE_GL_DESKTOP"]), ("gles_source_on_desktop_driver", [])):
    d = OUT / mode
    d.mkdir(exist_ok=True)
    run(["g++", "-O2", "-std=c++17", *flags, "-o", d/"gpu.exe", cpp, OUT/"tvpgl.o", "-I"+str(V), "-I"+str(V/"gl"), "-I"+str(CORE/"common/base"), "-I"+str(CORE/"common/tjs2"), "-lopengl32", "-lgdi32", "-luser32", "-lm"], mode+"-build")
    log = run([d/"gpu.exe", "--src", ROOT/"tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp", "--out", d], mode+"-run")
    logs[mode] = log
    for name in ("case1_opaque", "case2_alpha_clip", "alpha256_gpu"):
        data = (d / (name+".rgba")).read_bytes()
        assert data == (ROOT/".local/r022s04"/(name+".rgba")).read_bytes()
        cases.append({"mode": mode, "case": name, "bytes": len(data), "sha256": hashlib.sha256(data).hexdigest(), "diff_pixels": 0})
evidence = {"verdict": "ACCEPT_RUNTIME_ALPHA_TABLE_GPU_WITH_PARENT_SMALL_FIX", "checked": checked,
            "patches_forward_reverse_byte_exact": True, "parent_fix": FIX, "cases": cases, "logs": logs,
            "gles_source_validation": "#version300es compiled and executed by NVIDIA desktop GL ES compatibility; not Android GLES driver/device", "not_verified": ["real title/native dispatch", "Android/native binding", "full-frame/fallback", "performance/APK"]}
(DOC / "R022-S04-review-evidence.json").write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print(json.dumps({"verdict":evidence["verdict"],"raw_outputs_match_original":True}))
print(logs["desktop"])
