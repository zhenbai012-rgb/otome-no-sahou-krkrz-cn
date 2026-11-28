#pragma once
#include <cstdint>
#include <vector>
#include <algorithm>
#include <cassert>
#include <stdexcept>
#include <cstring>
extern "C" {
#include "tjsTypes.h"
#include "tvpgl.h"
extern unsigned char TVPNegativeMulTable[256*256];
extern unsigned char TVPOpacityOnOpacityTable[256*256];
}
#include "blend_variation.h"
#include "blend_functor_c.h"
struct tTVPRect { int left,top,right,bottom;tTVPRect(int a,int b,int c,int d):left(a),top(b),right(c),bottom(d){} };
enum tTVPBBBltMethod { bmAlpha };
class tTVPBaseBitmap {
public:
 inline static int allocations=0, blts=0, throw_blt_at=-1;
 int w,h;std::vector<uint32_t> data;
 tTVPBaseBitmap(int W,int H,int depth=32):w(W),h(H),data(size_t(W)*H){assert(depth==32);++allocations;}
 int GetWidth()const{return w;}int GetHeight()const{return h;}int GetPitchBytes()const{return w*4;}
 const void*GetScanLine(int y)const{return data.data()+size_t(y)*w;}
 void Fill(tTVPRect r,uint32_t c){for(int y=r.top;y<r.bottom;y++)for(int x=r.left;x<r.right;x++)data.at(size_t(y)*w+x)=c;}
 bool CopyRect(int x,int y,const tTVPBaseBitmap*s,tTVPRect r){for(int j=r.top;j<r.bottom;j++)for(int i=r.left;i<r.right;i++)data.at(size_t(y+j-r.top)*w+x+i-r.left)=s->data.at(size_t(j)*s->w+i);return true;}
 bool Blt(int x,int y,const tTVPBaseBitmap*s,tTVPRect r,tTVPBBBltMethod method,int opa,bool hda){
  assert(method==bmAlpha&&opa==255&&!hda);if(blts++==throw_blt_at)throw std::runtime_error("injected bitmap failure");
  alpha_blend_func op;
  for(int j=r.top;j<r.bottom;j++)for(int i=r.left;i<r.right;i++){
   auto &d=data.at(size_t(y+j-r.top)*w+x+i-r.left);uint32_t src=s->data.at(size_t(j)*s->w+i);d=op(d,src,src>>24);
  }return true;
 }
};
