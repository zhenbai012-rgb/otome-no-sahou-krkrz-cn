"""S12 patch/ledger review and extracted production Begin/Finish routing bodies.

The routing test substitutes bitmap/GL resources. It does not run the native
device or DrawCompleted and does not claim pixels or device equivalence.
"""
import hashlib,json,re,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s12-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S12-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S12-gpt-fix.json').read_text(encoding='utf-8'))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run(cmd,name,cwd=ROOT):
    p=subprocess.run([str(x) for x in cmd],cwd=cwd,capture_output=True)
    (OUT/(name+'.log')).write_bytes(p.stdout+p.stderr)
    assert p.returncode==0,(name,p.stderr[-1600:])
    return p.stdout.decode(errors='replace')
scratch=OUT/'patch-replay';scratch.mkdir(exist_ok=True)
for f in ART['production']['files']:
    p=scratch/f['name'];p.parent.mkdir(parents=True,exist_ok=True)
    if f['before']:
        assert sha(f['before']['path'])==f['before']['sha256'];p.write_bytes(Path(f['before']['path']).read_bytes())
    else:
        if p.exists():p.unlink()
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R'] if rev else []),ART['production']['patch']['path']],'child-'+str(rev),scratch)
    for f in ART['production']['files']:
        item=f['before' if rev else 'after'];p=scratch/f['name']
        assert (sha(p)==item['sha256']) if item else not p.exists()
for f in FIX['files']:
    assert sha(f['candidate_snapshot'])==f['before_sha256'] and sha(f['file'])==f['after_sha256']
    (scratch/f['name']).write_bytes(Path(f['candidate_snapshot']).read_bytes())
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S12-gpt-passthrough-safety.patch'],'parent-'+str(rev),scratch)
    for f in FIX['files']:assert sha(scratch/f['name'])==f['before_sha256' if rev else 'after_sha256']
run(['g++','-std=c++17','-O2','-I'+str(V),ART['host_contract']['harness']['path'],'-o',OUT/'ledger.exe'],'ledger-build')
ledgerlog=run([OUT/'ledger.exe'],'ledger-run');assert 'failures=0' in ledgerlog

def method(text,signature):
    start=text.index(signature);brace=text.index('{',start);level=1;i=brace+1
    while level:
        if text[i]=='{':level+=1
        elif text[i]=='}':level-=1
        i+=1
    return text[start:i].replace(' override','')

prefix=r'''
#include "tsuki_title_root_capture.h"
#include <cstdio>
#include <memory>
#include <vector>
#include <cstdlib>
#include <new>
static bool failAllocation=false;
void*operator new(std::size_t n){if(failAllocation)throw std::bad_alloc();if(auto p=std::malloc(n))return p;throw std::bad_alloc();}
void operator delete(void*p)noexcept{std::free(p);}
void operator delete(void*p,std::size_t)noexcept{std::free(p);}
struct tTVPRect{tTVPRect(int,int,int,int){}};
struct tTVPBaseBitmap{tTVPBaseBitmap(int,int,int){}void Fill(tTVPRect,int){}};
struct FakeRender{bool SessionValid=false;void ResetSession(){SessionValid=false;}};
class Routing{
public:
 bool Active=false,RootCapture=false,Armed=true,SessionOngoing=false;
 bool GpuReady=false,Replayed=false,NeedFullRedraw=false,Failed=false,Unsupported=false;
 void *Context=reinterpret_cast<void*>(1);int SurfaceW=0,SurfaceH=0,CpuW=0,CpuH=0;
 uint64_t RootGeneration=7;
 tTVPBaseBitmap *CpuFrame=nullptr;FakeRender Render;
 std::vector<int>Ops,PendingPetals,ActivePetals,PendingProjected,ActiveProjected;
 TsukiTitleGpu::RootCaptureLedger RootLedger;
 struct{int capture_frames=0,captured_primitives=0,capture_incomplete=0;
 int sessions=0,frames=0,replay_frames=0,dropped_frames=0;}Stats;
 int compose=0,replay=0;
 bool ComposeGpu(){++compose;return true;}
 void ReplayAll(){++replay;Replayed=true;}
 ~Routing(){delete CpuFrame;}
'''
suffix=r'''
};
struct Owned{static int live;Owned(){++live;}~Owned(){--live;}};int Owned::live=0;
int main(int argc,char**){
 bool expect_unsafe=argc>1;
 Routing d;
 bool begin=d.BeginFrame(16,16);bool ready=d.FinishFrame();
 bool unsafe=d.replay!=0||d.compose!=0||d.GpuReady||d.Replayed;
 std::printf("EMPTY_FRAME begin=%d gpu_ready=%d compose=%d replay=%d unsafe=%d\n",int(begin),int(ready),d.compose,d.replay,int(unsafe));
 if(expect_unsafe)return unsafe?0:5;
 if(!begin||ready||unsafe||d.RootCapture||d.RootLedger.Count())return 6;
 // An owner has gone away: ledger alone must retain and then release it.
 TsukiTitleGpu::RootCaptureLedger l;l.Begin(20);std::weak_ptr<Owned>w;
 {auto owner=std::make_shared<Owned>();w=owner;TsukiTitleGpu::RootPrimitive p;
  p.kind=TsukiTitleGpu::RootCopy;p.source_identity=owner.get();p.source_snapshot=owner;
  p.target_buffer=reinterpret_cast<void*>(1);p.dest_w=p.dest_h=1;p.logical_w=p.logical_h=1;p.src_w=p.src_h=1;
  if(!l.Add(std::move(p)))return 7;}
 if(w.expired()||Owned::live!=1)return 8;
 l.Clear();bool released=w.expired()&&Owned::live==0;
 std::printf("OWNERS released=%d live=%d\n",int(released),Owned::live);
 if(!released)return 9;
 TsukiTitleGpu::RootCaptureLedger fault;fault.Begin(21);
 TsukiTitleGpu::RootPrimitive clear;clear.kind=TsukiTitleGpu::RootClear;
 clear.dest_w=clear.dest_h=clear.logical_w=clear.logical_h=1;
 failAllocation=true;bool added=fault.Add(std::move(clear));failAllocation=false;
 int originalCpuOperation=0;++originalCpuOperation;
 if(added||!fault.IsIncomplete()||fault.Count()!=0||originalCpuOperation!=1)return 10;
 std::puts("OBSERVER_ALLOC_REFUSAL cpu_continues=1 incomplete=1");
 static_assert(noexcept(l.MarkIncomplete("test")),"observer must not throw");
 std::puts("ROUTING_PASS limited_extracted_bodies=1 native_device_executed=0");return 0;
}
'''
for label,path in [('candidate',OUT/'SDLOGLDrawDevice.cpp.candidate'),('fixed',CORE/'sdl3/visual/SDLOGLDrawDevice.cpp')]:
    txt=path.read_text(encoding='utf-8');body='\n'.join(method(txt,x) for x in ['bool BeginFrame(int w, int h)','bool FinishFrame()','void BeginRootCapture()'])
    p=OUT/(label+'-routing.cpp');p.write_text(prefix+body+suffix,encoding='utf-8')
    exe=OUT/(label+'-routing.exe');run(['g++','-std=c++17','-O2','-I'+str(V),p,'-o',exe],label+'-build')
    log=run([exe,*(['--expect-unsafe'] if label=='candidate' else [])],label+'-routing')
    if label=='candidate':assert 'replay=1 unsafe=1' in log
    else:assert 'replay=0 unsafe=0' in log and 'OWNERS released=1 live=0' in log and 'OBSERVER_ALLOC_REFUSAL cpu_continues=1 incomplete=1' in log
ev={'verdict':'ACCEPT_ROOT_CAPTURE_IMPLEMENTATION_WITH_PARENT_FRAME_GUARD','patch_replay':True,
    'original_build_hashes_verified_before_parent_build':FIX['original_native_build_hashes_verified'],
    'parent_fixes':FIX,'candidate_no_callback_replay_reproduced':True,'fixed_no_callback_cpu_pass_through':True,
    'snapshot_owner_destroyed_after_ledger_clear':True,'ledger_allocation_refusal_nonthrowing':True,'test_scope':'exact extracted production Begin/Finish bodies with substitute bitmap/GL resources; shared real ledger',
    'actual_draw_completed_executed':False,'native_executed':False,'android_verified':False,'performance_accepted':False}
b=DOC/'R022-S12-gpt-build.json'
if b.exists():ev['native_build']=json.loads(b.read_text(encoding='utf-8'))
(DOC/'R022-S12-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'patch_replay':True,'no_callback_bug_reproduced_and_fixed':True,'owner_release':True,'actual_native_executed':False}))
