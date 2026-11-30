#pragma once
#include "packed_image.h"
#include "CharacterSet.h"

static TsukiImage::Bytes TsukiReadImageStream(iTJSBinaryStream* src) {
    auto pos=src->GetPosition();auto size=src->GetSize()-pos;
    if(size>256ull*1024*1024)throw std::runtime_error("Packed image exceeds transport limit");
    TsukiImage::Bytes b(size);
    if(src->Read(b.data(),static_cast<tjs_uint>(size))!=size)throw std::runtime_error("Incomplete packed image");
    return b;
}
static bool TsukiImageProbe(iTJSBinaryStream* src) {
    auto pos=src->GetPosition();unsigned char p[8];auto n=src->Read(p,8);TVPStreamSetPosition(src,pos);
    return TsukiImage::magic(p,n);
}
static bool TsukiLoadPackedImage(iTJSBinaryStream* src,void* data,tTVPGraphicSizeCallback sizecb,tTVPGraphicScanLineCallback rowcb,tTVPGraphicLoadMode mode) {
    if(!TsukiImageProbe(src))return false;
    try {
        if(mode==glmPalettized)throw std::runtime_error("Packed color image cannot be loaded as a palette");
        auto image=TsukiImage::decode(TsukiReadImageStream(src),[](const std::string& name){
            tjs_string wide;if(!TVPUtf8ToUtf16(wide,name))throw std::runtime_error("Invalid UTF-8 image reference");
            std::unique_ptr<iTJSBinaryStream> stream(TVPCreateStream(ttstr(wide.c_str()),TJS_BS_READ));
            return TsukiReadImageStream(stream.get());
        });
        sizecb(data,image->w,image->h);
        for(unsigned y=0;y<image->h;++y){
            auto p=static_cast<unsigned char*>(rowcb(data,y));if(!p)break;
            const auto* s=image->rgba.data()+size_t(y)*image->w*4;
            if(mode==glmNormalRGBA)std::memcpy(p,s,size_t(image->w)*4);
            else if(mode==glmGrayscale){
                for(unsigned x=0;x<image->w;++x)p[x]=(6968u*s[x*4]+23434u*s[x*4+1]+2366u*s[x*4+2])>>15;
            } else {
                for(unsigned x=0;x<image->w;++x){p[x*4]=s[x*4+2];p[x*4+1]=s[x*4+1];p[x*4+2]=s[x*4];p[x*4+3]=s[x*4+3];}
            }
            rowcb(data,-1);
        }
        return true;
    } catch(const std::exception& e) {TVPThrowExceptionMessage(ttstr(e.what()).c_str());}
    return false;
}
static bool TsukiLoadPackedHeader(iTJSBinaryStream* src,iTJSDispatch2** dic) {
    if(!TsukiImageProbe(src))return false;
    try {
        auto h=TsukiImage::header(TsukiReadImageStream(src));*dic=TJSCreateDictionaryObject();
        tTJSVariant v((tjs_int64)h.w);(*dic)->PropSet(TJS_MEMBERENSURE,TJS_W("width"),0,&v,*dic);
        v=tTJSVariant((tjs_int64)h.h);(*dic)->PropSet(TJS_MEMBERENSURE,TJS_W("height"),0,&v,*dic);
        v=tTJSVariant(32);(*dic)->PropSet(TJS_MEMBERENSURE,TJS_W("bpp"),0,&v,*dic);return true;
    } catch(const std::exception& e) {TVPThrowExceptionMessage(ttstr(e.what()).c_str());}
    return false;
}
