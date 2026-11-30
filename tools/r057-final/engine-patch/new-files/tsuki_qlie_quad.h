// QLIE's projected bitmap uses two affine UV triangles. The geometry is
// projected separately by original 4DC4F0 (plane=1000, near clamp=10).
// Shared by the ARM64 core and the Windows preview plugin.
#pragma once
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstring>
static inline uint32_t TsukiQlieSample(const uint8_t* src, int pitch, int sw, int sh, double x, double y) {
    if(std::abs(x-std::round(x))<1e-8)x=std::round(x);
    if(std::abs(y-std::round(y))<1e-8)y=std::round(y);
    int ix=static_cast<int>(std::floor(x)), iy=static_cast<int>(std::floor(y));
    int fx=std::clamp(static_cast<int>((x-ix)*128),0,127), fy=std::clamp(static_cast<int>((y-iy)*128),0,127);
    auto pixel=[&](int px,int py)->uint32_t {
        if(px<0 || py<0 || px>=sw || py>=sh)return 0;
        return reinterpret_cast<const uint32_t*>(src+py*pitch)[px];
    };
    uint32_t p[4]={pixel(ix,iy),pixel(ix+1,iy),pixel(ix,iy+1),pixel(ix+1,iy+1)}, out=0;
    for(unsigned shift: {0u,8u,16u,24u}) {
        unsigned top=(((p[0]>>shift)&255)*(128-fx)+((p[1]>>shift)&255)*fx)>>7;
        unsigned bottom=(((p[2]>>shift)&255)*(128-fx)+((p[3]>>shift)&255)*fx)>>7;
        out|=((top*(128-fy)+bottom*fy)>>7)<<shift;
    }
    return out;
}
static inline void TsukiQlieQuad(uint8_t* dst,int dp,int dw,int dh,const uint8_t* src,int sp,int sw,int sh,
                                double cx,double cy,double cw,double ch,const double* xy) {
    if(!dst || !src || dw<=0 || dh<=0 || sw<=0 || sh<=0 || dw>1280 || dh>720)return;
    for(int y=0;y<dh;y++)std::memset(dst+y*dp,0,dw*4);
    const double uv[8]={cx,cy,cx+cw,cy,cx+cw,cy+ch,cx,cy+ch};
    for(int tri=0;tri<2;tri++) {
        int ia=0,ib=tri?2:1,ic=tri?3:2;
        double ax=xy[ia*2],ay=xy[ia*2+1],bx=xy[ib*2],by=xy[ib*2+1],ccx=xy[ic*2],ccy=xy[ic*2+1];
        double det=(bx-ax)*(ccy-ay)-(by-ay)*(ccx-ax);
        if(std::abs(det)<1e-9)continue;
        int left=std::max(0,static_cast<int>(std::floor(std::min({ax,bx,ccx})))),right=std::min(dw,static_cast<int>(std::ceil(std::max({ax,bx,ccx}))));
        int top=std::max(0,static_cast<int>(std::floor(std::min({ay,by,ccy})))),bottom=std::min(dh,static_cast<int>(std::ceil(std::max({ay,by,ccy}))));
        double bdx=(ccy-ay)/det,bdy=-(ccx-ax)/det,cdx=-(by-ay)/det,cdy=(bx-ax)/det;
        for(int y=top;y<bottom;y++) {
            auto out=reinterpret_cast<uint32_t*>(dst+y*dp);
            double b=(left+0.5-ax)*bdx+(y+0.5-ay)*bdy,c=(left+0.5-ax)*cdx+(y+0.5-ay)*cdy;
            for(int x=left;x<right;x++,b+=bdx,c+=cdx) {
                double a=1-b-c;
                if(a<-1e-9 || b<-1e-9 || c<-1e-9)continue;
                // Texel centres are half a pixel inside the authored rectangle.
                out[x]=TsukiQlieSample(src,sp,sw,sh,a*uv[ia*2]+b*uv[ib*2]+c*uv[ic*2]-0.5,a*uv[ia*2+1]+b*uv[ib*2+1]+c*uv[ic*2+1]-0.5);
            }
        }
    }
}
