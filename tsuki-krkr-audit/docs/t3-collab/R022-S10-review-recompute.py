"""Reproduce signed-pitch patch and run the production frame component independently."""
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOC = ROOT / "tsuki-krkr-audit/docs/t3-collab"
CORE = Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V = CORE / "common/visual"
OUT = ROOT / ".local/r022s10-gpt-review"
OUT.mkdir(parents=True, exist_ok=True)
ART = json.loads((DOC / "R022-S10-artifacts.json").read_text(encoding="utf-8"))

def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd, name, cwd=ROOT):
    p = subprocess.run([str(x) for x in cmd], cwd=cwd, capture_output=True)
    (OUT / (name + ".log")).write_bytes(p.stdout+p.stderr)
    assert p.returncode == 0, (name, p.stderr[-1400:])
    return p.stdout.decode(errors="replace")

scratch = OUT / "patch-replay"
scratch.mkdir(exist_ok=True)
for f in ART["production"]["files"]:
    for k in ("before", "after"):
        x=f[k]; assert sha(x["path"]) == x["sha256"] and Path(x["path"]).stat().st_size == x["bytes"]
    p=scratch/f["name"];p.parent.mkdir(parents=True,exist_ok=True)
    p.write_bytes(Path(f["before"]["path"]).read_bytes())
patch=ART["production"]["patch"]
assert sha(patch["path"]) == patch["sha256"]
for reverse in (False,True):
    run(["git","-c","core.autocrlf=false","apply","-p1",*(["-R"] if reverse else []),patch["path"]],"patch-"+str(reverse),scratch)
    for f in ART["production"]["files"]: assert sha(scratch/f["name"]) == f["before" if reverse else "after"]["sha256"]
for x in ART["native_build"]["objects"]+[ART["native_build"]["so"]]:
    assert sha(x["path"]) == x["sha256"] and Path(x["path"]).stat().st_size == x["bytes"]

src=Path(ART["host"]["harness"]["path"]).read_text(encoding="utf-8")
assert sha(ART["host"]["harness"]["path"]) == ART["host"]["harness"]["sha256"]
checked=r'''
    int component_calls=0;
    auto checked_render=[&](const TsukiTitleGpuFrame::FrameInput &in,std::string *error){
        int rp=g_readpixels_calls,gt=g_getteximage_calls,fi=g_finish_calls;
        bool ok=assembler.Render(r,W,H,in,false,error);++component_calls;
        if(rp!=g_readpixels_calls||gt!=g_getteximage_calls||fi!=g_finish_calls)++failures;
        return ok;
    };
'''
assert src.count("    int failures = 0;") == 1
src=src.replace("assembler.Render(r, W, H, in, false, &err)","checked_render(in,&err)")
src=src.replace("    int failures = 0;","    int failures = 0;\n"+checked)
extra=r'''
    {
        int draw0=r.stats.draws;
        for(int p:{121,-121,(-2147483647-1)}){
            BadPitchBitmap bm(N,p);auto it=normal_item(bm,255);
            TsukiTitleGpuFrame::FrameInput in;in.items=&it;in.count=1;
            in.opacity_table=TVPOpacityOnOpacityTable;in.negative_table=TVPNegativeMulTable;
            std::string e;bool accepted=checked_render(in,&e);
            if(accepted||r.stats.draws!=draw0)++failures;
            std::printf("GPT_BAD_PITCH pitch=%d accepted=%d draws_delta=%d\n",p,int(accepted),r.stats.draws-draw0);
        }
    }
    std::printf("GPT_CALLS=%d GETTEX=%d FINISH=%d TEST_READS=%d failures=%d\n",component_calls,g_getteximage_calls,g_finish_calls,g_readpixels_calls,failures);
'''
src=src.replace("    r.Release();",extra+"\n    r.Release();")
cpp=OUT/"review.cpp";cpp.write_text(src,encoding="utf-8")
incs=["-I"+str(p) for p in (V,V/"gl",CORE/"common/base",CORE/"common",CORE/"common/tjs2")]
run(["gcc","-O2","-std=c11","-c",V/"tvpgl.c",*incs,"-o",OUT/"tvpgl.o"],"tables-build")
run(["g++","-O2","-std=c++17","-DTSUKI_TITLE_GL_DESKTOP","-o",OUT/"review.exe",cpp,OUT/"tvpgl.o",*incs,"-lopengl32","-lgdi32","-luser32","-lm"],"host-build")
log=run([OUT/"review.exe","--src",ROOT/"tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp","--out",OUT],"host-run")
assert "GETTEX=0 FINISH=0 TEST_READS=5 failures=0" in log
raw={}
for item in ART["host"]["normal"]+[ART["host"]["overlap"]]:
    a=Path(item["cpu"]["path"]);b=Path(item["gpu"]["path"])
    assert sha(a)==item["cpu"]["sha256"] and sha(b)==item["gpu"]["sha256"]
    newa=OUT/a.name;newb=OUT/b.name
    aa=newa.read_bytes();bb=newb.read_bytes();assert len(aa)==len(bb)==38400
    assert aa==bb==a.read_bytes()==b.read_bytes()
    raw[a.stem]={'bytes':len(aa),'different_bytes':0,'sha256':sha(newa)}
ev={'verdict':'ACCEPT_SIGNED_NATIVE_PITCH_FRAME_HOST_WITH_LIMITS','patch_forward_reverse':True,
    'current_native_object_library_hashes_verified':True,'raw':raw,
    'intermediate_readback_finish_calls':0,'final_test_readbacks':5,
    'extra_invalid_pitch':[121,-121,-2147483648],'host_log':str(OUT/'host-run.log'),
    'production_sha256':{f['name']:f['after']['sha256'] for f in ART['production']['files']},
    'native_build':ART['native_build'],'native_executed':False,'android_verified':False,'performance_accepted':False}
(DOC/'R022-S10-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'patch':True,'rgba_cases':len(raw),'extra_bad_pitch_rejected':True,'no_intermediate_readback':True}))
