"""S08 raw/patch review; execute actual ordinary assembly branch with stable views."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
DOC=ROOT/"tsuki-krkr-audit/docs/t3-collab"
CORE=Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V=CORE/"common/visual"
OUT=ROOT/".local/r022s08-gpt-review"
ART=json.loads((DOC/"R022-S08-artifacts.json").read_text(encoding="utf-8"))
FIX=json.loads((DOC/"R022-S08-gpt-fix.json").read_text(encoding="utf-8"))

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(a) for a in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+".log")).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1700:])
    return p.stdout.decode(errors="replace")

scratch=Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S08-gpt-patch-review")
for f in ART["production"]["files"]:
    p=scratch/f["name"];p.parent.mkdir(parents=True,exist_ok=True)
    for k in ("before","after"):
        item=f[k];q=OUT/"SDLOGLDrawDevice.cpp.candidate" if k=="after" and f["name"].endswith(".cpp") else Path(item["path"])
        assert q.stat().st_size==item["bytes"] and sha(q)==item["sha256"]
    p.write_bytes(Path(f["before"]["path"]).read_bytes())
patch=Path(ART["production"]["patch"]["path"])
assert sha(patch)==ART["production"]["patch"]["sha256"]
for rev in (False,True):
    run(["git","-c","core.autocrlf=false","apply","-p1",*(["-R"] if rev else []),patch],"patch-"+str(rev),scratch)
    for f in ART["production"]["files"]:assert sha(scratch/f["name"])==f["before" if rev else "after"]["sha256"]
p=scratch/"sdl3/visual/SDLOGLDrawDevice.cpp";p.write_bytes((OUT/"SDLOGLDrawDevice.cpp.candidate").read_bytes())
run(["git","-c","core.autocrlf=false","apply","-p1",DOC/"R022-S08-gpt-source-view.patch"],"parent-forward",scratch)
assert sha(p)==FIX["after_sha256"]
run(["git","-c","core.autocrlf=false","apply","-p1","-R",DOC/"R022-S08-gpt-source-view.patch"],"parent-reverse",scratch)
assert sha(p)==FIX["before_sha256"]

device=Path(FIX["file"]).read_text(encoding="utf-8")
decl=re.search(r"    struct TitleOp\n    \{.*?\n    \};",device,re.S).group()
start=device.index("            if (op.ordinary_alpha)");end=device.index("            if (op.projected)",start)
body=device[start:end]
assert "sources.push_back(sv)" in body and "BuildOrdinaryAlphaGlOp(sources.back()" in body
adapter='''
#include <memory>
class tTVPBaseBitmap {
const uint8_t *p;int pitch;
public:tTVPBaseBitmap(const uint8_t *b,int s):p(b),pitch(s){}
const void *GetScanLine(int y)const{return p+y*pitch;}int GetPitchBytes()const{return pitch;}
};
using TsukiTitleGpu::AffineRow;
using TsukiTitleGpuGl::SourceView;using TsukiTitleGpuGl::GlOp;
'''+decl+'''
static bool ActualOrdinaryAssembly(const std::vector<TitleOp>&Ops,std::vector<SourceView>&sources,std::vector<GlOp>&glops){
sources.reserve(Ops.size());glops.reserve(Ops.size());
for(size_t i=0;i<Ops.size();++i){const TitleOp &op=Ops[i];BODY}
return true;}
'''.replace("BODY",body)
src=(DOC/"r022s08/r022s08_ordinary_harness.cpp").read_text(encoding="utf-8")
src=src.replace("int main(int argc, char **argv)",adapter+"\nint main(int argc, char **argv)")
test='''
    Image N2=N;for(size_t i=0;i<N2.bgra.size();i+=4){N2.bgra[i]^=0xa5;N2.bgra[i+1]^=0x3c;}
    std::vector<TitleOp> observed(2);
    for(int i=0;i<2;++i){auto &o=observed[i];o.ordinary_alpha=true;
      o.src_hold=std::make_shared<tTVPBaseBitmap>((i?N2:N).bgra.data(),32*4);
      o.clip_w=o.clip_h=32;o.dest_x=i?40:nx;o.dest_y=i?26:ny;o.type=2;o.opacity=i?128:255;}
    std::vector<SourceView> sources;std::vector<GlOp> glops;
    bool assembled=ActualOrdinaryAssembly(observed,sources,glops);
    bool stable=assembled&&sources.size()==2&&glops.size()==2&&glops[0].src==&sources[0]&&glops[1].src==&sources[1];
    if(!stable)return 8;
    if(!UploadSurface(r,W,H,bg.bgra))return 3;
    bool agpu=r.Composite(glops,W,H,false);std::vector<uint8_t> apix;
    if(agpu)agpu=ReadSurface(r,W,H,apix);
    auto acpu=bg.bgra;cpu_alpha(acpu,W,N.bgra,32,nx,ny,0,0,32,32);
    cpu_alpha_opa(acpu,W,N2.bgra,32,40,26,0,0,32,32,128);
    int adiff=diff_bytes(acpu,apix);
    WriteRaw(outdir+"adapter_cpu.rgba",acpu);WriteRaw(outdir+"adapter_gpu.rgba",apix);
    std::printf("ACTUAL_ADAPTER stable=%d views=%d ops=%d gpu_ok=%d diff=%d\\n",(int)stable,(int)sources.size(),(int)glops.size(),(int)agpu,adiff);
    if(!agpu||adiff)failures++;
'''
src=src.replace("    TsukiTitleGpuGl::GlOp bad;",test+"\n    TsukiTitleGpuGl::GlOp bad;")
cpp=OUT/"adapter.cpp";cpp.write_text(src,encoding="utf-8")
run(["gcc","-O2","-std=c11","-c",V/"tvpgl.c","-I"+str(V),"-I"+str(CORE/"common/base"),"-I"+str(CORE/"common"),"-I"+str(CORE/"common/tjs2"),"-o",OUT/"tvpgl.o"],"table-build")
run(["g++","-O2","-std=c++17","-DTSUKI_TITLE_GL_DESKTOP","-o",OUT/"gpu.exe",cpp,OUT/"tvpgl.o","-I"+str(V),"-I"+str(V/"gl"),"-I"+str(CORE/"common/base"),"-I"+str(CORE/"common/tjs2"),"-lopengl32","-lgdi32","-luser32","-lm"],"gpu-build")
log=run([OUT/"gpu.exe","--src",ROOT/"tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp","--out",OUT],"gpu-run")
raw={}
for name in ("opa0","opa128","opa255","overlap","adapter"):
    cpu=(OUT/(name+"_cpu.rgba")).read_bytes();gpu=(OUT/(name+"_gpu.rgba")).read_bytes()
    assert len(cpu)==38400 and cpu==gpu
    if name!="adapter":assert gpu==(ROOT/".local/r022s08"/(name+"_gpu.rgba")).read_bytes()
    raw[name]={"sha256":hashlib.sha256(gpu).hexdigest(),"diff_pixels":0}
evidence={"verdict":"ACCEPT_ORDINARY_ALPHA_ROUTE_WITH_PARENT_VIEW_LIFETIME_FIX","patches_byte_exact":True,"parent_small_fix":FIX,"raw":raw,"gpu_log":log,
    "scope":"actual ordinary assembly source fragment plus shared renderer; stub bitmap only exposes fixture bytes/pitch, not native engine bitmap execution",
    "limits":["native SubmitLayer/ComposeGpu/ReplayAll not executed", "first table supply wiring only compiled/reviewed", "no full title/target-tree proof", "no Android/performance/APK"]}
(DOC/"R022-S08-review-evidence.json").write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print(log)
