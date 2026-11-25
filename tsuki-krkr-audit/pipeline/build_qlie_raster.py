"""One shared raster kernel: built into ARM64, DLL adapter for old Windows KAG."""
from pathlib import Path
import hashlib,shutil,subprocess
ROOT=Path(__file__).resolve().parents[1]
CORE=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual')
STUB=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/plugins/tp_stub')
def patch():
    shutil.copy2(ROOT/'android/native/qlie_quad.h',CORE/'tsuki_qlie_quad.h')
    path=CORE/'LayerIntf.cpp';text=path.read_text(encoding='utf8')
    if '// Tsuki projected-quad method' not in text:
        text='#include "tsuki_qlie_quad.h"\n'+text
        anchor='TJS_BEGIN_NATIVE_METHOD_DECL(/*func. name*/operateStretch)'
        method='''// Tsuki projected-quad method; same entry ABI as the Windows DLL.
TJS_BEGIN_NATIVE_METHOD_DECL(qlieQuad)
{
 if(numparams<20)return TJS_E_BADPARAMCOUNT;
 double xy[8];for(int i=0;i<8;i++)xy[i]=static_cast<tjs_real>(*param[12+i]);
 TsukiQlieQuad(reinterpret_cast<uint8_t*>(static_cast<intptr_t>(static_cast<tjs_int64>(*param[0]))),*param[1],*param[2],*param[3],
  reinterpret_cast<const uint8_t*>(static_cast<intptr_t>(static_cast<tjs_int64>(*param[4]))),*param[5],*param[6],*param[7],
  static_cast<tjs_real>(*param[8]),static_cast<tjs_real>(*param[9]),static_cast<tjs_real>(*param[10]),static_cast<tjs_real>(*param[11]),xy);
 return TJS_S_OK;
}
TJS_END_NATIVE_STATIC_METHOD_DECL(qlieQuad)
'''
        assert text.count(anchor)==1;text=text.replace(anchor,method+anchor);path.write_text(text,encoding='utf8',newline='\n')
def build():
    out=ROOT/'runtime/run/plugin/qlieRaster.dll';inputs=[ROOT/'pipeline/qlie_raster_plugin.cpp',ROOT/'android/native/qlie_quad.h',STUB/'tp_stub.cpp',STUB/'tp_stub.h',Path(__file__)]
    signature=hashlib.sha256(b''.join(p.read_bytes() for p in inputs)).hexdigest();stamp=out.with_suffix('.sha256')
    if out.exists() and stamp.exists() and stamp.read_text()==signature:return
    compiler=Path('E:/app/i686-16.1.0-release-mcf-dwarf-ucrt-rt_v14-rev1/mingw32/bin/g++.exe')
    compat=ROOT/'build/raster-host-stub';compat.mkdir(exist_ok=True)
    # The 2017 MSVC engine uses explicit cdecl virtual interfaces. GCC's
    # default thiscall member ABI in the current cross-platform stub differs.
    (compat/'tp_stub.h').write_text((STUB/'tp_stub.h').read_text().replace('#define TJS_INTF_METHOD\n','#define TJS_INTF_METHOD __cdecl\n'),encoding='utf8')
    shutil.copy2(STUB/'tp_stub.cpp',compat/'tp_stub.cpp')
    subprocess.run([str(compiler),'-std=c++17','-O2','-shared','-static','-DTVP_tTVPXP3ArchiveExtractionFilter_CONVENTION=__stdcall','-Wl,--kill-at','-I'+str(compat),str(inputs[0]),str(compat/'tp_stub.cpp'),'-o',str(out)],check=True)
    stamp.write_text(signature)
if __name__=='__main__':patch();build()
