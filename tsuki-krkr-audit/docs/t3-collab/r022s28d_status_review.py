"""Real TJS status writer with a stub stats receiver, no title/render/FPS claim."""
from pathlib import Path
import json,subprocess,shutil,sys
R=Path(__file__).resolve().parents[3];A=R/'tsuki-krkr-audit';sys.path.insert(0,str(A/'pipeline'))
from host_process import write_test_xp3,wait_engine
s=(A/'krkr/system/qlie_title.ks').read_text('utf-8');body=s[s.index('global.QTitle.writeGpuStatus=function'):s.index('global.QTitle.tick=function')]
W=Path('D:/Dev/TsukiAndroid/r022s28d-status-review');W.mkdir(parents=True,exist_ok=True);(W/'controlled-marker.json').write_text('{"task":"S28D-status-review"}');shutil.copy2(A/'runtime/run/tvpwin32.exe',W/'test.exe')
start='''global.TsukiTitleGpu=true;
global.QABMP=%[stats:%[raster:12,resize:3]];
global.QTitle=%[active:true,phase:"title",gpuStatusAt:-1000,gpuStatusRows:["#test","header"]];
global.Layer.qlieTitleGpuStats=function(){return [0,0,0,3,400,0,0,0,7,0,0,0,0,0,0,0,2,1,73,7,3];};
'''+body+'''
global.QTitle.writeGpuStatus(true);
var q=global.QTitle;var n=q.gpuStatusRows.count;
global.QTitle.writeGpuStatus();if(q.gpuStatusRows.count!=n)throw "not throttled";
global.TsukiTitleGpu=false;global.QTitle.writeGpuStatus(true);if(q.gpuStatusRows.count!=n)throw "off wrote";
global.TsukiTitleGpu=true;
for(var i=0;i<130;i++)global.QTitle.writeGpuStatus(true);
if(q.gpuStatusRows.count!=122)throw "unbounded";
var lines=[];lines.load(System.exePath+"title-gpu-runtime.csv");
if(lines.count<122 || lines[2].indexOf(",1,2,1,3,73,7,3,400,7,0,12,3")<0)throw "wrong native counters";
Debug.message("S28D_STATUS_PASS bounded=122 throttle=1 off_no_write=1 real_file=1");System.exit(0);
'''
enc=lambda s:b'\xff\xfe'+s.encode('utf-16-le');write_test_xp3(W/'data.xp3',{'startup.tjs':enc(start)})
with (W/'stdout.txt').open('wb')as out:
 p=subprocess.Popen([str(W/'test.exe')],cwd=W,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
 try:code=wait_engine(p,25)
 except subprocess.TimeoutExpired:p.terminate();p.wait();raise
out=(W/'stdout.txt').read_bytes().decode('cp932',errors='replace');ok=code==0 and 'S28D_STATUS_PASS' in out
e={'host_tjs_only':True,'native_stats_receiver_stub':True,'android_verified':False,'ok':ok,'exit_code':code,'stdout':str(W/'stdout.txt'),'output':str(W/'title-gpu-runtime.csv')}
(A/'docs/t3-collab/R022-S28D-status-review.json').write_text(json.dumps(e,indent=2)+'\n','utf-8');print(json.dumps(e));assert ok,out[-2500:]
