// Lossless Android transport only. Renderers still receive the exact original
// unassociated BGRA/RGBA bytes. References are one level deep, never animations.
#pragma once
#include <webp/decode.h>
#include <array>
#include <cstring>
#include <functional>
#include <memory>
#include <mutex>
#include <stdexcept>
#include <string>
#include <vector>

namespace TsukiImage {
using Bytes=std::vector<unsigned char>;
struct Image { unsigned w=0,h=0;Bytes rgba; };
inline unsigned u32(const unsigned char* p) {
    return unsigned(p[0])|(unsigned(p[1])<<8)|(unsigned(p[2])<<16)|(unsigned(p[3])<<24);
}
inline bool magic(const unsigned char* p,size_t n) {return n>=8 && std::memcmp(p,"TSKIMG1\0",8)==0;}
struct Header {unsigned w,h;std::string base;size_t payload;};
inline Header header(const Bytes& b) {
    if(b.size()<20 || !magic(b.data(),b.size()))throw std::runtime_error("Invalid packed image signature");
    Header h{u32(&b[8]),u32(&b[12]),{},0};auto n=u32(&b[16]);
    if(!h.w||!h.h||h.w>=65536||h.h>=65536||uint64_t(h.w)*h.h>128*1024*1024||n>4096||20ull+n>=b.size())
        throw std::runtime_error("Invalid packed image dimensions or length");
    h.payload=20+n;h.base.assign(reinterpret_cast<const char*>(&b[20]),n);
    if(h.base.find("..")!=std::string::npos||h.base.find(':')!=std::string::npos||h.base.find('>')!=std::string::npos||h.base.find('\0')!=std::string::npos||(!h.base.empty()&&h.base[0]=='/'))
        throw std::runtime_error("Invalid packed image reference");
    return h;
}
inline std::shared_ptr<Image> full(const Bytes& b,bool requireFull=false) {
    auto h=header(b);
    if(requireFull&&!h.base.empty())throw std::runtime_error("Nested packed image reference");
    auto out=std::make_shared<Image>();out->w=h.w;out->h=h.h;out->rgba.resize(size_t(h.w)*h.h*4);
    int w=0,height=0;
    if(!WebPGetInfo(b.data()+h.payload,b.size()-h.payload,&w,&height)||unsigned(w)!=h.w||unsigned(height)!=h.h||
       !WebPDecodeRGBAInto(b.data()+h.payload,b.size()-h.payload,out->rgba.data(),out->rgba.size(),h.w*4))
        throw std::runtime_error("Cannot decode lossless packed image");
    return out;
}
// The bounded immutable base cache is separate from the engine's graphic cache.
// A mutex protects publication; no engine storage call is made under the lock.
inline std::shared_ptr<Image> decode(const Bytes& b,const std::function<Bytes(const std::string&)>& read) {
    auto h=header(b);auto out=full(b);if(h.base.empty())return out;
    struct Entry {std::string name;std::shared_ptr<Image> image;uint64_t used=0;};
    static std::mutex mutex;static std::vector<Entry> cache;static uint64_t clock=0;
    std::shared_ptr<Image> base;
    {std::lock_guard<std::mutex> lock(mutex);for(auto& e:cache)if(e.name==h.base){e.used=++clock;base=e.image;break;}}
    if(!base){
        base=full(read(h.base),true);
        std::lock_guard<std::mutex> lock(mutex);
        size_t size=base->rgba.size();for(const auto& e:cache)size+=e.image->rgba.size();
        while(!cache.empty()&&(size>32*1024*1024||cache.size()>=16)){
            auto it=cache.begin();for(auto p=cache.begin();p!=cache.end();++p)if(p->used<it->used)it=p;
            size-=it->image->rgba.size();cache.erase(it);
        }
        if(base->rgba.size()<=32*1024*1024)cache.push_back({h.base,base,++clock});
    }
    if(base->w!=out->w||base->h!=out->h)throw std::runtime_error("Packed image reference dimensions differ");
    for(size_t i=0;i<out->rgba.size();++i)out->rgba[i]^=base->rgba[i];
    return out;
}
}
