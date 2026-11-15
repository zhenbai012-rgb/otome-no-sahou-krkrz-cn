"""Patch only the isolated Android core's opt-in original-power rule path."""
from pathlib import Path
import shutil

ROOT=Path(__file__).resolve().parents[1]
CORE=Path(r'D:\Dev\TsukiAndroid\krkrz_dev\src\core\common\visual')

def patch():
    shutil.copy2(ROOT/'android/native/qlie_rule_blend.h',CORE/'tsuki_qlie_rule_blend.h')
    path=CORE/'TransIntf.cpp'
    text=path.read_text(encoding='utf-8')
    if '// Tsuki original-power transition' in text:
        if 'const unsigned a=TsukiQlieRuleAlpha(QlieElapsed, Time, rule[x], static_cast<unsigned>(QliePower));' in text:
            text=text.replace('const unsigned a=TsukiQlieRuleAlpha(QlieElapsed, Time, rule[x], static_cast<unsigned>(QliePower));',
                              'const unsigned a=BlendTable[rule[x]];')
            text=text.replace('if(QliePower >= 0) {\n        while(h--)',
                              'if(QliePower >= 0) {\n        for(unsigned i=0;i<256;++i) BlendTable[i]=TsukiQlieRuleAlpha(QlieElapsed, Time, i, static_cast<unsigned>(QliePower));\n        while(h--)')
            path.write_text(text,encoding='utf-8',newline='\n')
        return
    def replace(old,new):
        nonlocal text
        if text.count(old)!=1:raise RuntimeError('Pinned TransIntf layout changed')
        text=text.replace(old,new)
    replace('class tTVPUniversalTransHandler :', '#include "tsuki_qlie_rule_blend.h"\n// Tsuki original-power transition\nclass tTVPUniversalTransHandler :')
    replace('tjs_uint32 BlendTable[256];','tjs_uint32 BlendTable[256];\n\ttjs_int64 QliePower = -1;\n\ttjs_uint64 QlieElapsed = 0;')
    replace('\t\tRule->AddRef();','\t\tRule->AddRef();\n\t\toptions->GetAsNumber(TJS_W("qlie_power"), &QliePower);\n\t\tif(QliePower > 256) QliePower = 256;')
    anchor='tjs_error TJS_INTF_METHOD tTVPUniversalTransHandler::StartProcess('
    pos=text.index(anchor);part=text[pos:]
    old='if(TJS_FAILED(er)) return er;'
    part=part.replace(old,old+'\n\tQlieElapsed = tick - StartTick;',1)
    text=text[:pos]+part
    replace('\ttjs_int h = data->Height;\n\tif(Vague >= 512)', '''\ttjs_int h = data->Height;
    if(QliePower >= 0) {
        for(unsigned i=0;i<256;++i) BlendTable[i]=TsukiQlieRuleAlpha(QlieElapsed, Time, i, static_cast<unsigned>(QliePower));
        while(h--) {
            auto* out = reinterpret_cast<tjs_uint32*>(dest);
            const auto* before = reinterpret_cast<const tjs_uint32*>(src1);
            const auto* after = reinterpret_cast<const tjs_uint32*>(src2);
            for(tjs_int x=0; x<data->Width; ++x) {
                const unsigned a=BlendTable[rule[x]];
                out[x]=TsukiQlieRulePixel(before[x], after[x], a);
            }
            dest+=destpitch; src1+=src1pitch; src2+=src2pitch; rule+=rulepitch;
        }
        return;
    }
\tif(Vague >= 512)''')
    path.write_text(text,encoding='utf-8',newline='\n')

if __name__=='__main__':patch()
