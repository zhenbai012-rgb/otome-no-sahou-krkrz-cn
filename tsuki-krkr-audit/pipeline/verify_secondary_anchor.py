"""Small, silent native check of this CG's secondary-layer anchor only."""
import hashlib,io,json,re,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from actor_contract import read
from qlie_templates import expand
from scene_contract import image_defaults
from build_qlie_effect_assets import tjs
from host_process import wait_engine,write_test_xp3
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/secondary-anchor-contract')

def main():
    index=json.loads((ROOT/'asset_index.json').read_text(encoding='utf-8'))['img']
    props=image_defaults('avg');props.update(dict(v.split(':',1) for v in expand('image','$base_bg','avg')[0].split(',')))
    files={}
    for name in ['images','effects']:
        s=(ROOT/'krkr/system'/('qlie_'+name+'.ks')).read_text(encoding='utf-8');files[name+'.tjs']=re.search(r'\[iscript\](.*?)\[endscript\]',s,re.S)[1].encode('utf-8')
    for name in ['qlie_animation_data.tjs','qlie_scene_data.tjs']:files['system/'+name]=(ROOT/'runtime/run/data/system'/name).read_bytes()
    assets=['bg/bg_wh','ev/zzz07a','ev/zzz07b','ev/zzz07c']
    for i,name in enumerate(assets):files[f'cg{i}.png']=(ROOT/'runtime/run/data'/index[name]).read_bytes()
    startup=r'''
global.System.exceptionHandler=function(e){global.Debug.message("SECONDARY_FAIL "+e);global.System.exit();return true;};
class W extends Window {var fore;function addPlugin(p){}}
global.kag=new W();global.kag.visible=false;var base=new Layer(global.kag,null);base.setImageSize(1280,720);base.setSize(1280,720);base.type=ltOpaque;base.face=dfAlpha;base.fillRect(0,0,1280,720,0xff123456);base.visible=true;
global.kag.fore=%[base:base,layers:[]];var l=new Layer(global.kag,base);l.setImageSize(1280,720);l.setSize(1280,720);l.visible=true;global.kag.fore.layers[11]=l;
Scripts.execStorage("images.tjs");Scripts.execStorage("effects.tjs");global.QFx.imageProps[2]=__PROPS__;
var original=base.getMainPixel(1,1);
for(var i=0;i<4;i++){
 l.loadImages("cg"+i+".png");l.setSize(l.imageWidth,l.imageHeight);l.setPos(0,360);global.QFx.imageProps[2].file="cg"+i+".png";
 global.QFx.positionSecondary(2);if(l.left!=0 || l.top!=0)throw "source center was not applied";
 var s=new Layer(global.kag,base);s.visible=false;s.setImageSize(1280,720);s.setSize(1280,720);s.piledCopy(0,0,base,0,0,1280,720);s.saveLayerImage(global.System.exePath+"cg"+i+".bmp","bmp24");invalidate s;
}
var flags=%[];global.QFx.onStore(flags,void);l.setPos(0,360);global.QFx.onRestore(flags,true,void);if(l.left!=0 || l.top!=0)throw "legacy saved source anchor not restored";
if(base.getMainPixel(1,1)!=original || base.left!=0 || base.top!=0)throw "primary background was changed";
if(global.WaveSoundBuffer.globalVolume!=0)throw "test audio not muted";
global.Debug.message("SECONDARY_PASS source center, three CGs, legacy anchor, primary unchanged");global.System.exit();
'''.replace('__PROPS__',tjs(props))
    files['startup.tjs']=startup.encode('utf-8');WORK.mkdir(parents=True,exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'secondary.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,15)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');assert 'SECONDARY_PASS' in log and 'SECONDARY_FAIL' not in log,log[-3500:]
    checks={}
    for i,name in enumerate(assets):
        expected=Image.open(io.BytesIO(files[f'cg{i}.png'])).convert('RGB');actual=Image.open(run/f'cg{i}.bmp').convert('RGB')
        checks[name+'_source_pixels_at_origin']=ImageChops.difference(expected,actual).getbbox() is None
    script=(ROOT/'krkr/scenario/本編/c00_01b.ks').read_text(encoding='utf-8');checks['generated_bg02_calls_source_anchor']='[image layer=11 page=fore storage="data2/画像/ev/zzz07a.png"]\n[eval exp="global.QFx.positionSecondary(2)"]' in script
    result=dict(ok=all(checks.values()),checks=checks,run=str(run),scope='only bg02 source anchor at c00_01b CG section',source_props=props,source_sha256=hashlib.sha256((ROOT/'krkr/system/qlie_effects.ks').read_bytes()).hexdigest(),android_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8');print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']
if __name__=='__main__':main()
