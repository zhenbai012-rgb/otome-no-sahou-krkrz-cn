"""Run the packaged production TJS parser, muted, in one bounded host process.
Only the planned setter is a spy; parsing/file IO/global title flag are real.
"""
from pathlib import Path
import json,sys,shutil,subprocess,hashlib
A=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(A/'pipeline'))
from host_process import write_test_xp3,wait_engine
W=Path('D:/Dev/TsukiAndroid/r022s28c-config-review')
W.mkdir(exist_ok=True,parents=True)
(W/'controlled-marker.json').write_text('{"task":"S28C-config-review"}')
shutil.copy2(A/'runtime/run/tvpwin32.exe',W/'test.exe')
(W/'tsuki-runtime.cfg').unlink(missing_ok=True)
cfg=(A/'krkr/system/qlie_runtime_config.ks').read_text('utf-8-sig').split('[iscript]',1)[1].split('[endscript]',1)[0]
start='''
global.QABMP=%[plannedEnabled:true];
global.QABMP.setPlannedEnabled=function(v){global.QABMP.plannedEnabled=v;};
Scripts.execStorage("config.tjs");
global.results=[];global.failures=0;
global.check=function(name,t,p){
 var ok=(global.TsukiTitleGpu===t && global.QABMP.plannedEnabled===p);
 global.results.push(name+"="+int(ok)+" title="+int(global.TsukiTitleGpu)+" planned="+int(global.QABMP.plannedEnabled)+" applied="+int(global.TsukiRuntimeConfig.applied));
 if(!ok)global.failures++;
};
global.check("missing",false,false);
'''
cases=[('false',['shutter_planned=false','title_gpu=false'],False,False),('true',['shutter_planned=false','title_gpu=true'],True,False),('invalid',['title_gpu=true','shutter_planned=TRUE'],False,False),('duplicate',['title_gpu=true','title_gpu=false'],False,False),('unknown',['title_gpu=true','other=false'],False,False),('title_only',['title_gpu=true'],True,False),('planned_legacy',['shutter_planned=true','title_gpu=false'],False,True)]
for name,lines,t,p in cases:
 start+='var lines='+json.dumps(lines)+';lines.save(System.exePath+"tsuki-runtime.cfg");global.TsukiRuntimeConfig.apply();global.check('+json.dumps(name)+','+str(t).lower()+','+str(p).lower()+');\n'
start+='global.results.push("failures="+global.failures);global.results.save(System.exePath+"results.txt");System.exit(global.failures?1:0);'
enc=lambda s:b'\xff\xfe'+s.encode('utf-16-le')
write_test_xp3(W/'data.xp3',{'startup.tjs':enc(start),'config.tjs':enc(cfg)})
with (W/'stdout.txt').open('wb')as out:
 proc=subprocess.Popen([str(W/'test.exe')],cwd=W,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
 try:code=wait_engine(proc,25)
 except subprocess.TimeoutExpired:proc.terminate();proc.wait();raise
result=(W/'results.txt').read_text('utf-16') if (W/'results.txt').exists() else ''
e={'host_only':True,'android_verified':False,'exit_code':code,'parser_sha256':hashlib.sha256(cfg.encode()).hexdigest(),'results':result,'stdout':str(W/'stdout.txt'),'muted':True,'ok':code==0 and 'failures=0' in result}
dst=A/'docs/t3-collab/R022-S28C-config-review.json';dst.write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e))
if not e['ok']:print((W/'stdout.txt').read_bytes().decode('cp932',errors='replace')[-3500:]);sys.exit(1)
