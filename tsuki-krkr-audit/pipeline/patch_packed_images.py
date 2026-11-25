"""Install the guarded Android-only lossless transport decoder reproducibly."""
import json,shutil
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
def patch():
    visual=CORE/'common/visual'
    for n in ('packed_image.h','packed_image_tvp.h'):shutil.copy2(ROOT/'android/native'/n,visual/n)
    p=visual/'LoadPNG.cpp';s=p.read_text(encoding='utf8')
    include='#ifdef ANDROID\n#include "packed_image_tvp.h"\n#endif\n'
    if include not in s:s=s.replace('#include "ScriptMgnIntf.h"','#include "ScriptMgnIntf.h"\n'+include)
    anchor='iTJSBinaryStream *src, tjs_int keyidx,  tTVPGraphicLoadMode mode)\n{'
    replacement=anchor+'\n#ifdef ANDROID\n\tif(TsukiLoadPackedImage(src,callbackdata,sizecallback,scanlinecallback,mode))return;\n#endif'
    if replacement not in s:assert s.count(anchor)==1;s=s.replace(anchor,replacement)
    anchor='void TVPLoadHeaderPNG(void* formatdata, iTJSBinaryStream *src, iTJSDispatch2** dic )\n{'
    replacement=anchor+'\n#ifdef ANDROID\n\tif(TsukiLoadPackedHeader(src,dic))return;\n#endif'
    if replacement not in s:assert s.count(anchor)==1;s=s.replace(anchor,replacement)
    p.write_text(s,encoding='utf8')
    p=CORE/'vcpkg.json';v=json.loads(p.read_text());dep={'name':'libwebp','default-features':False}
    if dep not in v['dependencies']:v['dependencies'].append(dep);p.write_text(json.dumps(v,indent=2)+'\n')
    p=CORE/'CMakeLists.txt';s=p.read_text(encoding='utf8');s=s.replace('target_link_libraries(${LIBNAME} PUBLIC WebP::webpdecoder)','target_link_libraries(${EXENAME} PRIVATE WebP::webpdecoder)');extra='\n# Tsuki lossless image transport (Android only).\nif(ANDROID)\n  find_package(WebP CONFIG REQUIRED)\n  target_link_libraries(${EXENAME} PRIVATE WebP::webpdecoder)\nendif()\n'
    if extra not in s:s+=extra
    p.write_text(s,encoding='utf8')
if __name__=='__main__':patch()
