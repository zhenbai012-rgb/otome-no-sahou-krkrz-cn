"""Compare optimized animation pixels/work against the shipped 0.1.20 player.

Original timelines and bitmaps stay identical. Work counters demonstrate removed
CPU raster passes; host timings are diagnostic, not an Android frame-rate claim.
"""
import argparse,hashlib,json,re,shutil,subprocess,uuid,zipfile
from pathlib import Path
from PIL import Image,ImageChops
from xp3_reader import XP3Reader
from portable_scripts import encode_unicode_scripts
from host_process import wait_engine,write_test_xp3
from build_qlie_effect_assets import tjs
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/animation-performance-contract')
BASE=Path('D:/Game/TsukiOtome_Android_Probe/0.1.20-probe/TsukiOtome-Android-Probe-0.1.20-probe-debug.apk')

def main():
    p=argparse.ArgumentParser();p.add_argument('--apk',action='store_true');args=p.parse_args()
    with zipfile.ZipFile(BASE) as z:old=XP3Reader(z.read('assets/data.xp3'))
    old_module=old.read('system/qlie_abmp.ks').decode('utf-16')
    files={n:old.read(n) for n in old.files if n.startswith(('image/qabmp/','sound/qabmp/')) or n=='system/qlie_abmp_data.tjs'}
    current=None;apk_sha=None
    if args.apk:
        apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
        apk_sha=hashlib.sha256(apk.read_bytes()).hexdigest()
        with zipfile.ZipFile(apk) as z:actual=XP3Reader(z.read('assets/data.xp3'))
        current=actual.read('system/qlie_abmp.ks').decode('utf-16')
        assert actual.read('system/qlie_abmp_data.tjs').decode('utf-16')==old.read('system/qlie_abmp_data.tjs').decode('utf-16')
    else:current=(ROOT/'krkr/system/qlie_abmp.ks').read_text(encoding='utf8')
    def script(module):return re.search(r'\[iscript\](.*?)\[endscript\]',module,re.S)[1]
    legacy=script(old_module)
    needle='l.affineCopy(src,rect[0],rect[1],w,h,'
    assert legacy.count(needle)==1
    legacy=legacy.replace(needle,'global.QABMP.stats.raster++;global.QABMP.stats.pixels+=l.imageWidth*l.imageHeight;'+needle)
    legacy+='\nglobal.QABMP.stats=%[raster:0,pixels:0,paint:0,resize:0,loads:0,shared:0];'
    files['reference.tjs']=legacy.encode('utf8');files['candidate.tjs']=script(current).encode('utf8')
    jobs=[]
    for alias,times in [('script/logo/logo.b',[0,800,1600,2400]),('script/title/back.b',[0,1500,3000,5000,5500,6000,7200]),('motion/シャッター縦',[0,150,500,1200,1800]),('effect/白加算',[0,120,260,500]),('script/title/button.b',[0,250,500])]:
        jobs.append(dict(alias=alias,times=times))
    start=r'''
System.exceptionHandler=function(e){Debug.message("ANIM_PERF_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};
Plugins.link("wuvorbis.dll");global.kag=new Window();global.kag.visible=false;
var base=new Layer(global.kag,null);base.setImageSize(1280,720);base.setSize(1280,720);base.visible=true;base.type=ltOpaque;base.face=dfAlpha;global.kag.fore=%[base:base];
Scripts.execStorage("reference.tjs");global.Ref=global.QABMP;Scripts.execStorage("candidate.tjs");global.Fast=global.QABMP;global.Ref.random=global.Fast.random;
// Compare rendering/cache paths under the same independently source-validated
// controller. The shipped 0.1.21 clock is separately required to fail its oracle.
global.Ref.clockStep=global.Fast.clockStep;global.Ref.tree=global.Fast.tree;global.Ref.combine=global.Fast.combine;global.Ref.normalizeTime=global.Fast.normalizeTime;global.Ref.particles=global.Fast.particles;global.Ref.particleLeaf=global.Fast.particleLeaf;global.Ref.simpleParticlePlan=global.Fast.simpleParticlePlan;global.Ref.layer=global.Fast.layer;
var jobs=__JOBS__;
for(var version=0;version<2;version++){
 global.QABMP=version?global.Fast:global.Ref;
 for(var family=0;family<jobs.count;family++){
  var owner=%[live:true],out=global.QABMP.layer(1280,720),j=jobs[family];
  for(var index=0;index<j.times.count;index++){
   base.fillRect(0,0,1280,720,0xff123456);global.QABMP.render(owner,global.QABMPData.aliases[j.alias],j.times[index],out,[0,0,0]);
   out.piledCopy(0,0,base,0,0,1280,720);out.saveLayerImage(System.exePath+version+"-"+family+"-"+index+".bmp","bmp32");
  }
  global.QABMP.release(owner);invalidate out;
 }
 for(var test=0;test<3;test++){
  var alias=test==0?"script/title/back.b":(test==1?"script/title/button.b":"script/logo/logo.b"),owner=%[live:true],out=global.QABMP.layer(1280,720);
  var before=System.getTickCount();global.QABMP.render(owner,global.QABMPData.aliases[alias],test==2?1000:(test==1?0:6000),out,[0,0,0],%[],test==1?1:0);
  Debug.message("ANIM_PERF_COLD "+version+" "+test+" "+(System.getTickCount()-before));
  global.QABMP.stats=%[raster:0,pixels:0,paint:0,resize:0,loads:0,shared:0];before=System.getTickCount();
  for(var frame=0;frame<60;frame++)global.QABMP.render(owner,global.QABMPData.aliases[alias],test==2?1000:(test==1?(frame+1)*16:6000+(frame+1)*16),out,[0,0,0],%[],test==1?1:0);
  Debug.message("ANIM_PERF_METRIC "+version+" "+test+" "+(System.getTickCount()-before)+" "+global.QABMP.stats.pixels+" "+global.QABMP.stats.raster);
  global.QABMP.release(owner);invalidate out;
 }
}
global.QABMP=global.Fast;
// Isolate original controls for temporal pixel assertions. These are test-only
// bundles: all images, keys, nested motions and original timings are retained.
var parts=[%[name:"main-logo",alias:"script/title/back.b",track:2,times:[8000,14200,24400]],%[name:"copyright",alias:"script/title/back.b",track:3,times:[8000,14200,24400]],%[name:"new-mark",alias:"script/title/new.b",track:0,times:[800,3000,6600]],%[name:"enable-button",alias:"script/title/button.b",track:0,times:[800,3000,6600]],%[name:"petals",alias:"script/title/back.b",track:1,times:[8000,8200,8400]]];
for(var part=0;part<parts.count;part++){
 var job=parts[part],original=global.QABMPData.bundles[global.QABMPData.aliases[job.alias]],isolate=%[];
 (global.Dictionary.assign incontextof isolate)(original);isolate.motions=[%[name:"source-control",layers:[original.motions[0].layers[job.track]]]];
 global.QABMPData.bundles["isolated-control"]=isolate;var owner=%[live:true],out=global.Fast.layer(1280,720);
 for(var sample=0;sample<job.times.count;sample++){
  base.fillRect(0,0,1280,720,0xff123456);global.Fast.render(owner,"isolated-control",job.times[sample],out,[0,0,0]);
  out.piledCopy(0,0,base,0,0,1280,720);out.saveLayerImage(System.exePath+job.name+"-"+sample+".bmp","bmp32");
 }
 global.Fast.release(owner);invalidate out;
}
// Identity sharing must preserve source RGBA exactly, including partial alpha.
var raw=global.Fast.layer(17,13);for(var y=0;y<13;y++)for(var x=0;x<17;x++)raw.fillRect(x,y,1,1,((x*15)<<24)|((x*13)<<16)|((y*19)<<8)|((x+y)*7));
var owner=%[live:true,paint:%[]],out=global.Fast.layer(1280,720);
var painted=global.Fast.paint(owner,raw,[255,255,255,255],[0,0,0],"identity");if(painted!==raw)throw "identity paint changed source";
global.Fast.render(owner,global.QABMPData.aliases["effect/白加算"],0,out);
owner.nodeIndex=0;global.Fast.emit(owner,raw,[0,0,17,13],global.Fast.pose(41,29,0,1,1,1,0,0,0),255,0,out);
for(var y=0;y<13;y++)for(var x=0;x<17;x++)if(owner.nodes[0].getMainPixel(x,y)!=raw.getMainPixel(x,y))throw "identity RGBA mismatch";
Debug.message("ANIM_PERF_IDENTITY_RGBA_PASS");global.Fast.release(owner);invalidate out;invalidate raw;
if(WaveSoundBuffer.globalVolume!=0)throw "test_not_muted";Debug.message("ANIM_PERF_PASS");System.exit();
'''.replace('__JOBS__',tjs(jobs))
    files['startup.tjs']=start.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'perf.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,55)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    assert 'ANIM_PERF_PASS' in log and 'ANIM_PERF_FAIL' not in log,log[-5500:]
    checks={};errors={}
    for family,j in enumerate(jobs):
        for index,t in enumerate(j['times']):
            before=Image.open(run/f'0-{family}-{index}.bmp').convert('RGBA');after=Image.open(run/f'1-{family}-{index}.bmp').convert('RGBA')
            diff=ImageChops.difference(before,after);extrema=diff.getextrema();maximum=max(v[1] for v in extrema)
            # The old identity gamma/affine passes rounded RGB by up to 2/255.
            # Direct sharing is separately required to preserve original RGBA.
            allowance=2 if family in (0,1,4) else 0
            checks[f'pixel_geometry_alpha_and_rgb_{family}_{t}']=extrema[3][1]==0 and maximum<=allowance
            if maximum:errors[f'{family}_{t}']={'max_rgb':maximum,'max_alpha':extrema[3][1]}
    checks['identity_preserves_original_rgba']='ANIM_PERF_IDENTITY_RGBA_PASS' in log
    for name in ['main-logo','copyright','new-mark','enable-button','petals']:
        samples=[Image.open(run/f'{name}-{i}.bmp').convert('RGBA') for i in range(3)]
        changes=[max(v[1] for v in ImageChops.difference(samples[0],im).getextrema()) for im in samples[1:]]
        checks['source_temporal_pixels_'+name]=all(v>0 for v in changes) if name=='petals' else all(v==0 for v in changes)
        checks['source_control_visible_'+name]=samples[0].convert('RGB').getextrema()!=((18,18),(52,52),(86,86))
    metrics=[dict(version=int(v),case=int(c),ms=int(ms),pixels=int(p),raster=int(r)) for v,c,ms,p,r in re.findall(r'ANIM_PERF_METRIC (\d+) (\d+) (\d+) (\d+) (\d+)',log)]
    for case in range(3):
        old_m=next(m for m in metrics if m['version']==0 and m['case']==case);new_m=next(m for m in metrics if m['version']==1 and m['case']==case)
        checks[f'large_raster_reduction_{case}']=new_m['pixels']<old_m['pixels']*0.3
    cold=[dict(version=int(v),case=int(c),ms=int(ms)) for v,c,ms in re.findall(r'ANIM_PERF_COLD (\d+) (\d+) (\d+)',log)]
    result=dict(ok=all(checks.values()),checks=checks,pixel_errors=errors,metrics=metrics,cold_metrics=cold,reference_control='current original-executable-validated controller; legacy uncached rendering',run=str(run),staged=not args.apk,apk_sha256=apk_sha,android_device_verified=False,host_audio_muted=True)
    (WORK/('result.json' if args.apk else 'staged-result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']

if __name__=='__main__':main()
