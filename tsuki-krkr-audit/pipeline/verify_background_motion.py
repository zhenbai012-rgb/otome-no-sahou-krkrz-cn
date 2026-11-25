"""Real TJS affine rendering, retained image state and bookmark hook contract."""
from host_process import wait_engine
from pathlib import Path
import io
import re
import shutil
import subprocess
from PIL import Image
from host_process import write_test_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
WORK=Path(r'D:\Dev\TsukiAndroid\background-contract')

def main():
    WORK.mkdir(exist_ok=True)
    engine=WORK/'background-test.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    module=re.search(r'\[iscript\](.*?)\[endscript\]',(ROOT/'krkr/system/qlie_images.ks').read_text(encoding='utf-8'),re.S)[1]
    image=Image.new('RGB',(1280,720));image.putdata([(x//5,y//3,40) for y in range(720) for x in range(1280)])
    blob=io.BytesIO();image.save(blob,format='PNG')
    startup=r'''
Debug.logLocation=System.exePath;Debug.startLogToFile();
System.exceptionHandler=function(e){Debug.message("BACKGROUND_FAIL: "+(e.message!==void?e.message:e));System.exit();return true;};
class TestWindow extends Window {
 var fore,plugins=[];
 function addPlugin(p){plugins.push(p);}
}
global.kag=new TestWindow();global.kag.visible=false;
var root=new Layer(global.kag,null);root.setImageSize(1280,720);root.setSize(1280,720);root.type=ltOpaque;root.visible=true;
global.kag.fore=%[base:root];
var ui=new Layer(global.kag,root);ui.setImageSize(10,10);ui.setSize(10,10);ui.setPos(30,20);
ui.face=dfAlpha;ui.fillRect(0,0,10,10,0xffff0000);ui.visible=true;ui.absolute=1000000;
Scripts.execStorage("images.tjs");
if(global.QImages.number("$FF")!=255 || global.QImages.number("$444444")!=0x444444)throw "native QLIE hex parameter parsing failed";
global.QImages.update(1,%[file:"grid.png",x:640,y:360,align:"center:center",time:0,show:"true"]);
function capture(name){var s=new Layer(global.kag,global.kag.fore.base);s.visible=false;s.setImageSize(1280,720);s.face=dfAlpha;s.piledCopy(0,0,global.kag.fore.base,0,0,1280,720);s.saveLayerImage(System.exePath+name,"bmp24");invalidate s;}
capture("start.bmp");
global.QImages.update(1,%[scalex:130,scaley:130,time:500,move:"outquart",texfilter:"linear"]);
global.QImages.timer.enabled=false;
var r=global.QImages.records[1],sample=global.QImages.sample(r,r.start+250);
if(sample[2]!=128.125 || sample[3]!=128.125)throw "original outquart midpoint wrong";
global.QImages.draw(r,r.start+250);capture("middle.bmp");
global.QImages.draw(r,r.start+500);capture("end.bmp");
r.duration=0;
global.QImages.update(1,%[y:283,time:1000]);global.QImages.timer.enabled=false;
if(r.loaded!="grid.png" || r.to[2]!=130)throw "transform-only update lost retained image/scale";
r.start=System.getTickCount()-1000;global.QImages.tick();capture("pan.bmp");
var flags=%[];global.QImages.onStore(flags,void);
global.QImages.clear(1);global.QImages.onRestore(flags,true,void);capture("restore.bmp");
if(ui.left!=30 || ui.top!=20 || !ui.visible || root.imageWidth!=1280 || root.imageHeight!=720)throw "background transform changed UI/canvas";
Debug.message("BACKGROUND_PASS");System.exit();
'''
    write_xp3(WORK/'data.xp3',{'startup.tjs':startup.encode('utf-8'),'images.tjs':module.encode('utf-8'),'grid.png':blob.getvalue()})
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,20)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'BACKGROUND_PASS' not in log:print(log[-4000:]);raise SystemExit(1)
    for name,scale,center_y in [('start.bmp',1,360),('middle.bmp',1.28125,360),('end.bmp',1.3,360),('pan.bmp',1.3,283),('restore.bmp',1.3,283)]:
        with Image.open(WORK/name) as im:
            assert im.getpixel((35,25))==(255,0,0),(name,'UI moved')
            actual=im.getpixel((100,100))
        sx=(100-640)/scale+640;sy=(100-center_y)/scale+360
        expected=(int(sx)//5,int(sy)//3,40)
        assert all(abs(a-b)<=2 for a,b in zip(actual,expected)),(name,actual,expected)
    print('Real TJS background PASS: original outquart 128.125% midpoint, pixel mapping, retained source, pan, store/restore, unscaled UI')

if __name__=='__main__':main()
