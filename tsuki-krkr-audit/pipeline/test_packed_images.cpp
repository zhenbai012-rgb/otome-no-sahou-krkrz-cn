#include "../android/native/packed_image.h"
#include <windows.h>
#include <bcrypt.h>
#include <fstream>
#include <iostream>
#include <sstream>
#include <unordered_map>
#include <iomanip>

static TsukiImage::Bytes read(const std::string& path) {
    std::ifstream in(path,std::ios::binary);if(!in)throw std::runtime_error("Missing packed image test file");
    return {std::istreambuf_iterator<char>(in),std::istreambuf_iterator<char>()};
}
static std::string digest(const TsukiImage::Bytes& bytes) {
    BCRYPT_ALG_HANDLE alg=nullptr;BCRYPT_HASH_HANDLE hash=nullptr;unsigned char out[32];
    if(BCryptOpenAlgorithmProvider(&alg,BCRYPT_SHA256_ALGORITHM,nullptr,0)||
       BCryptCreateHash(alg,&hash,nullptr,0,nullptr,0,0)||
       BCryptHashData(hash,const_cast<PUCHAR>(bytes.data()),bytes.size(),0)||
       BCryptFinishHash(hash,out,32,0))throw std::runtime_error("SHA256 test failure");
    BCryptDestroyHash(hash);BCryptCloseAlgorithmProvider(alg,0);
    std::ostringstream s;for(auto b:out)s<<std::hex<<std::setw(2)<<std::setfill('0')<<unsigned(b);return s.str();
}
int main(int argc,char** argv) {
    try {
        if(argc!=2)throw std::runtime_error("Expected a TSV inventory");
        std::ifstream f(argv[1]);std::string row;std::unordered_map<std::string,std::string> paths,hashes;
        while(std::getline(f,row)){
            auto a=row.find('\t'),b=row.find('\t',a+1);if(a==row.npos||b==row.npos)throw std::runtime_error("Invalid TSV");
            paths[row.substr(0,a)]=row.substr(a+1,b-a-1);hashes[row.substr(0,a)]=row.substr(b+1);
        }
        size_t count=0;uint64_t pixels=0;
        for(const auto& item:paths){
            auto image=TsukiImage::decode(read(item.second),[&](const std::string& n){return read(paths.at(n));});
            if(digest(image->rgba)!=hashes.at(item.first))throw std::runtime_error("Native pixel mismatch: "+item.first);
            ++count;pixels+=uint64_t(image->w)*image->h;
        }
        for(size_t len=0;len<20;++len){
            bool failed=false;try{TsukiImage::header(TsukiImage::Bytes(len));}catch(const std::exception&){failed=true;}
            if(!failed)throw std::runtime_error("Malformed header accepted");
        }
        std::cout<<"NATIVE_PACKED_IMAGE_PASS images="<<count<<" pixels="<<pixels<<" malformed_headers=20\n";
    }catch(const std::exception& e){std::cerr<<"NATIVE_PACKED_IMAGE_FAIL "<<e.what()<<"\n";return 1;}
}
