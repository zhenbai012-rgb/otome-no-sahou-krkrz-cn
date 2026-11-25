"""Exercise the source-animation runtime in a real isolated TJS engine."""
from host_process import wait_engine
from pathlib import Path
import re
import shutil
import subprocess
from PIL import Image
from host_process import write_test_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
WORK=Path(r'D:\Dev\TsukiAndroid\effect-contract')

def main():
    WORK.mkdir(exist_ok=True)
    engine=WORK/'effect-test.exe'
    if not engine.exists():shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    effect=re.search(r'\[iscript\](.*?)\[endscript\]',(ROOT/'krkr/system/qlie_effects.ks').read_text(encoding='utf-8'),re.S)[1]
    startup=r'''
Debug.logLocation=System.exePath;
Debug.startLogToFile();
System.exceptionHandler=function(e) { Debug.message("EFFECT_FAIL: "+e);System.exit();return true; };
class FxTestWindow extends Window { var fore;function addPlugin(p){} }
global.kag=new FxTestWindow(); global.kag.visible=false;
var root=new Layer(global.kag,null); root.setImageSize(1280,720);root.setSize(1280,720);
root.face=dfOpaque;root.type=ltOpaque;root.fillRect(0,0,1280,720,0xff0000ff);root.visible=true;
global.kag.fore=%[base:root,messages:[]];global.SysButtons=%[layers:[]];
Scripts.execStorage("effects.tjs");
function capture(name) {
 var s=global.QFx.snapshot();s.saveLayerImage(System.exePath+name,"bmp24");invalidate s;
}
global.QFx.playFlash();
global.QFx.flashStart=System.getTickCount()-120;global.QFx.tick();capture("flash120.bmp");
global.QFx.flashStart=System.getTickCount()-190;global.QFx.tick();capture("flash190.bmp");
global.QFx.flashStart=System.getTickCount()-260;global.QFx.tick();capture("flash260.bmp");
global.QFx.beginScene();root.fillRect(0,0,1280,720,0xff000000);
global.QFx.finishScene("universal",300,"rule/wipe_02.png",4);
capture("rule_start.bmp");
global.QFx.ruleStart=System.getTickCount()-400;global.QFx.tick();capture("rule_end.bmp");
Debug.message("EFFECT_CONTRACT_PASS");System.exit();
'''
    files={'startup.tjs':startup.encode('utf-8'),'effects.tjs':effect.encode('utf-8'),
           'system/qlie_animation_data.tjs':(ROOT/'runtime/run/data/system/qlie_animation_data.tjs').read_bytes(),
           'system/qlie_scene_data.tjs':(ROOT/'runtime/run/data/system/qlie_scene_data.tjs').read_bytes(),
           'rule/wipe_02.png':(ROOT/'build/source-fidelity-audit/wipe_02.png').read_bytes()}
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,15)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'EFFECT_CONTRACT_PASS' not in log:
        print(log[-3500:]);raise SystemExit(1)
    actual=[]
    for name in ['flash120.bmp','flash190.bmp','flash260.bmp','rule_end.bmp','rule_start.bmp']:
        with Image.open(WORK/name) as im:actual.append(im.getpixel((640,360)))
    assert actual[0]==(255,255,255),actual
    assert abs(actual[1][0]-127)<6 and actual[1][2]==255,actual
    assert actual[2]==(0,0,255) and actual[3]==(0,0,0),actual
    assert actual[4]==(0,0,255),actual
    print('Real TJS source-flash / transition lifecycle PASS:',actual)

if __name__=='__main__':main()
