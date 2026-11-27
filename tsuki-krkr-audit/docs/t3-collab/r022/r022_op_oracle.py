import sys, json, os, shutil
from pathlib import Path

AUDIT = Path(r'D:/Projects/tsuki-otome/tsuki-krkr-audit')
sys.path.insert(0, str(AUDIT / 'r019-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'r018-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'pipeline'))
import r018_host as H
import r019_host as H19
from xp3_reader import XP3Reader
from stage_integrated import write_compact

CASE = 'r022-op-oracle'
out = Path(r'D:/Projects/tsuki-otome/.local/r022-oracle')
out.mkdir(parents=True, exist_ok=True)

FIXTURE = r'''
kag.visible=false;
System.exceptionHandler=function(e){global.Debug.message("R022_FAIL "+(typeof e=="String"?e:e.message));global.System.exit();return true;};
global.AB=%[];
global.AB.emit=function(k,v){global.Debug.message("R022RESULT "+k+"="+v);};
try{
global.AB.dir=global.System.exePath+"r022/";
var src=new global.Layer(global.kag,global.kag.fore.base);
src.loadImages(global.System.exePath+"r022/petalsrc0.bmp");
global.AB.emit("SRC",src.imageWidth+"x"+src.imageHeight);
src.saveLayerImage(global.AB.dir+"src_loaded.bmp","bmp32");

function mk(){var d=new global.Layer(global.kag,global.kag.fore.base);d.face=global.dfOpaque;d.setSize(200,160);d.setImageSize(200,160);d.setPos(0,0);d.fillRect(0,0,200,160,0xff203040);return d;}
function save(d,name){d.saveLayerImage(global.AB.dir+name,"bmp32");global.AB.emit("ORACLE",name);invalidate d;}
// case 1: opaque rectangle copy (bmCopy on opaque primary)
var d1=mk();d1.copyRect(30,20,src,0,0,79,66);save(d1,"c1_copy.bmp");
// case 2/3: alpha blend 255 / 128 (bmAlpha on opaque primary)
var d2=mk();d2.operateRect(30,20,src,0,0,79,66,global.omAlpha,255);save(d2,"c2_alpha255.bmp");
var d3=mk();d3.operateRect(30,20,src,0,0,79,66,global.omAlpha,128);save(d3,"c3_alpha128.bmp");
// case 4: node raster with real affine bilinear, then alpha composite (the production petal shape)
var node=new global.Layer(global.kag,global.kag.fore.base);node.face=global.dfAlpha;
node.setSize(120,110);node.setImageSize(120,110);node.setPos(0,0);
node.fillRect(0,0,120,110,0);
node.affineCopy(src,0,0,79,66,true,0.8,0.2,-0.15,0.9,40,30,global.stLinear);
var d4=mk();d4.operateRect(30,20,node,0,0,120,110,global.omAlpha,255);save(d4,"c4_affine.bmp");
global.AB.emit("NODEREV",node.imageWidth+","+node.imageHeight);
// case 5/6/7: additive / multiplicative / screen on opaque primary
var d5=mk();d5.operateRect(30,20,src,0,0,79,66,global.omAdditive,255);save(d5,"c5_add.bmp");
var d6=mk();d6.operateRect(30,20,src,0,0,79,66,global.omMultiplicative,255);save(d6,"c6_mul.bmp");
var d7=mk();d7.operateRect(30,20,src,0,0,79,66,global.omScreen,255);save(d7,"c7_screen.bmp");
global.AB.emit("DONE",1);
}catch(e){global.AB.emit("FAIL",(typeof e=="String"?e:e.message));}
global.System.exit();
'''

meta = H19.prepare(CASE, FIXTURE)
case_dir = AUDIT / 'r019-work' / 'run' / CASE
cap = case_dir / 'r022'
if cap.exists(): shutil.rmtree(cap)
cap.mkdir(parents=True)
shutil.copy2(out / 'petalsrc0.bmp', cap / 'petalsrc0.bmp')
code, log, result = H19.run(CASE, timeout=120)
(out / 'oracle.log').write_text(log, encoding='utf-8')
lines = [l.split('R022RESULT ', 1)[1] for l in log.splitlines() if 'R022RESULT' in l]
(out / 'oracle-lines.txt').write_text('\n'.join(lines), encoding='utf-8')
print('exit', code)
for l in lines: print(l)
print('bmp files', [p.name for p in cap.glob('*.bmp')])

