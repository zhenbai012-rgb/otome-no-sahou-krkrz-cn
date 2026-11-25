"""Compare the optimized simple-particle path against the full source sampler."""
import argparse,hashlib,json,re,shutil,subprocess,uuid,zipfile
from pathlib import Path
from PIL import Image,ImageChops
from xp3_reader import XP3Reader
from portable_scripts import encode_unicode_scripts
from host_process import wait_engine,write_test_xp3
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/projected-particle-contract')
def main():
    p=argparse.ArgumentParser();p.add_argument('--apk',action='store_true');args=p.parse_args()
    apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk']);sha=None
    with zipfile.ZipFile(apk) as z:archive=XP3Reader(z.read('assets/data.xp3'))
    files={n:archive.read(n) for n in archive.files if n.startswith(('image/qabmp/','sound/qabmp/')) or n=='system/qlie_abmp_data.tjs'}
    module=archive.read('system/qlie_abmp.ks').decode('utf-16') if args.apk else (ROOT/'krkr/system/qlie_abmp.ks').read_text(encoding='utf8')
    if args.apk:sha=hashlib.sha256(apk.read_bytes()).hexdigest()
    files['candidate.tjs']=re.search(r'\[iscript\](.*?)\[endscript\]',module,re.S)[1].encode('utf8')
    start=r'''
System.exceptionHandler=function(e){Debug.message("PROJECTED_PARTICLE_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};
Plugins.link("wuvorbis.dll");global.kag=new Window();kag.visible=false;
var base=new Layer(kag,null);base.setImageSize(1280,720);base.setSize(1280,720);base.visible=true;base.type=ltOpaque;base.face=dfAlpha;kag.fore=%[base:base];
Scripts.execStorage("candidate.tjs");
var times=[0,500,1500,3500,5200,7200,8200,8400];
for(var version=0;version<2;version++){
 var owner=%[live:true,project:true,genericParticles:version==0],out=global.QABMP.layer(1280,720);
 for(var i=0;i<times.count;i++){
  base.fillRect(0,0,1280,720,0xff123456);global.QABMP.render(owner,global.QABMPData.aliases['script/title/back.b'],times[i],out,[0,0,0]);
  out.piledCopy(0,0,base,0,0,1280,720);out.saveLayerImage(System.exePath+version+"-"+i+".bmp","bmp32");
 }
 global.QABMP.release(owner);invalidate out;
}
var a=global.QABMPData.bundles['b0afdd05b53e09f19e9ece62'],p=global.QABMP.simpleParticlePlan(a);if(p===false || p.count!=4)throw "source leaf plans not active";
// Compare complete world poses at all 4000 native integer-millisecond samples.
for(var i=0;i<4;i++)for(var t=0;t<1000;t++){
 var q=p[i],s=global.QABMP.sample(q.track,t,[],a.size,[]);
 var want=global.QABMP.pose(s.x,s.y,s.z,s.sx/100,s.sy/100,s.sz/100,s.rx,s.ry,s.rz,q.w*s.v28/100,q.h*s.v29/100);
 var b=q.base,got=global.QABMP.pose(b.x,b.y,b.z,b.sx/100,b.sy/100,b.sz/100,global.QABMP.scalar(q.track,t,39,31,[],a.size),global.QABMP.scalar(q.track,t,40,31,[],a.size),global.QABMP.scalar(q.track,t,41,31,[],a.size),q.w*b.v28/100,q.h*b.v29/100);
 for(var j=0;j<12;j++)if(global.Math.abs(want[j]-got[j])>0.00000001)throw "particle pose mismatch";
}
var edge=%[live:true,project:true,matrix:global.QABMP.pose(250,350,0,1,1,1,0,0,0)],out=global.QABMP.layer(1280,720);
global.QABMP.render(edge,'b0afdd05b53e09f19e9ece62',250,out);if(edge.nodeIndex<1)throw "off_axis_projected_card_was_culled_by_xy_determinant";global.QABMP.release(edge);invalidate out;
if(WaveSoundBuffer.globalVolume!=0)throw "not muted";Debug.message("PROJECTED_PARTICLE_PASS poses=4000 edge_on=visible");System.exit();
'''
    files['startup.tjs']=start.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'particles.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,35)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');checks={}
    for i in range(8):
        before,after=run/f'0-{i}.bmp',run/f'1-{i}.bmp'
        checks['generic_vs_fast_rgba_'+str(i)]=before.exists() and after.exists() and max(e[1] for e in ImageChops.difference(Image.open(before).convert('RGBA'),Image.open(after).convert('RGBA')).getextrema())==0
    checks['all_4000_source_leaf_poses']='PROJECTED_PARTICLE_PASS poses=4000' in log
    if args.apk:
        inputs=json.loads(Path('D:/Dev/TsukiAndroid/probe/build-inputs.json').read_text(encoding='utf8'))['source_inputs']
        header=ROOT/'android/native/qlie_quad.h';checks['arm64_kernel_source_bound_to_apk_build']=inputs.get(str(header))==hashlib.sha256(header.read_bytes()).hexdigest()
        with zipfile.ZipFile(apk) as z:
            libraries=[z.read(n) for n in z.namelist() if n.startswith('lib/arm64-v8a/') and n.endswith('.so')]
        checks['arm64_registered_quad_entry_present']=any('qlieQuad'.encode('utf-32-le') in b or 'qlieQuad'.encode('utf-16-le') in b for b in libraries)
    result=dict(ok=all(checks.values()) and 'PROJECTED_PARTICLE_FAIL' not in log,checks=checks,run=str(run),staged=not args.apk,apk_sha256=sha,host_audio_muted=True,android_device_verified=False)
    (WORK/('result.json' if args.apk else 'staged-result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    if not result['ok']:print(log[-3500:]);raise SystemExit(1)
if __name__=='__main__':main()
