"""Silent native KAG check of source audio envelopes, delays and loop policy."""
import argparse,hashlib,json,shutil,subprocess,uuid
from pathlib import Path
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3,wait_engine
from verify_packaged_host import desktop_payload
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/prologue-media-contract')

def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');a=p.parse_args()
    apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
    if not apk.is_file():apk=Path(json.loads((ROOT/'STATE.json').read_text(encoding='utf8'))['android_probe']['apk'])
    files,_=desktop_payload(apk)
    if a.staged:
        from staged_payload import overlay
        overlay(files)
    def decode(n):return files[n].decode('utf-16') if files[n].startswith(b'\xff\xfe') else files[n].decode('utf8')
    files['scenario/first.ks']=decode('scenario/first.ks').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/media-contract.ks"]').encode('utf8')
    files['AfterInit.tjs']=b'kag.visible=false;System.exceptionHandler=function(e){Debug.message("MEDIA_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};'
    script=r'''*MAIN
[iscript]
global.MC=%[stage:0,at:System.getTickCount()];
global.kag.bgm.stop();
global.QAudio.update("avg","music01",%[clear:"def",file:"BGM50",storage:global.QTitleData.music,vol:"60",loop:"true",time:"4000"]);
global.MC.at=System.getTickCount();
global.MC.check=function(ok,label){if(!ok)throw label;global.Debug.message("MEDIA_CHECK "+label);};
global.MC.tick=function(){var c=global.MC,age=global.System.getTickCount()-c.at,b=global.kag.bgm.currentBuffer;
 if(c.stage==0 && age>=600){c.check(b.status=="play" && b.volume>5000 && b.volume<55000,"original_bgm_mid_fade");c.stage=1;return;}
 if(c.stage==1 && age>=4500){c.check(b.volume==60000 && b.looping,"bgm_target_volume_and_loop");global.QAudio.update("avg","music01",%[file:"none",time:"400"]);c.at=global.System.getTickCount();c.stage=2;return;}
 if(c.stage==2 && age>=600){c.check(b.status!="play","music_none_fades_then_stops");global.QAudio.update("avg","se01",%[clear:"def",file:"logo",storage:global.QTitleData.logo_voices[0],vol:"70",loop:"false",delay:"250",time:"300"]);c.at=global.System.getTickCount();c.stage=3;return;}
 if(c.stage==3 && age>=80){c.check(global.kag.se[1].volume==0 && !global.kag.se[1].looping,"sound_delay_and_once_policy");c.stage=4;return;}
 if(c.stage==4 && age>=800){c.check(global.kag.se[1].volume==70 && global.QAudio.pending.count==0,"sound_delayed_volume_envelope");global.QAudio.update("avg","se01",%[file:"none",time:"0"]);c.check(global.kag.se[1].status!="play","sound_none_stops");c.check(global.WaveSoundBuffer.globalVolume==0,"host_audio_muted");global.Debug.message("MEDIA_PASS");global.System.exit();}
};
global.MC.timer=new Timer(global.MC.tick,"");global.MC.timer.interval=40;global.MC.timer.enabled=true;
[endscript]
[s]
'''
    files['scenario/media-contract.ks']=script.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'media.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS'],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,30)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    result=dict(ok='MEDIA_PASS' in log and 'MEDIA_FAIL' not in log,staged=a.staged,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run),checks=[l for l in log.splitlines() if 'MEDIA_CHECK' in l],android_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    if not result['ok']:print(log[-5000:]);raise SystemExit(1)

if __name__=='__main__':main()
