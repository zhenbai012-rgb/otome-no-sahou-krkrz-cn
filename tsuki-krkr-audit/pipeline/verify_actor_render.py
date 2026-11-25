"""Real TJS tests of original Stanley geometry, colour tween and save hooks."""
from host_process import wait_engine
from pathlib import Path
import io
import re
import shutil
import subprocess
from PIL import Image,ImageDraw
from host_process import write_test_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
WORK=Path(r'D:\Dev\TsukiAndroid\actor-contract')

def main():
    WORK.mkdir(exist_ok=True);engine=WORK/'actor-test.exe'
    shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    modules={}
    for name in ('images','actors'):
        text=(ROOT/f'krkr/system/qlie_{name}.ks').read_text(encoding='utf-8')
        modules[name+'.tjs']=re.search(r'\[iscript\](.*?)\[endscript\]',text,re.S)[1].encode('utf-8')
    im=Image.new('RGBA',(1280,760));ImageDraw.Draw(im).rectangle((300,10,979,759),fill=(200,150,100,255))
    blob=io.BytesIO();im.save(blob,format='PNG')
    startup=r'''
Debug.logLocation=System.exePath;Debug.startLogToFile();
System.exceptionHandler=function(e){Debug.message("ACTOR_FAIL: "+(typeof e=="String"?e:e.message));System.exit();return true;};
class TestWindow extends Window {var fore,plugins=[];function addPlugin(p){plugins.push(p);}}
global.kag=new TestWindow();global.kag.visible=false;
var root=new Layer(global.kag,null);root.setImageSize(1280,720);root.setSize(1280,720);root.type=ltOpaque;root.visible=true;
root.face=dfOpaque;root.fillRect(0,0,1280,720,0xff000000);
global.kag.fore=%[base:root,layers:[]];
for(var i=0;i<16;i++){var l=new Layer(global.kag,root);l.visible=false;global.kag.fore.layers.push(l);}
var ui=new Layer(global.kag,root);ui.setImageSize(10,10);ui.setSize(10,10);ui.setPos(20,20);ui.face=dfAlpha;ui.fillRect(0,0,10,10,0xffff0000);ui.visible=true;ui.absolute=1000000;
Scripts.execStorage("images.tjs");Scripts.execStorage("actors.tjs");
function capture(name){var l=new Layer(global.kag,root);l.visible=false;l.setImageSize(1280,720);l.face=dfAlpha;l.piledCopy(0,0,root,0,0,1280,720);l.saveLayerImage(System.exePath+name,"bmp24");invalidate l;}
global.QActors.update(1,%[base:"motion/motion01",x:640,y:740,pri:560,show:"true"],"avg");
global.QActors.update(1,%[storage:"actor.png",x:640,y:884,scalex:120,scaley:120,mulcolor:"$444444",texfilter:"linear"],"avg");
var r=global.QActors.records[1],b=global.QActors.box(r,System.getTickCount());
if(b[0]!=-128 || b[1]!=-28 || b[2]!=1536 || b[3]!=912)throw "initial original actor pivot/scale wrong";
Debug.message("ACTOR_PIXELS raw="+r.raw.getMainPixel(640,300)+" paint="+r.paint.getMainPixel(640,300)+" target="+global.kag.fore.layers[1].getMainPixel(640,300)+" visible="+global.kag.fore.layers[1].visible+" opacity="+global.kag.fore.layers[1].opacity);
Debug.message("ACTOR_COLOR "+r.colorTo.join(",")+" last="+r.lastColor.join(",")+" duration="+r.colorTime);
Debug.message("ACTOR_NUMBER alpha="+r.props.alpha+" num="+global.QImages.number(r.props.alpha)+" typeof="+typeof r.props.alpha+" eval="+Scripts.eval("0xFF")+" int="+int("0xFF"));
capture("initial.bmp");
global.QActors.update(1,%[x:640,y:740,scalex:93,scaley:93],"avg");
b=global.QActors.box(r,System.getTickCount());
if(Math.abs(b[0]-44.8)>0.001 || Math.abs(b[1]-33.2)>0.001)throw "bottom anchor or source 740 lost";
capture("dark.bmp");
global.QActors.update(1,%[time:1000,mulcolor:"$AAAAAA"],"avg");global.QActors.timer.enabled=false;
global.QActors.draw(r,r.colorStart+500);capture("mid.bmp");
r.colorStart=System.getTickCount()-500;
var middleFlags=%[];global.QActors.onStore(middleFlags,void);
global.QActors.update(1,%[show:"false"],"avg");global.QActors.onRestore(middleFlags,true,void);global.QActors.timer.enabled=false;
r=global.QActors.records[1];capture("mid-restore.bmp");
global.QActors.draw(r,r.colorStart+1000);capture("bright.bmp");
r.colorTime=0;
var flags=%[];global.QActors.onStore(flags,void);
global.QActors.update(1,%[show:"false"],"avg");global.QActors.onRestore(flags,true,void);global.QActors.timer.enabled=false;capture("restore.bmp");
if(ui.left!=20 || ui.top!=20 || !ui.visible)throw "actor transform moved UI";
Debug.message("ACTOR_PASS");System.exit();
'''
    files={'startup.tjs':startup.encode('utf-8'),'actor.png':blob.getvalue(),**modules,
           'system/qlie_actor_data.tjs':(ROOT/'runtime/run/data/system/qlie_actor_data.tjs').read_bytes()}
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,20)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'ACTOR_PASS' not in log:print(log[-3000:]);raise SystemExit(1)
    values=[]
    for name,mul in [('initial.bmp',68),('dark.bmp',68),('mid.bmp',119),('mid-restore.bmp',119),('bright.bmp',170),('restore.bmp',170)]:
        with Image.open(WORK/name) as im:
            actual=im.getpixel((640,300));assert im.getpixel((25,25))==(255,0,0),(name,'UI')
            if name=='dark.bmp':
                assert im.getpixel((640,30))==(0,0,0) and im.getpixel((640,45))!=(0,0,0),'actor too high'
        expected=tuple(round(c*mul/255) for c in (200,150,100))
        assert all(abs(a-b)<=1 for a,b in zip(actual,expected)),(name,actual,expected)
        values.append(actual)
    print('Real TJS actor PASS: original pivots (-128,-28)/(44.8,33.2), 68->119->170 colour samples, retained state and restore:',values)

if __name__=='__main__':main()
