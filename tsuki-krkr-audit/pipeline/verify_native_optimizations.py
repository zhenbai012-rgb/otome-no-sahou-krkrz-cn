"""Confirm actual NDK command flags, LUT patch and equivalent pixel arithmetic."""
import hashlib
import json
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parents[1]
ENV=Path(r'D:\Dev\TsukiAndroid')

def main():
    candidates=list((ENV/'krkrz_android/app/.cxx/Debug').glob('*/arm64-v8a/compile_commands.json'))
    p=max(candidates,key=lambda p:p.stat().st_mtime)
    commands=json.loads(p.read_text(encoding='utf-8'));proof={}
    for suffix in ['LayerBitmapIntf.cpp','TransIntf.cpp','tvpgl.c','ResampleImage.cpp']:
        item=next(c for c in commands if c['file'].endswith(suffix));assert ' -O2 ' in item['command'],suffix
        proof[suffix]=dict(source=item['file'],command_sha256=hashlib.sha256(item['command'].encode()).hexdigest(),optimized=True)
    native=(ENV/'krkrz_dev/src/core/common/visual/TransIntf.cpp').read_text(encoding='utf-8')
    assert 'const unsigned a=BlendTable[rule[x]];' in native
    assert 'BlendTable[i]=TsukiQlieRuleAlpha' in native
    work=ENV/'effect-contract';work.mkdir(exist_ok=True)
    compiler=Path(r'E:\app\i686-16.1.0-release-mcf-dwarf-ucrt-rt_v14-rev1\mingw32\bin\g++.exe')
    subprocess.run([str(compiler),'-std=c++17','-O2',str(ROOT/'pipeline/test_qlie_rule.cpp'),'-o',str(work/'rule-test.exe')],check=True)
    subprocess.run([str(work/'rule-test.exe')],check=True)
    report=dict(ok=True,ndk_compilation_commands=str(p),hot_files=proof,rule_pixel_equivalence='all256alpha x256channelvalues; all301time x256maskvalues',
                rule_alpha_lut=True,android_draw_threads=4,android_performance_verified=False)
    (ENV/'probe/native-optimization-validation.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Native optimization PASS: actual -O2 on 4 hot sources, original-power LUT, exhaustive pixel/easing integer equivalence; Android FPS still requires device')

if __name__=='__main__':main()
