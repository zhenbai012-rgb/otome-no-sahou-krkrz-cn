#include "prefix.inc"
static uint32_t core(uint32_t d,uint32_t s,int type,int opacity){
 if(!opacity)return d;
 switch(type){
 case 1:return opacity==255?s:const_alpha_blend_functor(opacity)(d,s);
 case 2:return alpha_blend_func()(d,s,opacity==255?s>>24:((s>>24)*opacity)>>8);
 case 3:return opacity==255?add_blend_functor()(d,s):add_blend_func()(d,s,opacity);
 case 5:return opacity==255?mul_blend_functor()(d,s):mul_blend_func()(d,s,opacity);
 case 11:return opacity==255?screen_blend_functor()(d,s):screen_blend_func()(d,s,opacity);
 }return 0;
}
int main(int argc,char**argv){
 if(argc!=2)return 2;
 const int W=120,H=80;
 Image src;if(!LoadBmp32(argv[1],src))return 2;
 Image node;node.w=57;node.h=23;node.bgra.resize(57*23*4);
 TsukiQlieQuad(node.bgra.data(),57*4,57,23,src.bgra.data(),src.w*4,src.w,src.h,0,0,79,66,kQuad);
 Image bg;bg.w=W;bg.h=H;bg.bgra.resize(W*H*4);
 for(size_t i=0;i<bg.bgra.size();i++)bg.bgra[i]=uint8_t(i*37+(i>>8)*19);
 auto original=std::make_shared<PitchedBitmap>(src,320,true);
#include "context.inc"
 HostResolver resolver;resolver.Map[&src]=original.get();resolver.Map[&node]=original.get();
 const void*target=&r;int cases=0;
 for(bool projected:{false,true})for(int type:{1,2,3,5,11}){
  if(projected&&type!=2)continue;
  for(int opacity:{0,1,128,254,255}){
   if(!UploadSurface(r,W,H,bg.bgra))return 3;
   TsukiTitleGpu::RootCaptureLedger ledger;ledger.Begin(7);
   int bw=projected?57:src.w,bh=projected?23:src.h;
   auto p=MakeBlt(target,projected?(const void*)&node:(const void*)&src,
                  original,10,8,bw,bh,0,0,opacity);
   p.type=type;p.target_type=1;
   if(projected){p.projected_blt=true;p.projected_source_snapshot=original;
    p.projected_generation=7;p.projected_raw_w=57;p.projected_raw_h=23;
    p.projected_src_w=79;p.projected_src_h=66;
    std::copy(kQuad,kQuad+8,p.projected_quad);}
   if(!ledger.Add(p))return 3;
   int readbacks=g_readpixels_calls;std::string error;
   bool ok=TsukiTitleGpu::RootFrameConsumer::Render(r,ledger,target,W,H,resolver,
      TVPOpacityOnOpacityTable,TVPNegativeMulTable,&error);
   if(!ok||readbacks!=g_readpixels_calls){std::printf("REJECT type=%d opacity=%d projected=%d error=%s\n",type,opacity,projected,error.c_str());return 4;}
   std::vector<uint8_t>gpu;if(!ReadSurface(r,W,H,gpu))return 4;
   auto cpu=bg.bgra;const auto &pixels=projected?node.bgra:src.bgra;
   for(int y=0;y<bh;y++)for(int x=0;x<bw;x++){
    uint32_t d,s;auto offset=((y+8)*W+x+10)*4;
    std::memcpy(&d,cpu.data()+offset,4);std::memcpy(&s,pixels.data()+(y*bw+x)*4,4);
    auto v=core(d,s,type,opacity);std::memcpy(cpu.data()+offset,&v,4);
   }
   int diff=diff_bytes(cpu,gpu);
   if(diff){std::printf("DIFF type=%d opacity=%d projected=%d bytes=%d\n",type,opacity,projected,diff);return 5;}
   ++cases;
  }
 }
 std::printf("R043_BLEND_PASS cases=%d full_RGBA_diff=0 intermediate_readbacks=0\n",cases);
 r.Release();wglMakeCurrent(nullptr,nullptr);wglDeleteContext(ctx);ReleaseDC(hwnd,hdc);DestroyWindow(hwnd);return 0;
}
