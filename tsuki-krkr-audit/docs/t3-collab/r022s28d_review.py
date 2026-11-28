"""Execute actual capture/resolver/stats bodies with substituted bitmap/context types.
This is control/ownership evidence, not a native window or GPU pixel test.
"""
from pathlib import Path
import subprocess,json,hashlib
R=Path(__file__).resolve().parents[3];C=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');W=R/'.local/r022s28d-review';W.mkdir(exist_ok=True)
s=(C/'sdl3/visual/SDLOGLDrawDevice.cpp').read_text('utf-8')
def block(anchor):
 start=s.index(anchor);a=s.index('{',start);depth=1;i=a+1
 while depth:
  if s[i]=='{':depth+=1
  elif s[i]=='}':depth-=1
  i+=1
 return s[start:i].replace(' override','')
stats=block('    struct StatsT')+';'
resolver=block('    class RootCaptureResolver')+';'
capture=s[s.index('    void CaptureRootCopy('):s.index('    void CaptureRootClear(')].replace(' override','')
begin=block('    bool BeginFrame(')
stat=block('    int Stat(')
cpp=r'''
#include <memory>
#include <unordered_map>
#include <vector>
#include <cassert>
#include <cstdio>
#include <algorithm>
#include "tsuki_title_gpu.h"
#include "tsuki_title_root_capture.h"
struct tTVPRect{int left,top,right,bottom;tTVPRect(int a,int b,int c,int d):left(a),top(b),right(c),bottom(d){}int get_width()const{return right-left;}int get_height()const{return bottom-top;}};
class tTVPBaseBitmap {public:int w,h,value=123;tTVPBaseBitmap(int a=20,int b=20,int d=32):w(a),h(b){}int GetWidth()const{return w;}int GetHeight()const{return h;}void Fill(const tTVPRect&,int){}};
namespace TsukiTitleGpuFrame{class BitmapProvider{public:virtual~BitmapProvider(){}};}
struct FrameBitmapView:TsukiTitleGpuFrame::BitmapProvider{const tTVPBaseBitmap*b;FrameBitmapView(const tTVPBaseBitmap*x):b(x){}};
namespace TsukiTitleGpu {class RootFrameSourceResolver{public:virtual~RootFrameSourceResolver(){};virtual const TsukiTitleGpuFrame::BitmapProvider*Resolve(const RootPrimitive&)=0;};}
using namespace TsukiTitleGpu;
class TsukiTitleGpuDevice {public:
'''+stats+r'''
 StatsT Stats;
 struct PetalRecord{uint64_t generation=0;};
 struct ProjectedRecord{ProjectedLeaf leaf;std::shared_ptr<tTVPBaseBitmap>src_snapshot;};
 uint64_t RootGeneration=7,ProjectedGeneration=7;
 bool Active=true,RootCapture=true,Armed=true,Failed=false,Unsupported=false,GpuReady=false,SessionOngoing=false,NeedFullRedraw=false,Replayed=false;
 void*Context=(void*)1;int SurfaceW=0,SurfaceH=0,CpuW=0,CpuH=0;
 tTVPBaseBitmap*CpuFrame=nullptr;
 struct {void ResetSession(){}}Render;
 std::vector<int>Ops;
 RootCaptureLedger RootLedger;RootTargetSegmentTracker RootSegments;RootSegmentRegistry RootRegistry;
 std::unordered_map<const tTVPBaseBitmap*,PetalRecord>ActivePetals,PendingPetals;
 std::vector<ProjectedRecord>ActiveProjected,PendingProjected;
 void BeginRootCapture(){RootCapture=true;RootLedger.Begin(RootGeneration);}
 ~TsukiTitleGpuDevice(){delete CpuFrame;}
'''+resolver+capture+begin+stat+r'''
};
int main(){
 TsukiTitleGpuDevice h;int target=1;tTVPBaseBitmap node;
 h.RootLedger.Begin(7);h.RootSegments.Begin(7);assert(h.RootSegments.Push(&target,20,20,0,0,20,20,0,0,20,20,1));
 h.ActivePetals[&node].generation=7;tTVPRect r{0,0,8,8};
 h.CaptureRootCopy(&node,&target,r,r,r,2,255,1);h.CaptureRootBlt(&node,&target,r,r,r,2,255,1);
 assert(h.RootLedger.Count()==2&&!h.RootLedger.IsIncomplete());
 TsukiTitleGpuDevice::RootCaptureResolver resolve(&h);
 for(const auto&p:h.RootLedger.Primitives()){
  assert(p.cpu_affine_fallback&&p.cpu_affine_generation==7);
  auto view=static_cast<const FrameBitmapView*>(resolve.Resolve(p));assert(view&&view->b->value==123&&view->b!=&node);
 }
 assert(resolve.CpuAffineCount()==2&&h.Stats.cpu_affine_ops==0);
 auto bad=h.RootLedger.Primitives()[0];bad.cpu_affine_generation=6;assert(!resolve.Resolve(bad));
 bad.cpu_affine_generation=7;h.ActivePetals[&node].generation=6;assert(!resolve.Resolve(bad));h.ActivePetals[&node].generation=7;
 TsukiTitleGpuDevice::ProjectedRecord pr;pr.leaf.dest=&node;pr.leaf.generation=7;pr.src_snapshot=std::make_shared<tTVPBaseBitmap>();h.ActiveProjected.push_back(pr);
 assert(!resolve.Resolve(bad));
 bad.cpu_affine_fallback=false;bad.projected_blt=true;bad.projected_generation=7;assert(!resolve.Resolve(bad));
 bad.projected_source_snapshot=pr.src_snapshot;assert(resolve.Resolve(bad));assert(resolve.ProjectedCount()==1&&h.Stats.projected_gpu_ops==0);
 assert(h.Stat(-1)==0&&h.Stat(21)==0);h.Stats.finish_gpu_ok=9;h.Stats.last_fallback_reason=3;assert(h.Stat(16)==9&&h.Stat(20)==3);
 TsukiTitleGpuDevice b;b.RootCapture=false;
 assert(b.BeginFrame(1280,720)&&b.NeedFullRedraw);b.NeedFullRedraw=false;b.Armed=true;
 assert(b.BeginFrame(1280,720)&&b.NeedFullRedraw);b.Armed=false;assert(!b.BeginFrame(1280,720)&&!b.GpuReady&&b.ActiveProjected.empty());
 puts("S28D_CONTROL_PASS copy=1 blt=1 held_snapshot=1 stale_rejected=1 projected_no_bypass=1 resolution_not_completion=1 explicit_stats=1 two_frames=1 disable=1");
}
'''
(W/'proof.cpp').write_text(cpp,'utf-8')
for name,cmd in [('compile',['g++','-O2','-std=c++17',W/'proof.cpp','-I'+str(C/'common/visual'),'-o',W/'proof.exe']),('run',[W/'proof.exe'])]:
 p=subprocess.run([str(x)for x in cmd],capture_output=True);(W/(name+'.log')).write_bytes(p.stdout+p.stderr);assert p.returncode==0,p.stderr.decode(errors='replace');print(p.stdout.decode(errors='replace'))
e={'source_bound_control_executed':True,'source_methods_sha256':hashlib.sha256((stats+resolver+capture+begin+stat).encode()).hexdigest(),'bitmap_context_types_substituted':True,'actual_native_window_executed':False,'gpu_pixels_tested':False,'android_verified':False,'performance_accepted':False,'stdout':(W/'run.log').read_text('utf-8')}
(R/'tsuki-krkr-audit/docs/t3-collab/R022-S28D-review-control.json').write_text(json.dumps(e,indent=2)+'\n','utf-8')
