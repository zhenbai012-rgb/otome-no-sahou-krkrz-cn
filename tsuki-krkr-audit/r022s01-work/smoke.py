import sys, json, shutil
from pathlib import Path
AUDIT = Path(r'D:/Projects/tsuki-otome/tsuki-krkr-audit')
sys.path.insert(0, str(AUDIT / 'r019-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'r018-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'pipeline'))
import r018_host as H
import r019_host as H19
from xp3_reader import XP3Reader
from stage_integrated import write_compact

OUT = AUDIT / 'r022s01-work'
base_patch = AUDIT / 'r019-work' / 'out' / 'patch.xp3'
reader = XP3Reader(base_patch.read_bytes())
files = {n: reader.read(n) for n in reader.files}
files['system/qlie_abmp.ks'] = H.utf16((AUDIT / 'krkr/system/qlie_abmp.ks').read_text(encoding='utf-8'))
files['system/qlie_title.ks'] = H.utf16((AUDIT / 'krkr/system/qlie_title.ks').read_text(encoding='utf-8'))
patch = OUT / 'smoke-patch.xp3'
write_compact(patch, files, compress_scripts=True)
H19.PATCH = patch

fixture = r'''
kag.visible=false;global.TsukiSkipTitle=false;global.TsukiTestPreload=false;
System.exceptionHandler=function(e){global.Debug.message("S01_FAIL "+(typeof e=="String"?e:e.message));global.System.exit();return true;};
global.AB=%[stage:0,at:0];
global.AB.emit=function(k,v){global.Debug.message("S01RESULT "+k+"="+v);};
global.AB.cap=function(name){
 var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.setSize(1280,720);l.face=global.dfAlpha;l.fillRect(0,0,1280,720,0);
 l.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);l.saveLayerImage(global.System.exePath+name+".bmp","bmp32");invalidate l;
 var r=new global.Layer(global.kag,global.kag.fore.base);r.visible=false;r.setImageSize(1280,720);r.setSize(1280,720);r.face=global.dfAlpha;r.fillRect(0,0,1280,720,0);
 r.piledCopy(0,0,global.QTitle.owner.root,0,0,1280,720);r.saveLayerImage(global.System.exePath+name+"_root.bmp","bmp32");invalidate r;
};
global.AB.tick=function(){
 var t=global.AB,q=global.QTitle,now=global.System.getTickCount();if(now<t.at)return;
 if(t.stage==0){
  global.Math.random=function(){return 0.25;};
  for(var ri=0;ri<global.QABMP.random.count;ri++)global.QABMP.random[ri]=(ri*7919+12345)%16777216;
  t.emit("mods","sakura="+(typeof q.sakuraKey=="undefined"?"none":q.sakuraKey)+" qabmp="+int(typeof global.QABMP!="undefined"));
  q.open(false);
  q.timer.enabled=false;
  try{global.QTransitions.stop(false);}catch(e){t.emit("trans",e);}
  t.emit("opened","sakura="+(q.sakuraKey===void?"none":q.sakuraKey)+" back="+(q.backCompKey===void?"none":q.backCompKey)+" owner="+int(q.owner!==void)+" tg="+int(q.owner.titleGpu===true));
  t.stage=1;t.at=now+100;return;
 }
 if(t.stage==1){
  var alias=global.QABMPData.aliases['script/title/back.b'];
  var vals=[0,0,0];
  q.started=now-3500;q.pausedAt=0;q.bgElapsed=void;q.introSkipped=false;q.introDone=false;
  global.QABMP.titleGpuArmed=1;global.QABMP.titleGpuFailed=false;
  var n0=q.owner.nodeIndex;
  global.QABMP.render(q.owner,alias,3500,q.surface,vals);
  global.QABMP.titleGpuArmed=0;
  t.emit("pose3500","nodes="+q.owner.nodeIndex+" ctx="+int(q.owner.titleGpuContext===true)+" active="+int(q.owner.titleGpuActive===true)+" rec="+int(q.owner.gpuPetalRecorded||0)+" maxNode="+n0);
  t.cap("smoke3500");
  q.timer.enabled=false;
  q.started=now-5200;q.bgElapsed=void;q.introSkipped=false;q.introDone=false;
  global.QABMP.titleGpuArmed=1;global.QABMP.titleGpuFailed=false;
  global.QABMP.render(q.owner,alias,5200,q.surface,vals);
  global.QABMP.titleGpuArmed=0;
  t.emit("pose5200","nodes="+q.owner.nodeIndex+" ctx="+int(q.owner.titleGpuContext===true)+" active="+int(q.owner.titleGpuActive===true)+" rec="+int(q.owner.gpuPetalRecorded||0));
  t.cap("smoke5200");
  t.emit("done",1);global.System.exit();return;
 }
};
global.AB.timer=new global.Timer(global.AB.tick,"");global.AB.timer.interval=20;global.AB.timer.enabled=true;
'''
meta = H19.prepare('r022s01-smoke', fixture)
cap = AUDIT / 'r019-work' / 'run' / 'r022s01-smoke'
for old in cap.glob('smoke*.bmp'):
    old.unlink()
code, log, result = H19.run('r022s01-smoke', timeout=120)
(OUT / 'smoke.log').write_text(log, encoding='utf-8')
for line in log.splitlines():
    if 'S01' in line or 'TITLE_GPU' in line or 'exception' in line.lower() or 'TJS' in line:
        print(line)
print('exit', code, 'bmp', len(list(cap.glob('smoke*.bmp'))))