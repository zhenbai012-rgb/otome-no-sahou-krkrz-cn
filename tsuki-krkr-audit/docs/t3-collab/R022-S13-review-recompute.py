"""Review real self-paint routing bodies using substitute bitmap/window resources."""
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3];DOC=ROOT/'tsuki-krkr-audit/docs/t3-collab'
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core');V=CORE/'common/visual'
OUT=ROOT/'.local/r022s13-gpt-review';OUT.mkdir(exist_ok=True)
ART=json.loads((DOC/'R022-S13-artifacts.json').read_text(encoding='utf-8'))
FIX=json.loads((DOC/'R022-S13-gpt-fix.json').read_text(encoding='utf-8'))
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
    elif p.exists():p.unlink()
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','-p1',*(['-R'] if rev else []),ART['production']['patch']['path']],'child-'+str(rev),scratch)
    for f in ART['production']['files']:
        item=f['before' if rev else 'after'];p=scratch/f['name']
        assert (sha(p)==item['sha256']) if item else not p.exists()
p=scratch/FIX['name'];p.write_bytes(Path(FIX['candidate_snapshot']).read_bytes())
assert sha(p)==FIX['before_sha256'] and sha(FIX['file'])==FIX['after_sha256']
for rev in (False,True):
    run(['git','-c','core.autocrlf=false','apply','--unidiff-zero','-p1',*(['-R'] if rev else []),DOC/'R022-S13-gpt-observer-guard.patch'],'parent-'+str(rev),scratch)
    assert sha(p)==FIX['before_sha256' if rev else 'after_sha256']
run(['g++','-std=c++17','-O2','-I'+str(V),ART['host_contract']['harness']['path'],'-o',OUT/'contract.exe'],'contract-build')
assert 'failures=0' in run([OUT/'contract.exe'],'contract-run')
def method(txt,name):
    start=txt.index('void tTJSNI_BaseLayer::'+name+'(');i=txt.index('{',start)+1;depth=1
    while depth:
        if txt[i]=='{':depth+=1
        elif txt[i]=='}':depth-=1
        i+=1
    return txt[start:i]
txt=Path(FIX['file']).read_text(encoding='utf-8')
body='\n'.join(method(txt,n) for n in ['CopySelfForRect','CopySelf'])
prefix=r'''
#include "tsuki_title_root_self.h"
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
using tjs_int=int;constexpr int ltOpaque=1;
struct tTVPRect{
 int left,top,right,bottom;
 tTVPRect(int l=0,int t=0,int r=0,int b=0):left(l),top(t),right(r),bottom(b){}
 int get_width()const{return right-left;}int get_height()const{return bottom-top;}
 void add_offsets(int x,int y){left+=x;right+=x;top+=y;bottom+=y;}
 bool is_empty()const{return right<=left||bottom<=top;}
};
struct tTVPBaseBitmap{
 int w,h;std::vector<uint32_t>pix;static int queries;
 tTVPBaseBitmap(int x,int y,uint32_t c):w(x),h(y),pix(x*y,c){}
 int GetWidth()const{++queries;return w;}int GetHeight()const{++queries;return h;}
 void Fill(tTVPRect r,uint32_t c){for(int y=r.top;y<r.bottom;++y)for(int x=r.left;x<r.right;++x){if(x<0||y<0||x>=w||y>=h)std::abort();pix[y*w+x]=c;}}
 void CopyRect(int dx,int dy,const tTVPBaseBitmap*s,tTVPRect r){for(int y=0;y<r.get_height();++y)for(int x=0;x<r.get_width();++x){int xx=r.left+x,yy=r.top+y;if(xx<0||yy<0||xx>=s->w||yy>=s->h||dx+x<0||dy+y<0||dx+x>=w||dy+y>=h)std::abort();pix[(dy+y)*w+dx+x]=s->pix[yy*s->w+xx];}}
};int tTVPBaseBitmap::queries=0;
struct tTVPLayerManager{bool IsWindowDrawTarget(void*){return true;}};
namespace TsukiTitleGpu{
struct Captured{int kind;tTVPRect dest,logical,src;uint32_t color;int opacity;};
struct iTitleGpu{
 bool active=true;int incomplete=0;std::vector<Captured>items;
 bool RootCaptureActive(){return active;}
 void CaptureRootCopy(const tTVPBaseBitmap*,const void*,const tTVPRect&d,const tTVPRect&l,const tTVPRect&s,int,int opa,int){items.push_back({1,d,l,s,0,opa});}
 void CaptureRootClear(const void*,const tTVPRect&d,const tTVPRect&l,uint32_t c,int){items.push_back({3,d,l,{},c,255});}
 void MarkRootCaptureIncomplete(const char*){++incomplete;}
};}
TsukiTitleGpu::iTitleGpu gpu;
TsukiTitleGpu::iTitleGpu*TVPGetTitleGpu(){return &gpu;}
struct tTJSNI_BaseLayer{
 void*Parent=nullptr;void*CurrentDrawTarget=reinterpret_cast<void*>(1);
 tTVPLayerManager manager;tTVPLayerManager*Manager=&manager;
 tTVPBaseBitmap*UpdateBitmapForChild=nullptr; tTVPBaseBitmap*MainImage=nullptr;
 int ImageLeft=0,ImageTop=0,DisplayType=2,Opacity=128,UpdateOfsX=0,UpdateOfsY=0;
 bool InTransition=false,TransWithChildren=false;void*DivisibleTransHandler=nullptr;
 uint32_t NeutralColor=0xaabbccddu,TransparentColor=0x00123456u;
 tTVPRect UpdateExcludeRect;int transitions=0;
 void DoDivisibleTransition(tTVPBaseBitmap*d,int x,int y,const tTVPRect&r){++transitions;d->Fill({x,y,x+r.get_width(),y+r.get_height()},0x7f563412u);}
 void CopySelfForRect(tTVPBaseBitmap*,int,int,const tTVPRect&);
 void CopySelf(tTVPBaseBitmap*,int,int,const tTVPRect&);
};
'''
suffix=r'''
int main(int argc,char**argv){
 if(argc!=2)return 3;std::string outdir=argv[1];
 int failures=0;
 for(int mode=0;mode<5;++mode){
  std::vector<uint32_t>off;std::vector<TsukiTitleGpu::Captured>records;int transition_calls=0;
  for(bool active:{false,true}){
   gpu.active=active;gpu.items.clear();gpu.incomplete=0;
   tTVPBaseBitmap dst(48,40,0x87654321u),src(24,20,0);
   for(int y=0;y<src.h;++y)for(int x=0;x<src.w;++x)src.pix[y*src.w+x]=(uint32_t(y*11+x)<<24)^uint32_t(x*37+y*765);
   tTJSNI_BaseLayer l;l.UpdateBitmapForChild=&dst;
   tTVPRect r(2,3,12,8);int dx=2,dy=3;
   if(mode==0){l.MainImage=&src;l.ImageLeft=3;l.ImageTop=5;r={5,7,13,11};dx=1;dy=1;}
   if(mode==2)l.DisplayType=ltOpaque;
   if(mode==3){r={0,0,12,10};dx=dy=0;l.UpdateExcludeRect={4,0,8,10};}
   if(mode==4){l.InTransition=true;l.DivisibleTransHandler=reinterpret_cast<void*>(1);}
   tTVPBaseBitmap::queries=0;l.CopySelf(&dst,dx,dy,r);
   std::ofstream raw(outdir+"/mode"+std::to_string(mode)+(active?"-on.bgra":"-off.bgra"),std::ios::binary);
   raw.write(reinterpret_cast<const char*>(dst.pix.data()),dst.pix.size()*4);
   if(!active){off=dst.pix;if(tTVPBaseBitmap::queries!=0)++failures;}
   else{
    if(off!=dst.pix)++failures;records=gpu.items;transition_calls=l.transitions;
    for(const auto&p:records)std::printf("RECORD mode=%d kind=%d dest=%d,%d,%d,%d logical=%d,%d src=%d,%d color=%08x opa=%d\n",mode,p.kind,p.dest.left,p.dest.top,p.dest.get_width(),p.dest.get_height(),p.logical.left,p.logical.top,p.src.left,p.src.top,p.color,p.opacity);
    if(mode==0){if(records.size()!=1||records[0].kind!=1||records[0].src.left!=2||records[0].src.top!=2||records[0].logical.left!=5||records[0].opacity!=255)++failures;}
    if(mode==1||mode==2){uint32_t color=mode==1?l.TransparentColor:l.NeutralColor;if(records.size()!=1||records[0].color!=color||dst.pix[3*48+2]!=color)++failures;}
    if(mode==3){if(records.size()!=2||records[0].dest.left!=0||records[1].dest.left!=8)++failures;for(int y=0;y<10;++y)for(int x=0;x<12;++x)if(dst.pix[y*48+x]!=(x>=4&&x<8?0x87654321u:l.TransparentColor))++failures;}
    if(mode==4){if(!records.empty()||l.transitions!=1||gpu.incomplete!=1)++failures;}
   }
  }
  std::printf("ACTUAL_SELF_BODY mode=%d records=%zu transitions=%d cpu_on_off_same=1\n",mode,records.size(),transition_calls);
 }
 // The existing DrawCompleted caller supplies a buffer-space r after -UpdateOfs.
 gpu.active=true;gpu.items.clear();tTVPBaseBitmap d(48,40,0);
 tTJSNI_BaseLayer l;l.UpdateBitmapForChild=&d;l.UpdateOfsX=10;l.UpdateOfsY=20;
 l.CopySelf(&d,2,3,tTVPRect(2,3,12,8));
 bool coord_missing=gpu.items.size()==1&&gpu.items[0].logical.left==2&&gpu.items[0].logical.top==3;
 std::printf("CALLER_COORD_GAP reproduced=%d actual=2,3 expected_root=12,23\n",int(coord_missing));
 if(!coord_missing)++failures;
 std::printf("SELF_BODY_LIMITED failures=%d native_bitmap_kernel=0\n",failures);return failures?1:0;
}
'''
p=OUT/'actual-self.cpp';p.write_text(prefix+body+suffix,encoding='utf-8')
run(['g++','-std=c++17','-O2','-I'+str(V),p,'-o',OUT/'actual-self.exe'],'actual-body-build')
log=run([OUT/'actual-self.exe',OUT],'actual-body-run');assert 'failures=0' in log and 'CALLER_COORD_GAP reproduced=1' in log
raw={}
for mode in range(5):
    a=OUT/f'mode{mode}-off.bgra';b=OUT/f'mode{mode}-on.bgra'
    assert a.read_bytes()==b.read_bytes() and a.stat().st_size==48*40*4
    raw[str(mode)]={'bytes':a.stat().st_size,'different_bytes':0,'sha256':sha(a)}
ev={'verdict':'ACCEPT_ROOT_SELF_SELECTOR_WITH_PARENT_GUARD_COPY_OPACITY_FIX','patch_replay':True,
    'parent_fixes':FIX,'actual_self_method_bodies_extracted':True,'substitute_resources':True,
    'limited_small_canvas_full_32bit_on_off_equal':True,'raw':raw,'exclusion_hole_and_two_regions_verified_in_extracted_bodies':True,
    'caller_logical_coordinate_gap_reproduced':True,'native_bitmap_kernel_executed':False,
    'native_executed':False,'android_verified':False,'performance_accepted':False,
    'host_log':str(OUT/'actual-body-run.log')}
b=DOC/'R022-S13-gpt-build.json'
if b.exists():ev['native_build']=json.loads(b.read_text(encoding='utf-8'))
(DOC/'R022-S13-review-evidence.json').write_text(json.dumps(ev,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'patch':True,'extracted_self_bodies_cases':5,'caller_coordinate_gap':True,'native_executed':False}))
