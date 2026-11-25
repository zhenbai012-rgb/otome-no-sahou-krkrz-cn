"""Exercise overrun and presentation cycles in a real, muted native engine."""
import argparse,hashlib,json,re,shutil,subprocess,uuid,zipfile
from pathlib import Path
from xp3_reader import XP3Reader
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3,wait_engine
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/animation-driver-contract')

def main():
    p=argparse.ArgumentParser();p.add_argument('--apk',action='store_true');a=p.parse_args();sha=None
    if a.apk:
        apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk']);sha=hashlib.sha256(apk.read_bytes()).hexdigest()
        with zipfile.ZipFile(apk) as z:reader=XP3Reader(z.read('assets/data.xp3'))
        module=reader.read('system/qlie_transitions.ks').decode('utf-16')
        assert 'new global.QFrameClock' in reader.read('system/qlie_title.ks').decode('utf-16')
        assert 'new global.QFrameClock' in module
    else:module=(ROOT/'krkr/system/qlie_transitions.ks').read_text(encoding='utf8')
    clock=re.search(r'(class QFrameClock \{.*?\n\})\s*global.QTransitions=',module,re.S)[1]
    startup=r'''
System.exceptionHandler=function(e){Debug.message("FRAME_DRIVER_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};
var win=new Window();win.visible=false;var base=new Layer(win,null);base.setImageSize(320,180);base.setSize(320,180);base.type=ltOpaque;base.visible=true;
__CLASS__
global.FD=%[phase:0,start:System.getTickCount(),frames:0,lastFrames:0,batches:0,maxBatch:0,clock:void,observer:void,base:base];
global.FD.draw=function(){var q=global.FD,t=global.System.getTickCount();while(global.System.getTickCount()-t<35){}q.frames++;q.base.fillRect(0,0,320,180,0xff000000|((q.frames*1000)&0xffffff));};
global.FD.observe=function(tick){var q=global.FD,n=q.frames-q.lastFrames;q.lastFrames=q.frames;if(n){q.batches++;q.maxBatch=global.Math.max(q.maxBatch,n);}if(global.System.getTickCount()-q.start<1500)return;
 q.clock.enabled=false;Debug.message("FRAME_DRIVER_METRIC "+q.phase+" "+q.frames+" "+q.batches+" "+q.maxBatch);
 if(q.phase==0){q.phase=1;q.frames=0;q.lastFrames=0;q.batches=0;q.maxBatch=0;q.start=global.System.getTickCount();q.clock=new global.QFrameClock(global.FD.draw);q.clock.interval=1000.0/60;q.clock.enabled=true;return;}
 if(q.maxBatch>1 || q.frames<10)throw "continuous driver did not present once per cycle";
 global.System.removeContinuousHandler(global.FD.observer);if(WaveSoundBuffer.globalVolume!=0)throw "not muted";Debug.message("FRAME_DRIVER_PASS");global.System.exit();
};
global.FD.observer=global.FD.observe;System.addContinuousHandler(global.FD.observer);
global.FD.clock=new Timer(global.FD.draw,"");global.FD.clock.interval=1000.0/60;global.FD.clock.enabled=true;
'''.replace('__CLASS__',clock)
    files={'startup.tjs':startup.encode('utf8')};encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'driver.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,15)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    values=[dict(driver='legacy_timer' if int(i)==0 else 'frame_clock',callbacks=int(f),present_cycles=int(b),max_callbacks_per_present=int(n)) for i,f,b,n in re.findall(r'FRAME_DRIVER_METRIC (\d+) (\d+) (\d+) (\d+)',log)]
    ok='FRAME_DRIVER_PASS' in log and 'FRAME_DRIVER_FAIL' not in log and len(values)==2 and values[0]['max_callbacks_per_present']>=2 and values[1]['max_callbacks_per_present']==1
    result=dict(ok=ok,metrics=values,run=str(run),staged=not a.apk,apk_sha256=sha,host_audio_muted=True,android_device_verified=False)
    (WORK/('result.json' if a.apk else 'staged-result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2));
    if not ok:print(log[-2500:])
    assert ok

if __name__=='__main__':main()
