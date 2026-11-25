"""Use a production OGG, actual KAG click waits and both source wait settings."""
from host_process import wait_engine
import json
from pathlib import Path
import shutil
import subprocess

from host_process import write_test_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'
WORK=Path(r'D:/Dev/TsukiAndroid/original-voice-contract')

def main():
    WORK.mkdir(parents=True,exist_ok=True)
    engine=WORK/'voice-test.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    files={}
    for folder in ('system','image','rule','others','sound'):
        for p in (DATA/folder).rglob('*'):
            if p.is_file() and not p.name.startswith('cfg_'):files[p.relative_to(DATA).as_posix()]=p.read_bytes()
    for n in ('scenario/first.ks','scenario/ui_init.ks','startup.tjs'):files[n]=(DATA/n).read_bytes()
    records=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf-8'))
    entry=next(e for e in records['本編/c00_01a'] if e['voice'].endswith('.ogg'))
    voice=entry['voice'];files[voice]=(DATA/voice).read_bytes()
    files['AfterInit.tjs']=b'kag.visible=false;System.exceptionHandler=function(e){Debug.message("VOICE_WAIT_FAIL "+e);System.exit();return true;};'
    files['scenario/first.ks']=files['scenario/first.ks'].decode('utf-8').replace(
        '[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/voice-contract.ks"]').encode('utf-8')
    script=r'''
[iscript]
(global.Dictionary.assign incontextof global.CFG.vals)(global.SourceConfig.defaults);
global.CFG.vals.AutoTextWait=0;global.CFG.vals.AutoClickWait=25;global.CFG.vals.AutoPlayVoiceWait=1;
global.QReaderUnits.voiceContract=[%[name:"",text:"甲",mode:"full",voice:__VOICE_STORAGE__]];
global.QReader.playVoice(__VOICE_STORAGE__);global.VoiceDuration=global.kag.se[0].totalTime;global.VoiceStart=System.getTickCount();
if(global.VoiceDuration<300)throw "original OGG failed to open with a valid duration";
global.QReader.unit("voiceContract",0);global.QReader.auto=true;global.QReader.arm();
[endscript]
[l]
[iscript]
global.VoiceOnElapsed=System.getTickCount()-global.VoiceStart;
Debug.message("VOICE_WAIT_ON elapsed="+global.VoiceOnElapsed+" duration="+global.VoiceDuration+" status="+global.kag.se[0].status+" position="+global.kag.se[0].position);
if(global.VoiceOnElapsed+60<global.VoiceDuration)throw "Auto advanced before original voice duration";
global.QReader.after();global.CFG.vals.AutoPlayVoiceWait=0;
global.QReader.playVoice(__VOICE_STORAGE__);global.VoiceStart=System.getTickCount();global.QReader.unit("voiceContract",0);global.QReader.arm();
[endscript]
[l]
[iscript]
global.VoiceOffElapsed=System.getTickCount()-global.VoiceStart;
Debug.message("VOICE_WAIT_OFF elapsed="+global.VoiceOffElapsed+" duration="+global.VoiceDuration+" status="+global.kag.se[0].status);
if(global.VoiceOffElapsed>=global.VoiceDuration-60)throw "OFF setting still waited for voice";
global.QReader.after();global.QReader.auto=false;
Debug.message("ORIGINAL_VOICE_WAIT_PASS");System.exit();
[endscript]
[s]
'''.replace('__VOICE_STORAGE__',json.dumps(voice,ensure_ascii=False))
    # Keep the portable fixture for a future Android diagnostic entry.
    (WORK/'original-voice-contract.ks').write_text(script,encoding='utf-8')
    files['scenario/voice-contract.ks']=script.encode('utf-8');write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,45)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    ok='ORIGINAL_VOICE_WAIT_PASS' in log
    report=dict(ok=ok,original_voice=voice,observations=[x for x in log.splitlines() if 'VOICE_WAIT_ON ' in x or 'VOICE_WAIT_OFF ' in x],host_engine='PC KAG',android_verified=False)
    (WORK/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(report,ensure_ascii=False,indent=2))
    if not ok:print(log[-3000:]);raise SystemExit(1)

if __name__=='__main__':main()
