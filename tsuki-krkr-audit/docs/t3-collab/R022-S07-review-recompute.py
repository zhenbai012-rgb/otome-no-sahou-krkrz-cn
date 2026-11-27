"""Independent S07 raw/patch review, measured callbacks and ordinary-size wiring."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DOC = ROOT / "tsuki-krkr-audit/docs/t3-collab"
CORE = Path("D:/Dev/TsukiAndroid/krkrz_dev/src/core")
V = CORE / "common/visual"
OUT = ROOT / ".local/r022s07-gpt-review"
ART = json.loads((DOC/"R022-S07-artifacts.json").read_text(encoding="utf-8"))
FIX = json.loads((DOC/"R022-S07-gpt-fix.json").read_text(encoding="utf-8"))

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(a) for a in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+".log")).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1500:])
    return p.stdout.decode(errors="replace")

scratch=Path("D:/Dev/TsukiAndroid/hotspot-gpu-night/R022-S07-gpt-patch-review")
for f in ART["production"]["files"]:
    path=scratch/f["name"]
    path.parent.mkdir(parents=True,exist_ok=True)
    for kind in ("before","after"):
        item=f[kind]
        if item is None:
            if path.exists(): path.unlink()
            continue
        src=OUT/"SDLOGLDrawDevice.cpp.candidate" if kind=="after" and f["name"]=="sdl3/visual/SDLOGLDrawDevice.cpp" else Path(item["path"])
        assert src.stat().st_size==item["bytes"] and sha(src)==item["sha256"]
    if f["before"] is not None: path.write_bytes(Path(f["before"]["path"]).read_bytes())
patch=Path(ART["production"]["patch"]["path"])
assert sha(patch)==ART["production"]["patch"]["sha256"]
for reverse in (False,True):
    run(["git","-c","core.autocrlf=false","apply","-p1",*(["-R"] if reverse else []),patch],"patch-"+str(reverse),scratch)
    for f in ART["production"]["files"]:
        exp=f["before" if reverse else "after"]
        assert (not (scratch/f["name"]).exists()) if exp is None else sha(scratch/f["name"])==exp["sha256"]
target=scratch/"sdl3/visual/SDLOGLDrawDevice.cpp"
target.write_bytes((OUT/"SDLOGLDrawDevice.cpp.candidate").read_bytes())
run(["git","-c","core.autocrlf=false","apply","-p1",DOC/"R022-S07-gpt-dest-size.patch"],"parent-forward",scratch)
assert sha(target)==FIX["after_sha256"]
run(["git","-c","core.autocrlf=false","apply","-p1","-R",DOC/"R022-S07-gpt-dest-size.patch"],"parent-reverse",scratch)
assert sha(target)==FIX["before_sha256"]

# Compile actual TitleOp declaration, actual SubmitLayer initialization, and
# actual ReplayAll metadata assembly as fragments. This is not native runtime.
device=Path(FIX["file"]).read_text(encoding="utf-8")
decl=re.search(r"    struct TitleOp\n    \{.*?\n    \};",device,re.S).group()
init=device[device.index("        TitleOp op;"):device.index("        auto pit =")]
assembly=re.search(r"            TsukiTitleGpu::OrderedSubmit s;.*?            order.push_back\(s\);",device,re.S).group()
test='''#include <memory>\n#include <vector>\n#include <cstdio>\n#include "tsuki_title_gpu.h"\n#include "tsuki_title_replay.h"\nusing TsukiTitleGpu::AffineRow;\n'''+decl+'''
struct Rect {int get_width()const{return 16;}int get_height()const{return 16;}};
int main(){Rect dest;std::vector<TitleOp> Ops;
for(int i=0;i<3;++i){__INIT_BLOCK__ op.clip_w=op.clip_h=16;Ops.push_back(op);}
std::vector<TsukiTitleGpu::OrderedSubmit> order;
for(size_t i=0;i<Ops.size();++i){const TitleOp &op=Ops[i];ASSEMBLY}
int calls=0;bool ok=TsukiTitleGpu::DispatchOrdered(order,[&](const TsukiTitleGpu::OrderedSubmit&){++calls;return true;});
std::printf("ACTUAL_INIT ok=%d ordinary_calls=%d width=%d height=%d\\n",(int)ok,calls,order[0].dest_w,order[0].dest_h);return ok&&calls==3?0:1;}
'''.replace("__INIT_BLOCK__",init).replace("ASSEMBLY",assembly)
cpp=OUT/"ordinary-size.cpp"
cpp.write_text(test,encoding="utf-8")
run(["g++","-O2","-std=c++17","-o",OUT/"ordinary.exe",cpp,"-I"+str(V)],"ordinary-build")
init_log=run([OUT/"ordinary.exe"],"ordinary-run")

# The original harness prints literal ledger_calls=3; independently measure it.
src=(DOC/"r022s07/r022s07_ordered_harness.cpp").read_text(encoding="utf-8")
src=src.replace("int main(int argc, char **argv)","static int review_last_calls=0;\nint main(int argc, char **argv)")
src=src.replace("return std::make_pair(ok, out);","review_last_calls=calls;return std::make_pair(ok, out);")
src=src.replace("(int)ok, d_gpu, d_replay, 3,", "(int)ok, d_gpu, d_replay, review_last_calls,")
src=src.replace("(int)b128_build, 3, d128", "(int)b128_build, review_last_calls, d128")
src=src.replace("(int)fail_ok, 3, dfail", "(int)fail_ok, review_last_calls, dfail")
cpp=OUT/"measured.cpp"
cpp.write_text(src,encoding="utf-8")
run(["gcc","-O2","-std=c11","-c",V/"tvpgl.c","-I"+str(V),"-I"+str(CORE/"common/base"),"-I"+str(CORE/"common"),"-I"+str(CORE/"common/tjs2"),"-o",OUT/"tvpgl.o"],"table-build")
run(["g++","-O2","-std=c++17","-DTSUKI_TITLE_GL_DESKTOP","-o",OUT/"gpu.exe",cpp,OUT/"tvpgl.o","-I"+str(V),"-I"+str(V/"gl"),"-I"+str(CORE/"common/base"),"-I"+str(CORE/"common/tjs2"),"-lopengl32","-lgdi32","-luser32","-lm"],"gpu-build")
log=run([OUT/"gpu.exe","--src",ROOT/"tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp","--out",OUT],"gpu-run")
files={}
for name in ("valid_gpu","valid_replay","valid_direct","opa128_replay","opa128_direct","fail_replay"):
    p=OUT/(name+".rgba")
    assert p.read_bytes()==(ROOT/".local/r022s07"/(name+".rgba")).read_bytes() and p.stat().st_size==38400
    files[name]=sha(p)
assert files["valid_gpu"]==files["valid_replay"]==files["valid_direct"]==files["fail_replay"]
assert files["opa128_replay"]==files["opa128_direct"]
evidence={"verdict":"ACCEPT_ORDERED_DISPATCH_WITH_PARENT_SIZE_FIX","patches_byte_exact":True,"parent_small_fix":FIX,"ordinary_adapter_fragment_log":init_log,"measured_gpu_cpu_log":log,"raw_files":files,
    "limits":["BltImageForReplay compiled but not executed by WGL", "native SubmitLayer/ReplayAll state machine not executed", "host shared dispatch does not prove all real submissions/source lifetimes", "snapshot allocation failure and legacy affine replay not fully verified", "ordinary GPU target/blend routing still needs work", "no title/device/performance/APK"]}
(DOC/"R022-S07-review-evidence.json").write_text(json.dumps(evidence,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
print(init_log)
print(log)
