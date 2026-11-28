"""Source-bound narrow Draw observation control test; not native/window execution."""
from pathlib import Path
import subprocess,hashlib,json
R=Path(__file__).resolve().parents[3];D=R/'tsuki-krkr-audit/docs/t3-collab';W=R/'.local/r022s28a-gpt-review';C=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
s=(C/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text('utf-8-sig')
methods=s[s.index('    bool BeginRootDrawObservation('):s.index('    void CaptureRootCopy(')].replace(' override','')
evidence=s[s.index('    struct RootDrawEvidence'):s.index('    RootDrawEvidence DrawObs;')]
cpp='''#include "tsuki_title_root_capture.h"
#include <cassert>
#include <cstdio>
using namespace TsukiTitleGpu;
struct Host {
 bool Active=true,RootCapture=true;uint64_t RootGeneration=7;
 RootCaptureLedger RootLedger;RootTargetSegmentTracker RootSegments;RootSegmentRegistry RootRegistry;
 struct{int capture_incomplete=0;}Stats;
'''+evidence+'''
 RootDrawEvidence DrawObs;
 Host(){RootLedger.Begin(7);RootSegments.Begin(7);RootRegistry.Begin(7);}
'''+methods+'''};
int main(){
 int w=1,b=2,other=3;Host h;
 for(int y=0;y<16;y+=8){
  assert(h.BeginRootDrawObservation(&w,1,255,false,false,1,false));
  assert(h.BeginRootTargetSegment(&b,1280,8,0,0,1280,8,0,y,1280,8,1));
  h.EndRootTargetSegment();h.CompleteRootDrawObservation();h.EndRootDrawObservation();
 }
 assert(h.RootDrawObservationPassed(&b,7));assert(!h.RootDrawObservationPassed(&w,7));
 assert(!h.RootDrawObservationPassed(&b,8));assert(h.DrawObs.completed_count==2);
 Host fail;assert(fail.BeginRootDrawObservation(&w,1,255,false,false,1,false));fail.EndRootDrawObservation();
 assert(fail.BeginRootDrawObservation(&w,1,255,false,false,1,false));
 assert(fail.BeginRootTargetSegment(&b,1280,8,0,0,1280,8,0,0,1280,8,1));
 fail.EndRootTargetSegment();fail.CompleteRootDrawObservation();fail.EndRootDrawObservation();
 assert(!fail.RootDrawObservationPassed(&b,7)&&fail.RootLedger.IsIncomplete());
 assert(!h.BeginRootDrawObservation(&other,1,255,false,false,1,false));
 assert(!h.RootDrawObservationPassed(&b,7));
 Host cache;cache.BeginRootDrawObservation(&w,1,255,false,true,1,false);cache.EndRootDrawObservation();
 assert(cache.RootLedger.IsIncomplete());
 puts("DRAW_OBSERVATION_PASS window_ne_buffer=1 two_strips=1 sticky_failure=1 wrong_target=1 old_generation=1 cache_reject=1");
}
'''
(W/'proof.cpp').write_text(cpp,'utf-8')
for name,cmd in [('compile',['g++','-O2','-std=c++17',W/'proof.cpp','-I'+str(C/'common/visual'),'-o',W/'proof.exe']),('run',[W/'proof.exe'])]:
 p=subprocess.run([str(x)for x in cmd],capture_output=True);(W/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,p.stderr
 print(p.stdout.decode(errors='replace'))
e=dict(verdict='ACCEPT_HOOK_SOURCE_AFTER_PARENT_IDENTITY_AND_STICKY_FIX_CANDIDATE_PENDING',source_bound_methods_sha256=hashlib.sha256(methods.encode()).hexdigest(),control_extraction_executed=True,current_native_window_executed=False,android_verified=False,performance_accepted=False,formal_config_restored_sha256='8eaa7d1e0931ae48b1e50e0dd222823752c915b83723c1a89ecc11e8eba715dd')
p=D/'R022-S28A-review-evidence.json'
if p.exists():
 old=json.loads(p.read_text('utf-8'))
 for key in ['production_patch','files','parent_native_build']:
  if key in old:e[key]=old[key]
(D/'R022-S28A-review-evidence.json').write_text(json.dumps(e,indent=2)+'\n','utf-8')
