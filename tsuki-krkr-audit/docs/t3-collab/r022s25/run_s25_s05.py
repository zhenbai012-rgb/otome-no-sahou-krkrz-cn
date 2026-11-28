"""R022-S01 entry-contract harness (real Windows KAG CPU host, muted).

Builds two test patches from the R019 production patch base:
  new      = current production system/qlie_abmp.ks
  baseline = qlie_abmp.before.ks (task-before SHA256 0286A14B...)

The fixture opens the real title, steps the real ABMP clocks to a fixed pose,
then renders the real back.b once with titleGpuArmed=1.  Recording mode installs
only a receiver for the production titlePetalEntry; it always returns 2, so the
original CPU raster still runs.  No registration sequence is computed in TJS.
"""
from __future__ import annotations

import hashlib
import json
import shutil
import struct
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parents[2]
sys.path.insert(0, str(AUDIT / 'r019-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'r018-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'pipeline'))
import r018_host as H  # noqa: E402
import r019_host as H19  # noqa: E402
from xp3_reader import XP3Reader  # noqa: E402
from stage_integrated import write_compact  # noqa: E402

OUT = AUDIT / '.local-r022s25-s05'
CAP = OUT / 'cap'
CASE_ROOT = AUDIT / 'r019-work' / 'run'
BASE_PATCH = AUDIT / 'r019-work' / 'out' / 'patch.xp3'
BEFORE = AUDIT / 'docs/t3-collab/r022s01/qlie_abmp.before.ks'
NEW_SRC = AUDIT / 'krkr/system/qlie_abmp.ks'
TITLE_SRC = AUDIT / 'krkr/system/qlie_title.ks'


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def patch_for(source: Path, tag: str) -> Path:
    reader = XP3Reader(BASE_PATCH.read_bytes())
    files = {n: reader.read(n) for n in reader.files}
    files['system/qlie_abmp.ks'] = H.utf16(source.read_text(encoding='utf-8'))
    files['system/qlie_title.ks'] = H.utf16(TITLE_SRC.read_text(encoding='utf-8'))
    patch = OUT / f'{tag}-patch.xp3'
    write_compact(patch, files, compress_scripts=True)
    return patch


FIXTURE = r'''
kag.visible=false;global.TsukiSkipTitle=false;global.TsukiTestPreload=false;global.TsukiTitleGpu=false;
System.exceptionHandler=function(e){global.Debug.message("S05_FAIL "+(typeof e=="String"?e:e.message));global.System.exit();return true;};
global.AB=%[stage:0,at:0,pose:__POSE__,mode:"__MODE__",phase:0,psDepth:0,trSeq:0,regSeq:0,regN:0,mathRand:0,planLogged:false,quadLogged:false,affineLogged:false,dir:global.System.exePath+"s05cap/"];
global.AB.note=function(k,v){global.Debug.message("S05_"+k+"="+v);};
global.AB.saveLayer=function(prefix,layer){
 var n=prefix+"_"+global.AB.pose+"_"+global.AB.trSeq+".bmp";global.AB.trSeq++;
 layer.saveLayerImage(global.AB.dir+n,"bmp32");return n;
};
global.AB.saveReg=function(prefix,layer){
 var n=prefix+"_"+global.AB.pose+"_"+global.AB.regSeq+".bmp";global.AB.regSeq++;
 layer.saveLayerImage(global.AB.dir+n,"bmp32");return n;
};
global.AB.clipOf=function(mat,w,h){
 var pts=global.QABMP.projectQuad(mat,w,h);if(pts===void)return "void";
 var l=global.Math.max(0,int(global.Math.floor(global.Math.min(pts[0],pts[2],pts[4],pts[6]))));
 var t=global.Math.max(0,int(global.Math.floor(global.Math.min(pts[1],pts[3],pts[5],pts[7]))));
 var r=global.Math.min(1280,int(global.Math.ceil(global.Math.max(pts[0],pts[2],pts[4],pts[6]))));
 var b=global.Math.min(720,int(global.Math.ceil(global.Math.max(pts[1],pts[3],pts[5],pts[7]))));
 return l+","+t+","+r+","+b;
};
global.AB.ptsOf=function(mat,w,h){var p=global.QABMP.projectQuad(mat,w,h);return p===void?"void":p.join(",");};
global.AB.clipAffine=function(mat,w,h){
 var xs=[mat[9],mat[9]+mat[0]*w,mat[9]+mat[1]*h,mat[9]+mat[0]*w+mat[1]*h];
 var ys=[mat[10],mat[10]+mat[3]*w,mat[10]+mat[4]*h,mat[10]+mat[3]*w+mat[4]*h];
 var l=global.Math.max(0,int(global.Math.floor(global.Math.min(xs[0],xs[1],xs[2],xs[3]))));
 var t=global.Math.max(0,int(global.Math.floor(global.Math.min(ys[0],ys[1],ys[2],ys[3]))));
 var r=global.Math.min(1280,int(global.Math.ceil(global.Math.max(xs[0],xs[1],xs[2],xs[3]))));
 var b=global.Math.min(720,int(global.Math.ceil(global.Math.max(ys[0],ys[1],ys[2],ys[3]))));
 return l+","+t+","+r+","+b;
};
global.AB.clockString=function(owner){
 if(global.AB.clockKeys===void)return "-";
 var ks=[];for(var i=0;i<global.AB.clockKeys.count;i++)ks.push(global.AB.clockKeys[i]);ks.sort();var out=[];
 for(var i=0;i<ks.count;i++)out.push(ks[i]+":"+global.AB.clockState[ks[i]]);
 return out.join(";");
};
global.AB.capFrame=function(name,layer){
 var l=new global.Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.setSize(1280,720);l.face=global.dfAlpha;l.fillRect(0,0,1280,720,0);
 l.piledCopy(0,0,layer,0,0,1280,720);l.saveLayerImage(global.AB.dir+name+".bmp","bmp32");invalidate l;
};
global.AB.freeze=function(t){
 var q=global.QTitle;q.timer.enabled=false;q.pausedAt=0;q.mouseX=640;
 q.started=global.System.getTickCount()-t;q.bgElapsed=void;q.introSkipped=false;q.introDone=false;q.runBase=0;q.animBase=0;
};
global.AB.install=function(){
 global.AB.clockKeys=[];global.AB.clockState=%[];global.AB.clockSeen=%[];
 global.AB.origClockStep=global.QABMP.clockStep;
 global.QABMP.clockStep=function(owner,path,m,time,values,size){
  var c=global.AB.origClockStep(owner,path,m,time,values,size);
  if(owner===global.QTitle.owner){
   if(global.AB.clockSeen[path]===void){global.AB.clockSeen[path]=true;global.AB.clockKeys.push(path);}
   var ts=[];for(var j=0;j<c.tracks.count;j++)ts.push(int(c.tracks[j].time));
   global.AB.clockState[path]=ts.join(",");
  }
  return c;
 };
 global.AB.origParticles=global.QABMP.particles;
 global.QABMP.particles=function(owner,a,s,dst,values,overrides,parent,rgba,add,depth,path){
  var m=a.members[int(s.v9)];
  var hit=(owner===global.QTitle.owner && m!==void && m.nested!==void && m.nested===global.QTitle.sakuraKey);
  if(hit && global.AB.phase==1 && !global.AB.planLogged){
   global.AB.planLogged=true;
   var ch=global.QABMP.data(m.nested),pl=global.QABMP.simpleParticlePlan(ch);
   global.AB.note("PLAN","containerDepth="+a.depth+"|member="+m.name+"|childDepth="+ch.depth+"|extra0="+ch.extra[0]+"|motions="+ch.motions.count+"|plan="+(pl===false?-1:pl.count));
  }
  if(hit)global.AB.psDepth++;
  var r;
  try{r=global.AB.origParticles(owner,a,s,dst,values,overrides,parent,rgba,add,depth,path);}
  catch(e){if(hit)global.AB.psDepth--;throw e;}
  if(hit)global.AB.psDepth--;
  return r;
 };
 global.AB.origEmit=global.QABMP.emit;
 global.QABMP.emit=function(owner,src,rect,mat,opacity,blend,dst){
  var quad=(mat[6]!=0 || mat[7]!=0);
  var before=owner.nodeIndex;var m0b=mat[0];var m9b=mat[9];
  var r=global.AB.origEmit(owner,src,rect,mat,opacity,blend,dst);
  var after=owner.nodeIndex;
  if(global.AB.phase==1 && owner===global.QTitle.owner && after>before && !quad){
   var matT=mat;
   if(owner.project){
    var z=1000+mat[11];
    if(z>=10){var f=1000/z,pj=[];for(var j=0;j<12;j++)pj.push(mat[j]);pj[0]*=f;pj[1]*=f;pj[3]*=f;pj[4]*=f;pj[9]=640+(mat[9]-640)*f;pj[10]=360+(mat[10]-360)*f;matT=pj;}
   }
   var sn=global.AB.psDepth>0?global.AB.saveLayer("esrc",src):"-";
   if(global.AB.psDepth>0 && !global.AB.affineLogged){global.AB.affineLogged=true;global.AB.note("PATH","emit|node="+before+"|m6="+mat[6]+"|m7="+mat[7]);}
   global.AB.note("TRACE","E|node="+before+"|sak="+int(global.AB.psDepth>0)+"|ctx="+int(owner.titleGpuContext===true)+"|rect="+rect[0]+","+rect[1]+","+rect[2]+","+rect[3]+"|mat="+matT.join(",")+"|opa="+int(opacity)+"|blend="+blend+"|clip="+global.AB.clipAffine(matT,rect[2],rect[3])+"|pts=-|src="+sn);
  }
  return r;
 };
 global.AB.origQuad=global.QABMP.emitQuad;
 global.QABMP.emitQuad=function(owner,src,rect,mat,opacity,blend,dst){
  var before=owner.nodeIndex;
  var pts=global.AB.ptsOf(mat,rect[2],rect[3]);
  var r=global.AB.origQuad(owner,src,rect,mat,opacity,blend,dst);
  var after=owner.nodeIndex;
  if(global.AB.phase==1 && owner===global.QTitle.owner && after>before){
   var sn=global.AB.psDepth>0?global.AB.saveLayer("esrc",src):"-";
   if(global.AB.psDepth>0 && !global.AB.quadLogged){global.AB.quadLogged=true;global.AB.note("PATH","emitQuad|node="+before+"|m6="+mat[6]+"|m7="+mat[7]);}
   global.AB.note("TRACE","Q|node="+before+"|sak="+int(global.AB.psDepth>0)+"|ctx="+int(owner.titleGpuContext===true)+"|rect="+rect[0]+","+rect[1]+","+rect[2]+","+rect[3]+"|mat="+mat.join(",")+"|opa="+int(opacity)+"|blend="+blend+"|clip="+global.AB.clipOf(mat,rect[2],rect[3])+"|pts="+pts+"|src="+sn);
  }
  return r;
 };
 if(global.AB.mode=="quadstub" || global.AB.mode=="petal1" || global.AB.mode=="throw" || global.AB.mode=="zero"){
  global.Layer.qlieTitleGpuPetal=function(l,src,sx,sy,sw,sh,a,b,c,d,tx,ty,left,top,right,bottom,opa,blend){
   if(global.AB.phase!=1)return 2;
   global.AB.areg=(global.AB.areg||0)+1;
   var an=global.AB.saveReg("asrc",src);
   global.AB.note("AREG","rect="+sx+","+sy+","+sw+","+sh+"|opa="+opa+"|blend="+blend+"|src="+an);
   return global.AB.mode=="petal1"?1:2;
  };
  global.Layer.qlieTitleGpuQuad=function(l,src,sx,sy,sw,sh,q0,q1,q2,q3,q4,q5,q6,q7,left,top,right,bottom,opa,blend){
   if(global.AB.phase!=1)return 2;
   global.AB.regN++;
   var sn=global.AB.saveReg("qsrc",src);
   global.AB.note("QREG","rect="+sx+","+sy+","+sw+","+sh+"|quad="+q0+","+q1+","+q2+","+q3+","+q4+","+q5+","+q6+","+q7+"|clip="+left+","+top+","+right+","+bottom+"|opa="+opa+"|blend="+blend+"|src="+sn);
   if(global.AB.mode=="throw" && global.AB.regN==1)throw "S05_THROW";
   return global.AB.mode=="zero"?0:2;
  };
 }
 if(global.AB.mode=="rec"){
  global.QABMP.titlePetalRecord=function(r){
   if(global.AB.phase!=1)return;
   global.AB.regN++;
   if(global.AB.mode=="throw" && global.AB.regN==1)throw "S05_REJECT";
   var sn=global.AB.saveReg("rsrc",r.src);
   global.AB.note("REG","node="+r.node+"|rect="+r.rect.join(",")+"|mat="+r.matrix.join(",")+"|opa="+r.opacity+"|blend="+r.blend+"|clip="+r.clip.join(",")+"|quad="+int(r.quad)+"|pts="+(r.projected===void?"-":r.projected.join(","))+"|src="+sn);
  };
 }
};
global.AB.tick=function(){
 var q=global.QTitle,now=global.System.getTickCount();if(now<global.AB.at)return;
 if(global.AB.stage==0){
  global.Math.random=function(){global.AB.mathRand++;return 0.25;};
  for(var ri=0;ri<global.QABMP.random.count;ri++)global.QABMP.random[ri]=(ri*7919+12345)%16777216;
  global.AB.install();
  q.open(false);q.timer.enabled=false;
  try{global.QTransitions.stop(false);}catch(e){}
  global.AB.note("OPENED","sakura="+q.sakuraKey+"|back="+q.backCompKey+"|tg="+int(q.owner.titleGpu===true));
  try{
   var sm=global.Layer.qlieTitleGpuPetal;
   global.Layer.qlieTitleGpuPetal=function(){return 1;};
   global.AB.note("CONTRACT1",global.QABMP.titlePetalEntry(q.owner.root,q.surface,[0,0,79,66],[1,0,0,0,1,0,0,0,1,0,0,0],255,0,0,0,79,66));
   global.Layer.qlieTitleGpuPetal=function(){return 2;};
   global.AB.note("CONTRACT2",global.QABMP.titlePetalEntry(q.owner.root,q.surface,[0,0,79,66],[1,0,0,0,1,0,0,0,1,0,0,0],255,0,0,0,79,66));
   global.Layer.qlieTitleGpuPetal=function(){return 0;};
   global.AB.note("CONTRACT0",global.QABMP.titlePetalEntry(q.owner.root,q.surface,[0,0,79,66],[1,0,0,0,1,0,0,0,1,0,0,0],255,0,0,0,79,66));
   global.Layer.qlieTitleGpuPetal=sm;
  }catch(e){global.AB.note("CONTRACTERR",e);}
  global.AB.stage=1;global.AB.at=now+100;return;
 }
 if(global.AB.stage==1){
  var alias=global.QABMPData.aliases['script/title/back.b'];
  var t;
  for(t=0;t<global.AB.pose;t+=500){
   global.AB.freeze(t);global.QABMP.titleGpuArmed=0;global.QABMP.titleGpuFailed=false;
   global.QABMP.render(q.owner,alias,t,q.surface,[0,0,0]);
  }
  global.AB.freeze(global.AB.pose);
  global.QABMP.titleGpuArmed=__ARM__;global.QABMP.titleGpuFailed=false;
  global.AB.planLogged=false;global.AB.quadLogged=false;global.AB.affineLogged=false;
  global.AB.phase=1;
  global.QABMP.render(q.owner,alias,global.AB.pose,q.surface,[0,0,0]);
  global.AB.phase=0;global.QABMP.titleGpuArmed=0;
  global.AB.note("STATE","nodeIndex="+q.owner.nodeIndex+"|nodes="+q.owner.nodes.count+"|clocks="+global.AB.clockString(q.owner)+"|sounds="+(q.owner.sounds===void?0:q.owner.sounds.count)+"|mathRand="+global.AB.mathRand+"|raster="+global.QABMP.stats.raster+"|pixels="+global.QABMP.stats.pixels+"|paint="+global.QABMP.stats.paint+"|resize="+global.QABMP.stats.resize+"|loads="+global.QABMP.stats.loads+"|shared="+global.QABMP.stats.shared+"|active="+int(q.owner.titleGpuActive===true)+"|failed="+int(global.QABMP.titleGpuFailed===true)+"|recorded="+int(q.owner.gpuPetalRecorded>0)+"|regN="+global.AB.regN+"|ctx="+int(q.owner.titleGpuContext===true));
  var sz=[];for(var si=0;si<q.owner.nodes.count;si++){var snode=q.owner.nodes[si];if(snode!==void)sz.push(si+":"+snode.imageWidth+"x"+snode.imageHeight+"@"+snode.left+","+snode.top);}
  global.AB.note("SIZES",sz.join(";"));
  try{global.AB.capFrame("frame",global.kag.fore.base);}catch(e){global.AB.note("CAPFAIL","frame:"+e);}
  
  var p=global.QABMP.layer(4,4);p.face=global.dfAlpha;p.fillRect(0,0,4,4,0);p.fillRect(0,0,1,1,0x80ffffff);p.saveLayerImage(global.AB.dir+"probe.bmp","bmp32");invalidate p;
  if(global.AB.mode=="neg"){
   var before=global.AB.regN;
   var o2=%[live:true,project:true,titleGpu:true,priority:1890000];
   global.QABMP.titleGpuArmed=1;global.QABMP.titleGpuFailed=false;
   global.QABMP.render(o2,alias,global.AB.pose,q.surface,[0,0,0]);
   global.QABMP.titleGpuArmed=0;
   var nontitle=global.AB.regN-before;
   before=global.AB.regN;
   var ba=global.QABMPData.aliases['script/title/button.b'];
   global.QABMP.titleGpuArmed=1;global.QABMP.titleGpuFailed=false;
   global.QABMP.render(q.owner,ba,global.AB.pose,q.surface,[0,0,0]);
   global.QABMP.titleGpuArmed=0;
   var nontarget=global.AB.regN-before;
   global.AB.note("NEG","nontitle="+nontitle+"|nontarget="+nontarget+"|ctxAfter="+int(q.owner.titleGpuContext===true));
  }
  global.AB.note("DONE",1);global.System.exit();return;
 }
};
global.AB.timer=new global.Timer(global.AB.tick,"");global.AB.timer.interval=20;global.AB.timer.enabled=true;
'''


def run_case(source: Path, tag: str, mode: str, pose: int, timeout=120, debug=False):
    patch = patch_for(source, tag)
    H19.PATCH = patch
    fixture = (FIXTURE.replace('__MODE__', mode).replace('__POSE__', str(pose))
               .replace('__ARM__', '0' if tag == 'before' else '1'))
    case = f'r022s05-{tag}-{mode}-{pose}'
    meta = H19.prepare(case, fixture)
    case_dir = CASE_ROOT / case
    cap = case_dir / 's05cap'
    if cap.exists():
        shutil.rmtree(cap)
    cap.mkdir(parents=True)
    code, log, result = H19.run(case, timeout=timeout)
    (OUT / f'{case}.log').write_text(log, encoding='utf-8')
    trace, reg, qreg, state, sizes, neg, opened, failures = [], [], [], None, None, None, None, []
    for line in log.splitlines():
        if 'S05_TRACE=' in line:
            parts = line.split('S05_TRACE=', 1)[1].split('|')
            rec = dict(x.split('=', 1) for x in parts[1:])
            rec['type'] = parts[0]
            trace.append(rec)
        elif 'S05_REG=' in line:
            reg.append(dict(x.split('=', 1) for x in line.split('S05_REG=', 1)[1].split('|') if '=' in x))
        elif 'S05_QREG=' in line:
            qreg.append(dict(x.split('=', 1) for x in line.split('S05_QREG=', 1)[1].split('|') if '=' in x))
        elif 'S05_STATE=' in line:
            state = dict(x.split('=', 1) for x in line.split('S05_STATE=', 1)[1].split('|'))
        elif 'S05_SIZES=' in line:
            sizes = line.split('S05_SIZES=', 1)[1]
        elif 'S05_NEG=' in line:
            neg = dict(x.split('=', 1) for x in line.split('S05_NEG=', 1)[1].split('|'))
        elif 'S05_OPENED=' in line:
            opened = line.split('S05_OPENED=', 1)[1]
        elif 'S05_FAIL' in line:
            failures.append(line)
    hashes = {}
    for path in cap.glob('*.bmp'):
        hashes[path.name] = sha(path.read_bytes())
    for rec in trace + reg + qreg:
        rec['srchash'] = hashes.get(rec.get('src', ''), '')
    return dict(tag=tag, mode=mode, pose=pose, exit=code, case=str(case_dir),
                cap=str(cap), meta=meta, trace=trace, reg=reg, qreg=qreg, state=state, sizes=sizes,
                neg=neg, opened=opened, failures=failures, hashes=hashes,
                log=str(OUT / f'{case}.log'))


def bmp(path: Path):
    data = path.read_bytes()
    off = struct.unpack_from('<I', data, 10)[0]
    w, h = struct.unpack_from('<ii', data, 18)
    bpp = struct.unpack_from('<H', data, 28)[0]
    return w, abs(h), bpp, data[off:]


def compare_frames(a: Path, b: Path):
    wa, ha, ba, pa = bmp(a)
    wb, hb, bb, pb = bmp(b)
    out = dict(a=str(a), b=str(b), wa=wa, ha=ha, bpp_a=ba, wb=wb, hb=hb, bpp_b=bb,
               bytes_a=len(pa), bytes_b=len(pb))
    if (wa, ha, ba, len(pa)) != (wb, hb, bb, len(pb)):
        out.update(equal=False, reason='shape')
        return out
    diff = [i for i in range(len(pa)) if pa[i] != pb[i]]
    out['diff_bytes'] = len(diff)
    out['equal'] = not diff
    if diff:
        out['first'] = diff[0]
        # BGRA pixel index
        px = diff[0] // 4
        out['first_pixel'] = [px % wa, px // wa]
        out['first_values'] = [pa[diff[0] // 4 * 4:diff[0] // 4 * 4 + 4],
                               pb[diff[0] // 4 * 4:diff[0] // 4 * 4 + 4]]
    alpha_a = pa[3::4]
    out['alpha'] = dict(min=min(alpha_a), max=max(alpha_a),
                        non255=sum(1 for x in alpha_a if x != 255),
                        zero=sum(1 for x in alpha_a if x == 0))
    return out


def main():
    OUT.mkdir(exist_ok=True)
    CAP.mkdir(exist_ok=True)
    before_hash = sha(BEFORE.read_bytes())
    new_hash = sha(NEW_SRC.read_bytes())
    assert before_hash.lower().startswith('0286a14b'), before_hash
    new_patch = patch_for(NEW_SRC, 'new')
    before_patch = patch_for(BEFORE, 'before')
    results = {}
    runs = []
    runs.append((NEW_SRC, 'new', 'quadstub', 9000))
    runs.append((NEW_SRC, 'new', 'petal1', 9000))
    for source, tag, mode, pose in runs:
        key = f'{tag}-{mode}-{pose}'
        print('RUN', key, flush=True)
        results[key] = run_case(source, tag, mode, pose)
        r = results[key]
        print('  exit', r['exit'], 'trace', len(r['trace']), 'reg', len(r['reg']),
              'state', r['state'], 'qreg', len(r['qreg']), 'fail', r['failures'][:2], flush=True)
    (OUT / 'contract-results.json').write_text(json.dumps(results, ensure_ascii=False, indent=1), encoding='utf-8')
    print('written', OUT / 'contract-results.json')


if __name__ == '__main__':
    main()