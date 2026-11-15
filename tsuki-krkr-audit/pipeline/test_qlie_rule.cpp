#include "../android/native/qlie_rule_blend.h"
#include <cassert>
int main() {
    assert(TsukiQlieRuleAlpha(0,300,0,4)==0);
    assert(TsukiQlieRuleAlpha(300,300,255,4)==255);
    assert(TsukiQlieRuleAlpha(150,300,0,4)==255);
    assert(TsukiQlieRuleAlpha(150,300,255,4)==0);
    assert(TsukiQlieRuleAlpha(150,300,127,4)==129);
    assert(TsukiQlieRuleAlpha(100,300,100,4)==25);
    assert(TsukiQlieRulePixel(0xff0000ff,0xff000000,0)==0xff0000ff);
    assert(TsukiQlieRulePixel(0xff0000ff,0xff000000,255)==0xff000000);
    for(unsigned alpha=0;alpha<256;++alpha) {
        for(unsigned byte=0;byte<256;++byte) {
            const uint32_t before=0x12000000u | byte | ((255-byte)<<8) | (byte<<16);
            const uint32_t after=0x34000000u | (255-byte) | (byte<<8) | ((255-byte)<<16);
            const auto actual=TsukiQlieRulePixel(before,after,alpha);
            for(unsigned shift=0;shift<24;shift+=8)
                assert(((actual>>shift)&255u)==((((before>>shift)&255u)*(255-alpha)+((after>>shift)&255u)*alpha)/255u));
            assert((actual>>24)==255);
        }
    }
    for(unsigned t=0;t<=300;++t) {
        unsigned previous=255;
        for(unsigned mask=0;mask<256;++mask) {
            unsigned a=TsukiQlieRuleAlpha(t,300,mask,4);
            assert(a<=previous); previous=a;
            if(t) assert(a>=TsukiQlieRuleAlpha(t-1,300,mask,4));
        }
    }
}
