"""Integration check against real KAG, not stubbed Window/audio objects."""
from host_process import wait_engine
from pathlib import Path
import shutil
import subprocess
from PIL import Image
from convert_s3 import Converter,decode_script,scenario_lines
from host_process import write_test_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'
WORK=Path(r'D:\Dev\TsukiAndroid\full-kag-contract')

def main():
    WORK.mkdir(exist_ok=True)
    engine=WORK/'kag-test.exe'
    shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    files={}
    for folder in ('system','image','rule','others','sound'):
        for p in (DATA/folder).rglob('*'):
            if p.is_file():files[p.relative_to(DATA).as_posix()]=p.read_bytes()
    startup=(DATA/'startup.tjs').read_text(encoding='utf-8')
    files['startup.tjs']=('Debug.logLocation=System.exePath;Debug.startLogToFile();\n'+startup).encode('utf-8')
    files['AfterInit.tjs']=b'System.exceptionHandler=function(e){Debug.message("FULL_KAG_FAIL: "+e);System.exit();return true;};kag.visible=false;'
    first=(DATA/'scenario/first.ks').read_text(encoding='utf-8')
    first=first.replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/contract.ks"]')
    files['scenario/first.ks']=first.encode('utf-8')
    files['scenario/ui_init.ks']=(DATA/'scenario/ui_init.ks').read_bytes()
    source=scenario_lines(decode_script((ROOT/'scenario_cn/本編/c00_01a.s').read_bytes()))
    begin=next(i for i,l in enumerate(source) if '长期与病魔斗争' in l)
    end=next(i for i,l in enumerate(source) if '所以不要等到' in l)+2
    lines=[];Converter({},{}).convert_lines('^message,$full01\n\n'+'\n'.join(source[begin:end])+'\n\n',lines,'layout_contract')
    layout='\n'.join(lines).replace('[cm]','[eval exp="global.LayoutClears++"][cm]').replace('[l]','[eval exp="global.LayoutUnits++"][wait time=1 canskip=false]')
    prefix='[iscript]\nglobal.LayoutClears=0;global.LayoutUnits=0;\n[endscript]\n[nowait]\n'+layout+'\n'
    files['scenario/contract.ks']=(prefix+'''
[iscript]
if(global.LayoutUnits!=5 || global.LayoutClears!=2)throw "original five-paragraph page was split";
Debug.message("LAYOUT_PASS: five units on the same page, bottom cursor="+global.kag.current.y);
var shot=new Layer(global.kag,global.kag.fore.base);shot.visible=false;shot.setImageSize(1280,720);shot.face=dfAlpha;
shot.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);shot.saveLayerImage(System.exePath+"opening-five-paragraphs.bmp","bmp24");invalidate shot;
if(global.kag.userChSpeed!=+global.CFG.vals.TextSpeed)throw "restored text speed not applied";
global.CFG.vals.SysEffectSpeed=0;
global.CFG.open();
if(!global.kag.fore.base.visible || !global.CFG.isOpen)throw "config opening failed";
global.CFG.page="text";global.CFG.refresh();
for(var i=0;i<global.CFG.sliders.count;i++) {
 var a=global.CFG.sliders[i];
 if(a.source.action=="TextSpeed")a.hit.setValue(150);
}
if(global.kag.userChSpeed!=25 || global.kag.actualChSpeed!=25)throw "KAG text speed not applied";
global.CFG.vals.MasterVolume=70;global.CFG.vals.BGMVolume=50;
global.CFG.apply("MasterVolume");
global.CFG.vals.MasterVolumeMute=1;global.CFG.apply("MasterVolumeMute");
global.CFG.close();
global.QActors.update(1,%[base:"motion/motion01",storage:"image/msgfull.png",x:640,y:740,scalex:93,scaley:93,mulcolor:"$444444",time:0],"avg");
var actorFlags=%[];global.kag.internalStoreFlags(actorFlags);
if(actorFlags.qlieActors.count!=1 || actorFlags.qlieActors[0].props.mulcolor!="$444444")throw "KAG did not call actor store hook";
global.QActors.update(1,%[show:"false"],"avg");
global.kag.forEachEventHook('onRestore',function(handler,flags){handler(flags,true,void);},actorFlags);
if(global.QActors.records[1].loaded!="image/msgfull.png" || !global.kag.fore.layers[1].visible)throw "KAG actor restore hook failed";
global.QFx.beginScene();global.QFx.clearBase();
if(!global.kag.fore.base.visible)throw "background clear hid its children";
global.QFx.finishScene("universal",300,"rule/qlie_wipe_02.png",4);
global.ContractTimer=new Timer(function(){
 global.ContractTimer.enabled=false;global.QFx.tick();
 if(global.QFx.ruleTime!=0)throw "transition did not finish";
 Debug.message("FULL_KAG_PASS");System.exit();
},'');
global.ContractTimer.interval=450;global.ContractTimer.enabled=true;
[endscript]
[s]
''').encode('utf-8')
    speaker=Converter({},{});speaker.msg_mode='full'
    name_script='[endscript]\n[cm]\n'+speaker.format_speaker('史丹利')+'「你好。」\n[wait time=1 canskip=false]\n[iscript]\n'
    name_script+='var nameShot=new Layer(global.kag,global.kag.fore.base);nameShot.visible=false;nameShot.setImageSize(1280,720);nameShot.face=dfAlpha;\n'
    name_script+='nameShot.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);nameShot.saveLayerImage(System.exePath+"name-style.bmp","bmp24");invalidate nameShot;\n'
    name_script+='[endscript]\n[cm]\n'+speaker.format_speaker('史丹利').replace('　','')+'「你好。」\n[wait time=1 canskip=false]\n[iscript]\n'
    name_script+='var refShot=new Layer(global.kag,global.kag.fore.base);refShot.visible=false;refShot.setImageSize(1280,720);refShot.face=dfAlpha;\n'
    name_script+='refShot.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);refShot.saveLayerImage(System.exePath+"name-reference.bmp","bmp24");invalidate refShot;\n'
    contract=files['scenario/contract.ks'].decode('utf-8').replace('global.QFx.beginScene();',name_script+'global.QFx.beginScene();',1)
    files['scenario/contract.ks']=contract.encode('utf-8')
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,20)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'FULL_KAG_PASS' not in log or 'FULL_KAG_FAIL' in log:
        print(log[-4500:]);raise SystemExit(1)
    with Image.open(WORK/'name-style.bmp') as im:
        yellow=[(x,y) for y in range(48,80) for x in range(180,650) if (lambda c:c[0]>240 and 170<c[1]<225 and 85<c[2]<150)(im.getpixel((x,y)))]
        assert len(yellow)>20,'source name yellow not rendered'
    with Image.open(WORK/'name-reference.bmp') as im:
        reference=[(x,y) for y in range(48,80) for x in range(180,650) if (lambda c:c[0]>240 and 170<c[1]<225 and 85<c[2]<150)(im.getpixel((x,y)))]
        assert min(p[0] for p in yellow)-min(p[0] for p in reference)==24,'name does not advance one original 24px character'
    print('Full KAG integration PASS: yellow indented name pixels, five-paragraph page, settings and transition lifecycle')

if __name__=='__main__':main()
