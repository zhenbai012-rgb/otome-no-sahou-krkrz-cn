#include "LayerBitmapIntf.h"
#include "tsuki_qlie_quad.h"
#include <fstream>
#include <iostream>
#include <memory>
#include <cstring>
static int raster_calls=0;
static void CountedQuad(uint8_t*d,int dp,int dw,int dh,const uint8_t*s,int sp,int sw,int sh,double x,double y,double w,double h,const double*q){
 ++raster_calls;assert(sw==79&&sh==66&&dw==57&&dh==23);TsukiQlieQuad(d,dp,dw,dh,s,sp,sw,sh,x,y,w,h,q);
}
#define TsukiQlieQuad CountedQuad
#include "tsuki_title_root_replay.h"
#undef TsukiQlieQuad
using namespace TsukiTitleGpu;
#include "finish_extract.inc"
static const double quad[8]={0.82413403235,11.76047482236,40.56498291589,0.416800970168,56.53498063149,11.195485547374,17.04689281159,22.118813525955};
static void save(const char*n,const tTVPBaseBitmap&b){std::ofstream f(n,std::ios::binary);f.write((const char*)b.data.data(),b.data.size()*4);}
static std::shared_ptr<tTVPBaseBitmap> source(const char*path){
 std::ifstream f(path,std::ios::binary);std::vector<char>b((std::istreambuf_iterator<char>(f)),{});assert(b.size()==20910);int32_t w,h;uint32_t off;memcpy(&w,b.data()+18,4);memcpy(&h,b.data()+22,4);memcpy(&off,b.data()+10,4);assert(w==79&&abs(h)==66);
 auto p=std::make_shared<tTVPBaseBitmap>(79,66);for(int y=0;y<66;y++)memcpy(p->data.data()+y*79,b.data()+off+(h>0?65-y:y)*79*4,79*4);return p;
}
struct Input {RootSegmentRegistry reg;RootCaptureLedger ledger;RootTargetSegmentTracker tracker;};
static Input make(bool copy,std::shared_ptr<tTVPBaseBitmap>original,std::shared_ptr<tTVPBaseBitmap>ordinary,int bad=0){
 Input a;a.reg.Begin(7);a.ledger.Begin(7);a.tracker.Begin(7);static int target,node;
 for(int i=0;i<2;i++){
  assert(a.tracker.Push(&target,120,40,0,0,120,40,0,i*40,120,40,1));auto seg=*a.tracker.Current();assert(a.reg.Register(seg));
  auto add=[&](RootPrimitive p){assert(AttachTargetSegment(p,&seg,&target,7));return a.ledger.Add(std::move(p));};
  RootPrimitive fill;fill.kind=RootClear;fill.target_buffer=&target;fill.target_type=1;fill.dest_w=120;fill.dest_h=40;fill.logical_y=i*40;fill.logical_w=120;fill.logical_h=40;fill.fill_color=i?0x40123456:0x00345678;assert(add(fill));
  RootPrimitive p;p.kind=copy?RootCopy:RootBlt;p.target_buffer=&target;p.target_type=1;p.type=2;p.opacity=255;p.source_identity=&node;
  p.dest_x=30;p.dest_y=i?0:33;p.dest_w=57;p.dest_h=i?16:7;p.logical_x=30;p.logical_y=i?40:33;p.logical_w=57;p.logical_h=p.dest_h;
  p.src_x=0;p.src_y=i?7:0;p.src_w=57;p.src_h=p.dest_h;p.projected_copy=copy;p.projected_blt=!copy;p.projected_generation=7;p.projected_source_snapshot=original;
  p.projected_src_w=79;p.projected_src_h=66;p.projected_raw_w=57;p.projected_raw_h=23;std::copy(quad,quad+8,p.projected_quad);
  if(i&&bad==1)p.projected_quad[0]+=0.25;
  if(i&&bad==2)p.projected_generation=6;
  if(i&&bad==3)p.projected_source_snapshot.reset();
  bool added=add(p);if(bad==2||bad==3){if(i&& !added)a.ledger.MarkIncomplete("bad projected input");}else assert(added);
  RootPrimitive n;n.kind=RootBlt;n.target_buffer=&target;n.target_type=1;n.type=2;n.opacity=(i&&bad==4)?128:255;n.source_identity=ordinary.get();n.source_snapshot=ordinary;n.dest_x=34;n.dest_y=34*(1-i)+4*i;n.dest_w=8;n.dest_h=4;n.logical_x=34;n.logical_y=i?44:34;n.logical_w=8;n.logical_h=4;n.src_w=8;n.src_h=4;n.cpu_affine_fallback=true;n.cpu_affine_generation=7;assert(add(n));
  assert(a.reg.Close(seg.sequence));a.tracker.Pop();
 }return a;
}
int main(int argc,char**argv){assert(argc==2);auto raw=source(argv[1]);auto layer=std::make_shared<tTVPBaseBitmap>(8,4);for(int i=0;i<32;i++)layer->data[i]=(uint32_t(i*7)<<24)|0x123456;
 tTVPBaseBitmap node(57,23);TsukiQlieQuad((uint8_t*)const_cast<void*>(node.GetScanLine(0)),node.GetPitchBytes(),57,23,(const uint8_t*)raw->GetScanLine(0),raw->GetPitchBytes(),79,66,0,0,79,66,quad);
 for(bool copy:{true,false}){
  auto a=make(copy,raw,layer);raster_calls=0;std::shared_ptr<tTVPBaseBitmap>out;std::string err;
  bool ok=RootCpuReplay::Build(a.reg,a.ledger,7,120,80,out,&err);if(!ok){std::cerr<<err<<"\n";return 2;}assert(out&&raster_calls==1);
  tTVPBaseBitmap expected(120,80);for(int i=0;i<2;i++){
   expected.Fill(tTVPRect(0,i*40,120,(i+1)*40),i?0x40123456:0x00345678);int y=i?40:33,sy=i?7:0,h=i?16:7;
   if(copy)expected.CopyRect(30,y,&node,tTVPRect(0,sy,57,sy+h));else expected.Blt(30,y,&node,tTVPRect(0,sy,57,sy+h),bmAlpha,255,false);
   expected.Blt(34,i?44:34,layer.get(),tTVPRect(0,0,8,4),bmAlpha,255,false);
  }
  assert(expected.data==out->data);save(copy?"copy-actual.rgba":"blt-actual.rgba",*out);save(copy?"copy-expected.rgba":"blt-expected.rgba",expected);
  std::cout<<(copy?"COPY":"BLT")<<" full_rgba_diff=0 raster_calls="<<raster_calls<<" cpu_projected_snapshot=null\n";
  out=std::make_shared<tTVPBaseBitmap>(1,1);assert(!RootCpuReplay::Build(a.reg,a.ledger,8,120,80,out,&err)&&!out);
  for(int bad=1;bad<=4;bad++){auto b=make(copy,raw,layer,bad);out=std::make_shared<tTVPBaseBitmap>(1,1);raster_calls=0;assert(!RootCpuReplay::Build(b.reg,b.ledger,7,120,80,out,&err)&&!out&&raster_calls==0);}
 }
 auto b=make(false,raw,layer);std::shared_ptr<tTVPBaseBitmap>out;tTVPBaseBitmap::blts=0;tTVPBaseBitmap::throw_blt_at=1;bool thrown=false;try{RootCpuReplay::Build(b.reg,b.ledger,7,120,80,out);}catch(...){thrown=true;}assert(thrown&&!out);
 tTVPBaseBitmap::throw_blt_at=-1;
 SourceBoundFinish finish;finish.RootRegistry=b.reg;finish.RootLedger=b.ledger;finish.TryFailureReplay();
 assert(finish.RootReplayFrame&&finish.ReplayTarget()==finish.RootReplayFrame.get());
 std::weak_ptr<tTVPBaseBitmap>held=finish.RootReplayFrame;finish.RootLedger.Clear();assert(!held.expired());
 auto uploaded=finish.ReplayTarget()->data;assert(uploaded.size()==120*80);
 finish.GpuReady=true;assert(finish.ReplayTarget()==nullptr);finish.GpuReady=false;finish.RootReplayGeneration=6;assert(!finish.ReplayTarget());
 finish.RootReplayFrame.reset();finish.RootReplayGeneration=0;assert(held.expired());
 std::cout<<"SOURCE_BOUND_FINISH_PASS publish owner_survives_ledger_clear sync_upload_copy wrong_generation_no_target gpu_success_no_cpu_target released\n";
 std::cout<<"NEGATIVES_PASS generation payload_missing payload_conflict bad_last exception_unpublished\n";
}
