"""Real-engine pixels for native fade events, full-frame alpha and shared clocks."""
from host_process import wait_engine
from pathlib import Path
import io
import re
import shutil
import subprocess
from PIL import Image
from host_process import write_test_xp3 as write_xp3
from scene_contract import full_frame

ROOT=Path(__file__).resolve().parents[1]
WORK=Path(r'D:\Dev\TsukiAndroid\scene-contract')

def png(color,size=(1280,760)):
    out=io.BytesIO();Image.new('RGBA',size,color).save(out,format='PNG');return out.getvalue()

def main():
    WORK.mkdir(exist_ok=True);engine=WORK/'scene-test.exe'
    shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    files={}
    for name in ('images','actors','effects'):
        s=(ROOT/f'krkr/system/qlie_{name}.ks').read_text(encoding='utf-8')
        files[name+'.tjs']=re.search(r'\[iscript\](.*?)\[endscript\]',s,re.S)[1].encode('utf-8')
    for name in ('actor','scene','animation'):
        files[f'system/qlie_{name}_data.tjs']=(ROOT/f'runtime/run/data/system/qlie_{name}_data.tjs').read_bytes()
    files.update({'red.png':png((240,0,0,255)),'blue.png':png((0,0,240,255)),
                  'bg.png':png((30,60,90,255),(1280,1440)),
                  'frame.png':(ROOT/'runtime/run/data/image/msgfull.png').read_bytes()})
    startup=r'''
Debug.logLocation=System.exePath;Debug.startLogToFile();
System.exitOnNoWindowStartup=false;
System.exceptionHandler=function(e){Debug.message("SCENE_FAIL: "+(typeof e=="String"?e:e.message));System.exit();return true;};
class TestWindow extends Window {var fore,plugins=[];function addPlugin(p){plugins.push(p);}}
global.kag=new TestWindow();global.kag.visible=false;
var root=new Layer(global.kag,null);root.setImageSize(1280,720);root.setSize(1280,720);root.type=ltOpaque;root.visible=true;
root.face=dfOpaque;root.fillRect(0,0,1280,720,0xffffffff);
global.kag.fore=%[base:root,layers:[],messages:[]];global.SysButtons=%[layers:[]];
for(var i=0;i<16;i++){var l=new Layer(global.kag,root);l.visible=false;global.kag.fore.layers.push(l);}
Scripts.execStorage("images.tjs");Scripts.execStorage("actors.tjs");Scripts.execStorage("effects.tjs");
function capture(name){var l=global.QFx.snapshot();l.saveLayerImage(System.exePath+name,"bmp24");invalidate l;}
var frame=new Layer(global.kag,root);frame.loadImages("frame.png");frame.setSize(1280,720);frame.visible=true;frame.absolute=1100;
capture("frame-white.bmp");frame.visible=false;
global.QActors.update(1,%[base:"motion/motion01",storage:"red.png",x:640,y:740,show:"true"],"avg");
global.QFx.prepareUnit("avg",[],[%[autowait:"true"]]);global.QFx.endUnit();
// An incremental file field triggers the original 300 ms automatic fade.
global.QFx.prepareUnit("avg",[%[kind:"actor",id:1,props:%[file5:"08",storage:"blue.png"]]],[]);
if(global.QFx.unitFade[0]!="crossfade" || global.QFx.unitFade[1]!=300 || global.QFx.unitWait!=300)throw "native automatic actor fade missing";
global.QActors.update(1,%[storage:"blue.png"],"avg");global.QFx.endUnit();global.QFx.timer.enabled=false;
global.QFx.ruleStart=System.getTickCount();global.QFx.tick();capture("fade-start.bmp");
global.QFx.ruleStart=System.getTickCount()-150;global.QFx.tick();capture("fade-middle.bmp");
global.QFx.ruleStart=System.getTickCount()-300;global.QFx.tick();capture("fade-end.bmp");
// Explicit wait-only/cut suppress auto fade. Higher-priority motion cut wins.
global.QFx.prepareUnit("avg",[%[kind:"actor",id:1,props:%[file5:"01"]]],[%[wait:"click:17"]]);
if(global.QFx.unitFade.count || global.QFx.unitWait!=17)throw "wait-only failed to suppress automatic fade";global.QFx.endUnit();
global.QFx.prepareUnit("avg",[%[kind:"actor",id:1,props:%[file5:"01",motion:"def"]]],[]);
if(global.QFx.unitFade.count)throw "native motion event priority failed";global.QFx.endUnit();
// Background takes the higher-priority 500 ms fade when changed together.
global.QFx.prepareUnit("avg",[%[kind:"image",id:1,props:%[show:"true",file:"bg.png"]],%[kind:"actor",id:1,props:%[file5:"01"]]],[]);
if(global.QFx.unitFade[1]!=500)throw "native image/actor event priority failed";
global.QImages.update(1,%[file:"bg.png",show:"true",x:640,y:360,align:"center:center" ]);global.QFx.endUnit();
global.QFx.ruleStart=System.getTickCount()-500;global.QFx.tick();
// Same 300 ms as c00_01a:576/577. Audio preparation happens before this call.
global.QFx.prepareUnit("avg",[%[kind:"image",id:1,props:%[scalex:140,scaley:140,time:300]],%[kind:"actor",id:1,props:%[scalex:100,scaley:100,time:300]]],[]);
global.QImages.update(1,%[scalex:140,scaley:140,time:300]);
global.QActors.update(1,%[scalex:100,scaley:100,time:300],"avg");global.QFx.endUnit();
global.QImages.timer.enabled=false;global.QActors.timer.enabled=false;
if(global.QImages.records[1].start!=global.QActors.records[1].geoStart)throw "concurrent movement clocks differ";
if(global.QFx.unitFade.count)throw "position-only movement invented an automatic crossfade";
var r=global.QImages.records[1],v=global.QImages.sample(r,r.start+150);
if(v[2]!=120 || v[3]!=120)throw "original linear half movement lost";
var flags=%[];global.QFx.onStore(flags,void);global.QFx.sentenceAbs.autowait="false";global.QFx.onRestore(flags,true,void);
if(global.QFx.sentenceAbs.autowait!="true" || global.QFx.imageProps[1].file!="bg.png")throw "automatic event persistent state restore failed";
// Run the actual native timers as well as deterministic sampling above.
global.QImages.update(1,%[scalex:100,scaley:100,time:0]);
global.QActors.update(1,%[scalex:93,scaley:93,time:0],"avg");
global.QFx.prepareUnit("avg",[%[kind:"image",id:1,props:%[time:300]],%[kind:"actor",id:1,props:%[time:300]]],[]);
global.QImages.update(1,%[scalex:140,scaley:140,time:300]);
global.QActors.update(1,%[scalex:100,scaley:100,time:300],"avg");global.QFx.endUnit();
global.SceneDone=new Timer(function(){
 global.SceneDone.enabled=false;
 if(global.QImages.records[1].profile.frames<3 || global.QActors.records[1].profile.frames<3)throw "actual movement timers skipped intermediate frames";
 if(global.QImages.records[1].duration || global.QActors.records[1].geoTime)throw "native movement timers failed to finish";
 Debug.message("SCENE_PASS");System.exit();
},'');global.SceneDone.interval=450;global.SceneDone.enabled=true;
'''
    files['startup.tjs']=startup.encode('utf-8');write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,20)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'SCENE_PASS' not in log:print('Exit code:',proc.returncode);print(log[-2000:]);raise SystemExit(1)
    for line in log.splitlines():
        if 'QLIE_PERF' in line:print(line)
    colors=[]
    for name,expected in [('fade-start.bmp',(240,0,0)),('fade-middle.bmp',(120,0,120)),('fade-end.bmp',(0,0,240))]:
        with Image.open(WORK/name) as im:actual=im.getpixel((640,360))
        assert all(abs(a-b)<5 for a,b in zip(actual,expected)),(name,actual);colors.append(actual)
    contract,raw=full_frame()
    with Image.open(io.BytesIO(raw)) as im:pixel=im.getpixel((640,360))
    alpha=pixel[3]*contract['effective_tint_alpha']//255
    expected=tuple(round(c*alpha/255+255*(1-alpha/255)) for c in pixel[:3])
    with Image.open(WORK/'frame-white.bmp') as im:actual=im.getpixel((640,360))
    assert all(abs(a-b)<=2 for a,b in zip(actual,expected)),(actual,expected)
    print('Real TJS scene PASS:',colors,'full-frame white composition=',actual,'shared original 300ms start, priorities, explicit suppression, state restore')

if __name__=='__main__':main()
