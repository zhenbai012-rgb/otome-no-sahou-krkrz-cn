"""Real KAG interaction tests: Log text/scroll/voice, Auto and source settings."""
from host_process import wait_engine
from pathlib import Path
import io
import json
import shutil
import subprocess
import wave
from host_process import write_test_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'
WORK=Path(r'D:\Dev\TsukiAndroid\reader-settings-contract')

def main():
    WORK.mkdir(exist_ok=True);engine=WORK/'reader-test.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    files={}
    for folder in ('system','image','rule','others','sound'):
        for p in (DATA/folder).rglob('*'):
            if p.is_file() and not p.name.startswith('cfg_'):files[p.relative_to(DATA).as_posix()]=p.read_bytes()
    for name in ['scenario/first.ks','scenario/ui_init.ks','startup.tjs']:files[name]=(DATA/name).read_bytes()
    files['startup.tjs']=b'Debug.logLocation=System.exePath;Debug.startLogToFile();\n'+files['startup.tjs']
    files['AfterInit.tjs']=b'System.exceptionHandler=function(e){Debug.message("READER_FAIL: "+(typeof e=="String"?e:e.message));System.exit();return true;};kag.visible=false;'
    first=files['scenario/first.ks'].decode('utf-8').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/contract.ks"]')
    files['scenario/first.ks']=first.encode('utf-8')
    audio=io.BytesIO()
    with wave.open(audio,'wb') as w:w.setnchannels(1);w.setsampwidth(2);w.setframerate(22050);w.writeframes(b'\0\0'*8820)
    files['sound/v_sta_test.wav']=audio.getvalue()
    test=r'''
[iscript]
(global.Dictionary.assign incontextof global.CFG.vals)(global.SourceConfig.defaults);global.CFG.voiceScroll=0;global.CFG.scrollFrom=0;global.CFG.scrollTime=0;
global.CFG.vals.SysEffectSpeed=0;
global.ReaderCapture=function(name){var l=new Layer(global.kag,global.kag.fore.base);l.visible=false;l.setImageSize(1280,720);l.face=dfAlpha;l.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);l.saveLayerImage(System.exePath+name+".bmp","bmp24");invalidate l;};
global.QReaderUnits.contract=[];
for(var i=0;i<8;i++)global.QReaderUnits.contract.push(%[name:"史丹利",text:"「这是一句原样记录的测试台词"+i+"。」[r]",voice:i==7?"sound/v_sta_test.wav":"",mode:"full"]);
for(var i=0;i<8;i++)global.QReader.unit("contract",i);
global.QReader.setFrame("full");global.QReader.logOpen();
if(global.QReader.history.count!=8 || global.QReader.logRows.count!=4 || !global.QReader.logRows[0].visible)throw "source Log did not render four entries";
if(global.QReader.frame.visible)throw "message frame leaked into Log";
global.QReader.logMove(-4);if(global.QReader.logPos!=4)throw "Log older-page control failed";
global.QReader.logMove(500);if(global.QReader.logPos!=0)throw "Log newest-page control failed";
global.QReader.logVoices[0].callback(global.QReader.logVoices[0].spec);
if(global.QReader.voiceStorage!="sound/v_sta_test.wav")throw "Log did not route original voice";
var snap=new Layer(global.kag,global.kag.fore.base);snap.visible=false;snap.setImageSize(1280,720);snap.face=dfAlpha;snap.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);snap.saveLayerImage(System.exePath+"source-log.bmp","bmp24");invalidate snap;
global.QReader.logClose();if(global.QReader.modal!="" || global.QReader.logRows[0].visible)throw "Log close failed";
global.CFG.vals.InterfaceHide=1;global.CFG.vals.SysEffectSpeed=100;
var barTick=System.getTickCount();global.QReader.setToolbar(true,barTick);global.QReader.tickToolbar(barTick+250,100);
if(global.SysButtons.layers[0].top!=global.SysButtons.TOP+50)throw "InterfaceHide did not use native +50 offset";
global.CFG.vals.InterfaceHide=0;global.QReader.tickToolbar(barTick+500,100);global.QReader.tickToolbar(barTick+750,100);
if(global.SysButtons.layers[0].top!=global.SysButtons.TOP)throw "InterfaceHide=0 did not restore native toolbar";
global.QReader.toolbar.from=0;global.QReader.toolbar.to=0;global.QReader.toolbar.time=0;
global.CFG.vals.SysEffectSpeed=0;
global.QReader.current=%[name:"史丹利",text:"甲[r]",mode:"full"];global.CFG.vals.AutoTextWait=40;global.CFG.vals.AutoClickWait=1200;global.QReader.start=barTick;global.QReader.arm();
if(global.QReader.due-barTick!=1440)throw "Auto budget did not count visible name/body glyphs";
global.CFG.open();
var screen=void;for(var i=0;i<global.CFG.buttons.count;i++){var b=global.CFG.buttons[i];if(b.source.action=="Screen" && b.source.argument=="1")screen=b.layer;}
if(screen===void || screen.left!=292 || screen.top!=141)throw "original config center anchor lost";
global.CFG.page="text";global.CFG.refresh();
global.ReaderCapture("source-config-text");
for(var i=0;i<global.CFG.sliders.count;i++){var s=global.CFG.sliders[i];if(s.source.action=="AutoSpeed")s.hit.setValue(s.hit.width/2);}
if(+global.CFG.vals.AutoTextWait!=50 || +global.CFG.vals.AutoClickWait!=1500)throw "source AutoSpeed 100/3000 mapping failed";
global.CFG.vals.WindowAlpha=0;global.CFG.apply("WindowAlpha");global.CFG.close();
if(global.QReader.frame.opacity!=0)throw "WindowAlpha changed text instead of frame";
global.CFG.vals.WindowAlpha=178;global.CFG.apply("WindowAlpha");
if(global.QReader.frame.opacity!=155)throw "source track alpha lost";
global.CFG.vals.FontName="宋体";global.CFG.apply("FontName");
if(["SimSun","宋体"].find(global.kag.chDefaultFace)<0 || global.kag.fore.messages[0].fontFace!=global.CFG.fontFace())throw "font choice did not reach message glyph renderer";
global.CFG.vals.FontName="黑体";global.CFG.apply("FontName");
global.CFG.open();global.CFG.page="voice";global.CFG.refresh();
global.ReaderCapture("source-config-voice");
var sta=void,other=void;
for(var i=0;i<global.CFG.sliders.count;i++) {var s=global.CFG.sliders[i];if(s.source.action=="VoiceCharaVolume" && s.source.argument=="スタンレー")sta=s;}
if(sta===void)throw "Stanley voice slider missing";
sta.hit.setValue(sta.hit.width/2);
if(+global.CFG.vals["Voice_スタンレー"]!=50 || +global.CFG.vals["Voice_遊星"]!=100)throw "per-character sliders share placeholder binding";
global.CFG.action(%[action:"VoiceCharaMute",argument:"スタンレー"]);
global.QReader.playVoice("sound/v_sta_test.wav");
if(global.kag.se[0].volume!=0)throw "character mute did not reach sound buffer";
global.QReader.playTestVoice("sound/v_sta_test.wav");
if(global.kag.se[15].volume!=50 || global.kag.se[0].volume!=0)throw "source preview channel or cvv-only volume semantics lost";
global.CFG.action(%[action:"VoiceCharaMute",argument:"スタンレー"]);
Debug.message("VOICE_VOLUME raw="+global.kag.se[0].volume+" current="+global.kag.se[0].currentVolume+" cfg="+global.CFG.vals["Voice_スタンレー"]);
if(global.kag.se[0].volume!=50)throw "character volume did not restore after mute";
global.CFG.action(%[action:"VoiceScrollInc",argument:1]);
if(global.CFG.voiceScroll!=110)throw "native voice scroll range lost";
global.CFG.action(%[action:"VoiceAllMute",argument:1]);
if(global.QReader.characterVolume("スタンレー")!=0 || global.QReader.characterVolume("ルナ")!=0)throw "all-voice mute failed";
global.CFG.action(%[action:"VoiceAllMute",argument:0]);
global.CFG.action(%[action:"PageInit",argument:0]);
if(global.QReader.modal!="dialog" || global.QReader.dialogLayers.count<4)throw "native reset confirmation missing";
global.QReader.tickUI(System.getTickCount()+250);
global.QReader.dialogCallback();global.QReader.closeDialog();
if(+global.CFG.vals["Voice_スタンレー"]!=100 || +global.CFG.vals["VoiceMute_スタンレー"]!=0)throw "page default restore failed";
global.CFG.page="basic";global.CFG.refresh();global.CFG.vals.EffectSpeed=0;
global.QFx.prepareUnit("avg",[%[kind:"actor",id:1,props:%[file5:"01"]]],[]);
if(global.QFx.unitFade.count)throw "EffectSpeed=0 ignored by native event hook";global.QFx.endUnit();global.CFG.vals.EffectSpeed=100;
global.CFG.close();
global.CFG.open();global.CFG.page="text";global.CFG.refresh();global.CFG.action(%[action:"SetFont",argument:0]);
var chosen=void;for(var i=0;i<global.QReader.dialogLayers.count;i++){var l=global.QReader.dialogLayers[i];if(l instanceof "QFontChoice")if(l.fontName=="宋体")chosen=l;}
if(chosen===void)throw "font picker did not expose registered fonts";
var px=chosen.left+chosen.width/2,py=chosen.top+chosen.height/2;
if(global.kag.primaryLayer.getLayerAt(px,py)!==chosen)throw "font picker native hit lost";
chosen.onMouseDown(chosen.width/2,chosen.height/2,mbLeft,0);chosen.onMouseUp(chosen.width/2,chosen.height/2,mbLeft,0);
if(global.QReader.modal=="dialog" || ["SimSun","宋体"].find(global.kag.chDefaultFace)<0)throw "font picker touch action failed";
global.CFG.vals.FontName="黑体";global.CFG.apply("FontName");global.CFG.close();
global.CFG.vals.AutoTextWait=0;global.CFG.vals.AutoClickWait=25;global.CFG.vals.AutoPlayVoiceWait=1;global.CFG.vals.ClickVoiceStop=1;
global.CFG.vals.AutoSaveScene=1;global.QReader.sceneStart("contract");
global.AutoStart=System.getTickCount();global.AutoCounter=0;
global.QReaderUnits.auto=[%[name:"史丹利",text:"「等待语音结束。」",voice:"sound/v_sta_test.wav",mode:"full"],%[name:"",text:"「自动推进第二句。」",voice:"",mode:"full"]];
global.kag.userChSpeed=0;global.kag.setUserSpeed();global.SysButtons.exec("auto");
if(!global.QReader.auto)throw "Auto button did not enable playback";
[endscript]
[nowait]
[eval exp='global.QReader.playVoice("sound/v_sta_test.wav")']
[eval exp='global.QReader.unit("auto",0)']
「等待语音结束。」
[eval exp="global.QReader.arm()"]
[l]
[eval exp="global.QReader.after();global.AutoCounter++"]
[eval exp='global.QReader.unit("auto",1)']
「自动推进第二句。」
[eval exp="global.QReader.arm()"]
[l]
[eval exp="global.QReader.after();global.AutoCounter++"]
[iscript]
if(global.AutoCounter!=2 || System.getTickCount()-global.AutoStart<350)throw "Auto skipped click waits or ignored voice completion";
global.SysButtons.exec("auto");if(global.QReader.auto)throw "Auto button did not disable playback";
if(!Storages.isExistentStorage(System.exePath+"savedata/data101.kdt"))throw "scene auto-save was not written";
var saved=%[];global.QReader.onStore(saved,void);var historyCount=saved.qlieReader.history.count;
for(var i=0;i<105;i++)global.QReader.unit("contract",i%8);if(global.QReader.history.count!=100)throw "source backlog cap lost";
if(saved.qlieReader.history.count!=historyCount)throw "later dialogue mutated an earlier stored history";
global.CFG.vals.TextSpeed=17;global.CFG.vals.WindowAlpha=87;global.CFG.vals["Voice_スタンレー"]=62;global.CFG.vals["VoiceMute_スタンレー"]=1;global.CFG.vals.FontName="宋体";global.CFG.persist();
Debug.message("READER_SETTINGS_PASS elapsed="+(System.getTickCount()-global.AutoStart));System.exit();
[endscript]
[s]
'''
    files['scenario/contract.ks']=test.encode('utf-8');write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,25)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'READER_SETTINGS_PASS' not in log:print(log[-5500:]);raise SystemExit(1)
    print(next(l for l in log.splitlines() if 'READER_SETTINGS_PASS' in l))
    files['scenario/contract.ks']='''[iscript]
if(+global.CFG.vals.TextSpeed!=17 || +global.CFG.vals.WindowAlpha!=87 || +global.CFG.vals["Voice_スタンレー"]!=62 || +global.CFG.vals["VoiceMute_スタンレー"]!=1 || global.CFG.vals.FontName!="宋体")throw "source settings did not survive process restart";
if(global.kag.userChSpeed!=17 || ["SimSun","宋体"].find(global.kag.chDefaultFace)<0)throw "restored settings not applied to actual engine";
global.QReader.setFrame("full");if(global.QReader.frame.opacity!=76)throw "restored WindowAlpha not applied";
Debug.message("READER_RESTART_PASS");System.exit();
[endscript]
[s]
'''.encode('utf-8')
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'restart.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,15)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    restart=(WORK/'restart.txt').read_bytes().decode('cp932',errors='replace')
    if 'READER_RESTART_PASS' not in restart:print(restart[-4500:]);raise SystemExit(1)
    report=dict(ok=True,actual_engine=True,log_limit=100,log_rows=4,auto_waits_and_voice=True,per_character_voice=True,preview_channel=15,persistent_restart=True,frame_alpha=True,font_renderer=True,source_toolbar_hide=True,scene_autosave_slot=101,android_verified=False)
    (WORK/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('READER_RESTART_PASS: persisted values applied to real message font, speed and frame')
    print('Real KAG PASS: Log four entries/page controls/voice, Auto actual click waits + voice completion, frame alpha, actual font, character mute/volume/scroll/default confirmation and scene auto-save')

if __name__=='__main__':main()
