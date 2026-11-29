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
patch = OUT / 'diag-patch.xp3'
write_compact(patch, files, compress_scripts=True)
H19.PATCH = patch

fixture = r'''
kag.visible=false;global.TsukiSkipTitle=false;global.TsukiTestPreload=false;
System.exceptionHandler=function(e){global.Debug.message("S01_FAIL "+(typeof e=="String"?e:e.message));global.System.exit();return true;};
global.AB=%[stage:0,at:0,nP:0,nLeaf:0,nEntry:0];
global.AB.emit=function(k,v){global.Debug.message("S01RESULT "+k+"="+v);};
global.AB.tick=function(){
 var q=global.QTitle,now=global.System.getTickCount();if(now<global.AB.at)return;
 if(global.AB.stage==0){
  global.Math.random=function(){return 0.25;};
  for(var ri=0;ri<global.QABMP.random.count;ri++)global.QABMP.random[ri]=(ri*7919+12345)%16777216;
  global.AB.nRec=0;global.QABMP.s01Debug=true;
  global.QABMP.titlePetalRecord=function(r){
   global.AB.nRec++;
   if(global.AB.nRec<4)global.AB.emit("record","n="+global.AB.nRec+" node="+r.node+" quad="+int(r.quad)+" rect="+r.rect.join(",")+" clip="+r.clip.join(",")+" opa="+r.opacity+" blend="+r.blend+" mat="+r.matrix.join(",")+" proj="+(r.projected===void?"none":r.projected.join(",")));
  };
  global.AB.origParticles=global.QABMP.particles;
  global.QABMP.particles=function(owner,a,s,dst,values,overrides,parent,rgba,add,depth,path){
   global.AB.nP++;var mem=a.members[int(s.v9)];
   if(global.AB.nP<8)global.AB.emit("particles","n="+global.AB.nP+" v9="+s.v9+" name="+(a.members[int(s.v9)]===void?"?":a.members[int(s.v9)].name)+" nested="+(a.members[int(s.v9)]===void?"?":a.members[int(s.v9)].nested)+" sakura="+global.QTitle.sakuraKey+" n107="+s.v107+" depth="+a.depth+" extra0="+a.extra[0]+" rgba="+rgba.join(",")+" ownerTitle="+int(owner===global.QTitle.owner)+" act="+int(owner.titleGpuActive===true)+" qtype="+(typeof global.QTitle)+" same="+int(mem.nested===global.QTitle.sakuraKey)+" own="+int(owner===global.QTitle.owner));
   var r=global.AB.origParticles(owner,a,s,dst,values,overrides,parent,rgba,add,depth,path);
   if(global.AB.nP<8)global.AB.emit("particles_after","n="+global.AB.nP+" active="+int(owner.titleGpuActive===true)+" rec="+int(owner.gpuPetalRecorded||0));
   return r;
  };
  global.AB.origLeaf=global.QABMP.particleLeaf;
  global.QABMP.particleLeaf=function(owner,a,motion,tm,mat,rgba,add,dst){
   global.AB.nLeaf++;
   var plans=global.QABMP.simpleParticlePlan(a);
   if(global.AB.nLeaf<6)global.AB.emit("leaf","n="+global.AB.nLeaf+" depth="+a.depth+" extra0="+a.extra[0]+" motions="+a.motions.count+" plan="+(plans===false?-1:plans.count)+" motion="+motion+" alpha="+rgba[3]+" ctx="+int(owner.titleGpuContext===true)+" child="+int(owner.gpuPetalChild===true));
   var r=global.AB.origLeaf(owner,a,motion,tm,mat,rgba,add,dst);
   if(global.AB.nLeaf<6)global.AB.emit("leaf_after","n="+global.AB.nLeaf+" ret="+int(r)+" rec="+int(owner.gpuPetalRecorded||0)+" gpuPetal="+int(owner.gpuPetal!==void));
   return r;
  };
  global.AB.nEmit=0;global.AB.nQuad=0;
  global.AB.origEmit=global.QABMP.emit;
  global.QABMP.emit=function(owner,src,rect,mat,opacity,blend,dst){
   if(owner===global.QTitle.owner){global.AB.nEmit++;if(global.AB.nEmit<6)global.AB.emit("emit","n="+global.AB.nEmit+" m6="+mat[6]+" m7="+mat[7]+" gpu="+int(owner.gpuPetal!==void)+" ctx="+int(owner.titleGpuContext===true)+" act="+int(owner.titleGpuActive===true)+" opa="+opacity+" blend="+blend);}
   return global.AB.origEmit(owner,src,rect,mat,opacity,blend,dst);
  };
  global.AB.origQuad=global.QABMP.emitQuad;
  global.QABMP.emitQuad=function(owner,src,rect,mat,opacity,blend,dst){
   if(owner===global.QTitle.owner){global.AB.nQuad++;var qq=global.QABMP.projectQuad(mat,rect[2],rect[3]);if(global.AB.nQuad<14)global.AB.emit("quad","n="+global.AB.nQuad+" m6="+mat[6]+" m7="+mat[7]+" gpu="+int(owner.gpuPetal!==void)+" ctx="+int(owner.titleGpuContext===true)+" act="+int(owner.titleGpuActive===true)+" opa="+opacity+" blend="+blend+" pts="+(qq===void?"void":qq.join(",")));}
   return global.AB.origQuad(owner,src,rect,mat,opacity,blend,dst);
  };
  global.AB.origEntry=global.QABMP.titlePetalEntry;
  global.QABMP.titlePetalEntry=function(l,src,rect,mat,opacity,blend,left,top,right,bottom,node){
   global.AB.nEntry++;
   return global.AB.origEntry(l,src,rect,mat,opacity,blend,left,top,right,bottom,node);
  };
  q.open(false);q.timer.enabled=false;
  try{global.QTransitions.stop(false);}catch(e){global.AB.emit("trans",e);}
  global.AB.emit("opened","sakura="+q.sakuraKey+" back="+q.backCompKey+" tg="+int(q.owner.titleGpu===true));
  global.AB.stage=1;global.AB.at=now+100;return;
 }
 if(global.AB.stage==1){
  var alias=global.QABMPData.aliases['script/title/back.b'];
  global.AB.nRec=0;global.AB.nP=0;global.AB.nLeaf=0;global.AB.nEntry=0;global.AB.nEmit=0;global.AB.nQuad=0;
  q.started=now-3500;q.pausedAt=0;q.bgElapsed=void;q.introSkipped=false;q.introDone=false;
  global.QABMP.titleGpuArmed=1;global.QABMP.titleGpuFailed=false;
  global.QABMP.render(q.owner,alias,3500,q.surface,[0,0,0]);
  global.QABMP.titleGpuArmed=0;
  global.AB.emit("qdbg","s01="+int(global.QABMP.s01Debug===true)+" same="+int(global.QABMP.emitQuad===global.AB.origQuad)+" entryType="+(typeof global.QABMP.titlePetalEntry)+" paintType="+(typeof global.QABMP.paint)+" recType="+(typeof global.QABMP.titlePetalRecord)+" origEntryType="+(typeof global.AB.origEntry));
  global.AB.emit("pose3500","P="+global.AB.nP+" leaf="+global.AB.nLeaf+" entry="+global.AB.nEntry+" rec="+global.AB.nRec+" emit="+global.AB.nEmit+" quad="+global.AB.nQuad+" active="+int(q.owner.titleGpuActive===true)+" failed="+int(global.QABMP.titleGpuFailed===true)+" recorded="+int(q.owner.gpuPetalRecorded||0));
  global.AB.emit("done",1);global.System.exit();return;
 }
};
global.AB.timer=new global.Timer(global.AB.tick,"");global.AB.timer.interval=20;global.AB.timer.enabled=true;
'''
meta = H19.prepare('r022s01-diag', fixture)
code, log, result = H19.run('r022s01-diag', timeout=120)
(OUT / 'diag.log').write_text(log, encoding='utf-8')
for line in log.splitlines():
    if 'S01' in line or 'TITLE_GPU' in line or 'exception' in line.lower():
        print(line)
print('exit', code)