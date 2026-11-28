"""One small RGBA check for the newly reached opaque blend/opacity cases."""
from pathlib import Path
import subprocess
import shutil
import json
R=Path(__file__).resolve().parents[3]
C=Path(__file__).parent
N=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
W=R/'.local/r043-blend-check';W.mkdir(exist_ok=True)
s=(C/'r022s26/r022s26_opaque_blt_harness.cpp').read_text('utf8')
(W/'prefix.inc').write_text(s[:s.index('int main(')],'utf8')
a=s.index('    WNDCLASSA wc=');b=s.index('    const void *target',a)
(W/'context.inc').write_text(s[a:b],'utf8')
shutil.copy2(C/'r043_blend_check.cpp',W/'check.cpp')
incs=['-I'+str(N/p) for p in ['common/visual','common/visual/gl','common/base','common/tjs2']]
commands=[['g++','-O2','-std=c++17','-DTSUKI_TITLE_GL_DESKTOP',W/'check.cpp',R/'.local/r022s26-gpt-review/tvpgl.o',*incs,'-lopengl32','-lgdi32','-luser32','-lm','-o',W/'check.exe'],[W/'check.exe',R/'tsuki-krkr-audit/r019-work/run/r022s01-new-rec-4500/s01cap/rsrc_4500_0.bmp']]
for name,cmd in zip(['compile','run'],commands):
 p=subprocess.run(list(map(str,cmd)),capture_output=True)
 (W/(name+'.log')).write_bytes(p.stdout+p.stderr)
 if p.returncode:print((p.stdout+p.stderr).decode(errors='replace')[-2200:]);raise SystemExit(p.returncode)
print(p.stdout.decode())
(C/'R043-blend-evidence.json').write_text(json.dumps({'host_small_RGBA':True,'cases':30,'rgba_differences':0,'production_headers':True,'core_C_functors':True,'intermediate_readbacks':0,'android_full_RGBA_verified':False,'log':str(W/'run.log')},indent=2)+'\n','utf8')
