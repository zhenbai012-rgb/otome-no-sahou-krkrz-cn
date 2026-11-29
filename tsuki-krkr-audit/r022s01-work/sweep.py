import sys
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
reader = XP3Reader((AUDIT / 'r019-work' / 'out' / 'patch.xp3').read_bytes())
files = {n: reader.read(n) for n in reader.files}
files['system/qlie_abmp.ks'] = H.utf16((AUDIT / 'krkr/system/qlie_abmp.ks').read_text(encoding='utf-8'))
files['system/qlie_title.ks'] = H.utf16((AUDIT / 'krkr/system/qlie_title.ks').read_text(encoding='utf-8'))
patch = OUT / 'sweep-patch.xp3'
write_compact(patch, files, compress_scripts=True)
H19.PATCH = patch

fixture = r'''
kag.visible=false;global.TsukiSkipTitle=false;global.TsukiTestPreload=false;
System.exceptionHandler=function(e){global.Debug.message("S01_FAIL "+(typeof e=="String"?e:e.message));global.System.exit();return true;};
global.AB=%[stage:0,at:0,ti:0,times:[0,500,1000,1500,2000,2500,3000,3500,4000,4500,5000,6000,7000,8000,9000,10000,11000,11500],nQuad:0,nOn:0,nEntry:0,nOff:0];
global.AB.emit=function(k,v){global.Debug.message("S01RESULT "+k+"="+v);};
global.AB.tick=function(){
 var q=global.QTitle,now=global.System.getTickCount();if(now<global.AB.at)return;
 if(global.AB.stage==0){
  global.Math.random=function(){return 0.25;};
  for(var ri=0;ri<global.QABMP.random.count;ri++)global.QABMP.random[ri]=(ri*7919+12345)%16777216;
  global.QABMP.titlePetalRecord=function(r){
   global.AB.nEntry++;
   var c=r.clip;
   if(c[2]>c[0] && c[3]>c[1])global.AB.nOn++;else global.AB.nOff++;
  };
  q.open(false);q.timer.enabled=false;
  try{global.QTransitions.stop(false);}catch(e){}
  global.AB.emit("opened","sakura="+q.sakuraKey+" back="+q.backCompKey);
  global.AB.stage=1;global.AB.at=now+100;return;
 }
 if(global.AB.stage==1){
  if(global.AB.ti>=global.AB.times.count){global.AB.emit("done",1);global.System.exit();return;}
  var t=global.AB.times[global.AB.ti];
  global.AB.nEntry=0;global.AB.nOn=0;global.AB.nOff=0;
  var alias=global.QABMPData.aliases['script/title/back.b'];
  q.started=now-t;q.pausedAt=0;q.bgElapsed=void;q.introSkipped=false;q.introDone=false;
  global.QABMP.titleGpuArmed=1;global.QABMP.titleGpuFailed=false;
  global.QABMP.render(q.owner,alias,t,q.surface,[0,0,0]);
  global.QABMP.titleGpuArmed=0;
  global.AB.emit("sweep","t="+t+" entry="+global.AB.nEntry+" on="+global.AB.nOn+" off="+global.AB.nOff+" nodes="+q.owner.nodeIndex+" active="+int(q.owner.titleGpuActive===true)+" rec="+int(q.owner.gpuPetalRecorded||0));
  global.AB.ti++;global.AB.at=now+60;return;
 }
};
global.AB.timer=new global.Timer(global.AB.tick,"");global.AB.timer.interval=20;global.AB.timer.enabled=true;
'''
meta = H19.prepare('r022s01-sweep', fixture)
code, log, result = H19.run('r022s01-sweep', timeout=180)
(OUT / 'sweep.log').write_text(log, encoding='utf-8')
for line in log.splitlines():
    if 'S01RESULT sweep' in line or 'S01_FAIL' in line:
        print(line)
print('exit', code)