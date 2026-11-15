"""Execute the pinned BMP writer/offset reader under non-Windows struct layout.

The stream/bitmap adapters are minimal; the writer, header parser and header
structs are extracted verbatim from the actual native core, not reimplemented.
This supplements (does not replace) Android device testing and full KAG checks.
"""
import hashlib
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import zipfile
from PIL import Image
from patch_bmp_storage import CORE, patch

ENV = Path('D:/Dev/TsukiAndroid')
WORK = ENV / 'bmp-storage-contract'

PREAMBLE = r'''
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <vector>
#include <string>
#include <stdexcept>
#undef _WIN32
using tjs_uint8=uint8_t;using tjs_uint16=uint16_t;using tjs_uint32=uint32_t;
using tjs_uint64=uint64_t;using tjs_uint=unsigned;using tjs_int=int;
using tjs_char=char;using tjs_error=int;using ttstr=std::string;
using tTVPGraphicSizeCallback=void*;using tTVPGraphicScanLineCallback=void*;
using tTVPMetaInfoPushCallback=void*;using tTVPGraphicLoadMode=int;
constexpr int BI_RGB=0,batMulAlpha=0,TJS_MEMBERMUSTEXIST=0;
#define TJS_W(x) x
#define TJS_N(x) x
#define TJS_SUCCEEDED(x) ((x)>=0)
const char *TVPImageLoadError="load",*TVPNotWindowsBmp="magic",*TVPUnsupportedHeaderVersion="header";
void TVPThrowExceptionMessage(const char*,const char* m){throw std::runtime_error(m);}
struct tTJSVariant{int AsInteger(){return 0;}};
struct iTJSDispatch2{int PropGet(int,const char*,void*,tTJSVariant*,void*){return -1;}};
struct iTJSBinaryStream{
 std::vector<uint8_t>b;size_t pos=0;
 uint64_t GetPosition(){return pos;}uint64_t GetSize(){return b.size();}
};
void TVPWriteBuffer(iTJSBinaryStream*s,const void*p,size_t n){auto*q=(const uint8_t*)p;s->b.insert(s->b.end(),q,q+n);}
void TVPReadBuffer(iTJSBinaryStream*s,void*p,size_t n){if(n>s->b.size()-s->pos)throw std::runtime_error("truncated");if(n)memcpy(p,s->b.data()+s->pos,n);s->pos+=n;}
uint16_t TVPReadI16LE(iTJSBinaryStream*s){uint8_t b[2];TVPReadBuffer(s,b,2);return b[0]|b[1]<<8;}
uint32_t TVPReadI32LE(iTJSBinaryStream*s){uint32_t a=TVPReadI16LE(s),b=TVPReadI16LE(s);return a|b<<16;}
void TVPStreamSetPosition(iTJSBinaryStream*s,uint64_t p){if(p>s->b.size())throw std::runtime_error("seek");s->pos=p;}
struct tTVPBaseBitmap{
 int w=160,h=90;std::vector<uint32_t>b;
 tTVPBaseBitmap():b(w*h){for(int y=0;y<h;y++)for(int x=0;x<w;x++)b[y*w+x]=0xff000000u|((x*3+y)&255)<<16|((y*7)&255)<<8|((x+y*11)&255);}
 int GetWidth()const{return w;}int GetHeight()const{return h;}
 const void*GetScanLine(int y)const{return b.data()+y*w;}
};
uint8_t TVP252DitherPalette[3][256]{};
void TVPDither32BitTo8Bit(uint8_t*,const uint32_t*,int,int,int){throw std::runtime_error("unused 8bit");}
'''

ADAPTER = r'''
std::vector<uint8_t>decoded;
void TVPInternalLoadBMP(void*,void*,void*,TVP_WIN_BITMAPINFOHEADER&bi,const uint8_t*,iTJSBinaryStream*s,int,int,int){
 const size_t pitch=((bi.biWidth*(bi.biBitCount/8)+3)/4)*4;
 decoded.resize(pitch*bi.biHeight);TVPReadBuffer(s,decoded.data(),decoded.size());
}
'''

MAIN = r'''
void fileout(const char*p,const std::vector<uint8_t>&b){FILE*f=fopen(p,"wb");if(!f)throw std::runtime_error("open");fwrite(b.data(),1,b.size(),f);fclose(f);}
int main(int argc,char**argv){try{
 tTVPBaseBitmap image;iTJSBinaryStream stream;
 TVPSaveAsBMP(nullptr,&stream,&image,argc>1?argv[1]:"bmp24",nullptr);
 fileout("written.bmp",stream.b);
 if(argc>2){stream.b[2]=248;stream.b[3]=168;stream.b[10]=56;}
 if(argc>3)stream.b.pop_back();
 TVPLoadBMP(nullptr,nullptr,nullptr,nullptr,nullptr,&stream,0,0);
 fileout("decoded.raw",decoded);
 printf("file_header=%u info_header=%u bytes=%u\n",unsigned(sizeof(TVP_WIN_BITMAPFILEHEADER)),unsigned(sizeof(TVP_WIN_BITMAPINFOHEADER)),unsigned(stream.b.size()));
 return 0;
}catch(const std::exception&e){fprintf(stderr,"%s\n",e.what());return 1;}}
'''


def section(text, start, end):
    return text[text.index(start):text.index(end, text.index(start))]


def harness(cpp, header):
    structs = section(header, '#ifdef _WIN32\n#pragma pack(push, 1)', '\nenum tTVPBMPAlphaType')
    loader = section(cpp, 'void TVPLoadBMP(', '// BMP saving handler')
    writer = section(cpp, 'static void TVPWriteLE16(', 'void TVPLoadHeaderBMP(')
    return PREAMBLE + structs + ADAPTER + loader + writer + MAIN


def verify_apk_writer(apk):
    """Inspect the actual shipped ARM64 writer, including a known-bad APK control."""
    WORK.mkdir(exist_ok=True)
    symbol='_Z12TVPSaveAsBMPPvPN3TJS16iTJSBinaryStreamEPK14tTVPBaseBitmapRKNS0_10tTJSStringEPNS0_13iTJSDispatch2E'
    objdump=ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-objdump.exe'
    def inspect(path, label):
        with zipfile.ZipFile(path) as z:binary=z.read('lib/arm64-v8a/libkrkrz.so')
        lib=WORK/(label+'.so');lib.write_bytes(binary)
        assembly=subprocess.check_output([str(objdump),'--disassemble-symbols='+symbol,str(lib)]).decode('utf-8')
        (WORK/(label+'-writer.txt')).write_text(assembly,encoding='utf-8')
        # Fixed uint32 wire constants compile as two mov-immediates (bfSize,
        # bfOffBits), while the old size_t sizeof expression used add #0x38.
        wire54=len(re.findall(r'\bmov\s+w\d+,\s*#0x36\b',assembly))==2
        return wire54,hashlib.sha256(binary).hexdigest()
    current,lib_sha=inspect(apk,'candidate')
    old=ENV.parent.parent/'Game/TsukiOtome_Android_Probe/0.1.11-probe/TsukiOtome-Android-Probe-0.1.11-probe-debug.apk'
    rejected,_=inspect(old,'old-0.1.11')
    return dict(ok=current and not rejected,actual_apk_writer_uses_54_bytes=current,
                old_0111_native_writer_rejected=not rejected,library_sha256=lib_sha)


def main():
    WORK.mkdir(exist_ok=True)
    source = CORE / 'GraphicsLoaderIntf.cpp'
    header = (CORE / 'GraphicsLoaderIntf.h').read_text(encoding='utf-8')
    original = subprocess.check_output(['git', 'show', 'HEAD:common/visual/GraphicsLoaderIntf.cpp'], cwd=CORE.parents[1]).decode('utf-8')
    compiler = shutil.which('g++')
    assert compiler, 'Native host compiler unavailable'
    checks = {}
    def build(label, text):
        directory = WORK / label;directory.mkdir(exist_ok=True)
        path = directory/'contract.cpp';path.write_text(harness(text, header), encoding='utf-8')
        subprocess.run([compiler,'-std=c++17','-O2','-static','-o',str(directory/'contract.exe'),str(path)],check=True,capture_output=True)
        return directory
    before = build('original', original)
    red = subprocess.run([str(before/'contract.exe'),'bmp24'],cwd=before,capture_output=True)
    data = (before/'written.bmp').read_bytes()
    checks['unpatched_android_layout_reproduces_decode_failure'] = red.returncode != 0 and b'truncated' in red.stderr
    checks['unpatched_file_exists_but_header_is_two_bytes_long'] = len(data)==43254 and struct.unpack_from('<I',data,2)[0]==43256 and struct.unpack_from('<I',data,10)[0]==56
    patch()
    patched = source.read_text(encoding='utf-8');after=build('patched',patched)
    for mode,bpp in [('bmp24',24),('bmp32',32)]:
        result=subprocess.run([str(after/'contract.exe'),mode],cwd=after,capture_output=True)
        assert result.returncode==0,result.stderr.decode()
        raw=(after/'written.bmp').read_bytes()
        checks[mode+'_wire_lengths_and_roundtrip'] = struct.unpack_from('<I',raw,2)[0]==len(raw) and struct.unpack_from('<I',raw,10)[0]==54 and raw[54:]==(after/'decoded.raw').read_bytes()
        with Image.open(after/'written.bmp') as image:
            checks[mode+'_external_decoder_pixels'] = image.size==(160,90) and all(image.convert('RGB').getpixel((x,y))==((x*3+y)&255,(y*7)&255,(x+y*11)&255) for y in range(90) for x in range(160))
    legacy=subprocess.run([str(after/'contract.exe'),'bmp24','legacy'],cwd=after,capture_output=True)
    checks['exact_legacy_thumbnail_retains_all_original_pixels'] = legacy.returncode==0 and data[54:]==(after/'decoded.raw').read_bytes()
    corrupt=subprocess.run([str(after/'contract.exe'),'bmp24','legacy','truncated'],cwd=after,capture_output=True)
    checks['other_truncated_images_remain_rejected']=corrupt.returncode!=0 and b'truncated' in corrupt.stderr
    # Cross-compile the actual header structs using the build's ARM64 toolchain.
    # Both lengths are independently checked; no Windows packing is in effect.
    structs=section(header,'#ifdef _WIN32\n#pragma pack(push, 1)','\nenum tTVPBMPAlphaType')
    arm=WORK/'arm64-layout.cpp'
    arm.write_text('using tjs_uint16=unsigned short;using tjs_uint32=unsigned;using tjs_int=int;\n'+structs+'\nstatic_assert(sizeof(TVP_WIN_BITMAPFILEHEADER)==16);static_assert(sizeof(TVP_WIN_BITMAPINFOHEADER)==40);\n',encoding='utf-8')
    clang=ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/clang++.exe'
    subprocess.run([str(clang),'--target=aarch64-linux-android29','-c',str(arm),'-o',str(WORK/'arm64-layout.o')],check=True,capture_output=True)
    checks['actual_android_arm64_abi_header_layout_confirmed']=True
    report=dict(ok=all(checks.values()),checks=checks,source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                actual_native_writer_executed=True,actual_native_header_parser_executed=True,
                adapters='in-memory bitmap/stream and pixel-body reader; not an Android full-engine run',android_device_verified=False)
    (ENV/'probe/bmp-storage-validation.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(report,indent=2))
    assert report['ok']


if __name__=='__main__':
    main()
