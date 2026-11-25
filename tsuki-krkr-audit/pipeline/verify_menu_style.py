"""Source cell font policy and native tab state extents, actual final pixels."""
import argparse,hashlib,io,json,shutil,struct,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from host_process import wait_engine,write_test_xp3
from verify_packaged_host import desktop_payload
from portable_scripts import encode_unicode_scripts
from staged_payload import overlay
from source_ui_assets import objects,values
from build_source_config_manifest import resolve_asset
from qlie_animation import parse_animation
from build_qlie_effect_assets import tjs
from actor_contract import read
from qlie_templates import virtual_file
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/menu-style-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.16-probe/TsukiOtome-Android-Probe-0.1.16-probe-debug.apk')

def rgba(path):
    # BI_RGB readers may discard the serialized mask channel.
    raw=path.read_bytes();offset=struct.unpack_from('<I',raw,10)[0];w,h=struct.unpack_from('<ii',raw,18)
    return Image.frombytes('RGBA',(w,abs(h)),raw[offset:],'raw','BGRA',0,-1 if h>0 else 1)

def expected():
    defaults=dict(l.split('=',1) for l in read(Path('D:/Game/近月少女的礼仪/近月少女的礼仪/GameData/System/config.txt')).splitlines() if '=' in l and not l.startswith('//'))
    out=dict(font=dict(factor=1<<int(defaults['Font[0].AA']),style=int(defaults['Font[0].Style']),color=int(defaults['Font[0].StyleColor'].replace('$','0x'),0)),text={},tabs={})
    for o in objects('script/sceneskipmenu/layout.s'):
        if not values(o,'ts'):continue
        x,y,*_=map(int,values(o,'p')[-1]);dx,dy,right,bottom=map(int,values(o,'ts')[-1]);out['text'][o['name']]=dict(x=x+dx,y=y+dy,width=right-dx,height=bottom-dy)
    for o in objects('script/config/layout_common.s'):
        if not o['name'].startswith('PageButton['):continue
        i=int(o['name'].split('[')[1][:-1]);x,y,*_=map(int,values(o,'p')[-1]);anim=parse_animation(resolve_asset(values(o,'l')[-1][0]).read_bytes());slots={int(v[0]):resolve_asset(v[1]) for v in values(o,'li')}
        out['tabs'][str(i)]={}
        for state,name in [('normal','*OffMouse'),('checked','*OnCheck'),('pressed','*OnMouseDown')]:
            motion=next(m for m in anim['motions'] if m['name']==name);k=next(t['frames'][0] for t in motion['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4)
            p=slots[k[9]]
            with Image.open(p) as im:w,h=im.size
            out['tabs'][str(i)][state]=dict(x=int(x+k[33]-w*k[28]/100),y=int(y+k[34]-h*k[29]/100),width=w,height=h,asset=str(p))
    return out

def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--expect-legacy',action='store_true');a=p.parse_args()
    apk=OLD if a.expect_legacy or a.staged else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text())['apk'])
    files,_=desktop_payload(apk)
    if a.staged:overlay(files)
    e=expected();files['AfterInit.tjs']=('global.MSExpected='+tjs(e)+';\n'+(ROOT/'android/probe/menu_style_fixture.tjs').read_text(encoding='utf-8')).encode('utf-8');encode_unicode_scripts(files)
    WORK.mkdir(parents=True,exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'menu-style.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as output:
        proc=subprocess.Popen([str(exe),'-datapath='+str(data),'-readencoding=Shift_JIS'],cwd=run,stdout=output,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,30)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');assert 'MENU_STYLE_DONE' in log and 'MENU_STYLE_ERROR' not in log,log[-5000:]
    checks={s.split('MENU_STYLE_CHECK ',1)[1].rsplit('=',1)[0]:s.endswith('=1') for s in log.splitlines() if 'MENU_STYLE_CHECK ' in s}
    date=rgba(data/'date.bmp');old=rgba(data/'date-legacy-leading.bmp');da=date.getchannel('A');oa=old.getchannel('A');bounds=da.getbbox();ob=oa.getbbox()
    checks['menu_first_cell_removes_kag_leading']=bounds is not None and ob is not None and 5<=ob[1]-bounds[1]<=11
    # Binary high-resolution coverage must produce intermediate alpha after
    # the source four-times reduction, rather than a binary hard edge.
    checks['menu_antialias_has_coverage_levels']=len(set(da.tobytes()))>16
    for i in range(4):
        spec=e['tabs'][str(i)]['checked'];shown=rgba(data/f'tab-{i}.bmp').convert('RGB');hidden=rgba(data/f'tab-{i}-without.bmp').convert('RGBA')
        with Image.open(spec['asset']) as image:hidden.alpha_composite(image.convert('RGBA'),(spec['x'],spec['y']))
        checks[f'tab_{i}_complete_original_bitmap_composite']=max(v[1] for v in ImageChops.difference(shown,hidden.convert('RGB')).getextrema())<=3
    body=rgba(data/'body.bmp');body_hash=hashlib.sha256(body.tobytes()).hexdigest();checks['body_text_pixels_present']=body.getchannel('A').getbbox() is not None
    if a.expect_legacy:
        failures=[k for k,v in checks.items() if not v];ok=checks['body_text_pixels_present'] and checks['body_same_first_reading_unit'] and checks['host_audio_muted'] and any(k.startswith('tab_') for k in failures) and any(k.startswith('text_original_font_style_') for k in failures)
        result=dict(expected_rejection_passed=ok,failures=failures,checks=checks,body_rgba_sha256=body_hash,run=str(run),apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest());target='negative-result.json'
    else:
        baseline=json.loads((WORK/'negative-result.json').read_text(encoding='utf-8'));checks['body_pixels_unchanged_from_0116']=body_hash==baseline['body_rgba_sha256'];checks['body_reader_module_unchanged_from_0116']=files['system/qlie_reader.ks']==desktop_payload(OLD)[0]['system/qlie_reader.ks']
        ok=all(checks.values());result=dict(ok=ok,checks=checks,body_rgba_sha256=body_hash,run=str(run),staged=a.staged,apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),android_device_verified=False);target='staged-result.json' if a.staged else 'result.json'
    (WORK/target).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8');print(json.dumps(result,ensure_ascii=False,indent=2));assert ok
if __name__=='__main__':main()
