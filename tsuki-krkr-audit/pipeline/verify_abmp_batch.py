"""Batch native samples of source ABMP trees, not a manual story playthrough."""
import hashlib,json,re,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from build_qlie_effect_assets import tjs
from host_process import wait_engine,write_test_xp3
from portable_scripts import encode_unicode_scripts
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/abmp-batch-contract')

def main():
    data=json.loads((ROOT/'build/fidelity/abmp-source.json').read_text(encoding='utf-8'))
    jobs=[]
    for alias in ('script/logo/logo.b','script/title/back.b','motion/シャッター縦','effect/ホワイトアウト','effect/白加算'):
        key=data['aliases'][alias]
        for time in [0,150,500,1200,5000]:jobs.append(dict(key=key,time=time,name=str(len(jobs))))
    files={'system/qlie_abmp_data.tjs':(ROOT/'runtime/run/data/system/qlie_abmp_data.tjs').read_bytes()}
    module=(ROOT/'krkr/system/qlie_abmp.ks').read_text(encoding='utf-8')
    files['abmp.tjs']=re.search(r'\[iscript\](.*?)\[endscript\]',module,re.S)[1].encode('utf-8')
    files.update((n,(ROOT/'runtime/run/data'/n).read_bytes()) for n in data['assets'])
    startup=r'''
System.exceptionHandler=function(e){Debug.message("ABMP_BATCH_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};
Plugins.link("wuvorbis.dll");
global.kag=new Window();global.kag.visible=false;var base=new Layer(global.kag,null);base.setImageSize(1280,720);base.setSize(1280,720);base.visible=true;base.type=ltOpaque;base.face=dfAlpha;global.kag.fore=%[base:base];
Scripts.execStorage("abmp.tjs");var jobs=__JOBS__;
for(var i=0;i<jobs.count;i++){
 var j=jobs[i],owner=%[live:true],out=global.QABMP.layer(1280,720);base.fillRect(0,0,1280,720,0xff000000);
 global.QABMP.render(owner,j.key,j.time,out,[0,0,0]);out.piledCopy(0,0,base,0,0,1280,720);out.saveLayerImage(System.exePath+j.name+".bmp","bmp32");
 if(owner.sounds!==void)for(var z=0;z<owner.sounds.count;z++)owner.sounds[z].stop();
 Debug.message("ABMP_BATCH_CHECK "+j.name+" key="+j.key+" time="+j.time);global.QABMP.release(owner);invalidate out;
}
if(WaveSoundBuffer.globalVolume!=0)throw "test_not_muted";
Debug.message("ABMP_BATCH_PASS");System.exit();
'''.replace('__JOBS__',tjs(jobs))
    files['startup.tjs']=startup.encode('utf-8');encode_unicode_scripts(files)
    WORK.mkdir(parents=True,exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir()
    exe=run/'abmp.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,55)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    assert 'ABMP_BATCH_PASS' in log and 'ABMP_BATCH_FAIL' not in log,log[-5000:]
    checks={}
    for start in [0,5,10,15,20]:
        imgs=[Image.open(run/f'{i}.bmp').convert('RGB') for i in range(start,start+5)]
        checks[f'original_timeline_changes_{start}']=any(ImageChops.difference(imgs[0],im).getbbox() is not None for im in imgs[1:])
    result=dict(ok=all(checks.values()),checks=checks,samples=jobs,run=str(run),host_audio_muted=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']

if __name__=='__main__':main()
