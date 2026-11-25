"""Original slot RGBA and final composites, metadata ink and native page input."""
import argparse,hashlib,io,json,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from build_ui_assets import load_abmp
from build_qlie_effect_assets import tjs
from fix_dpng import convert
from host_process import wait_engine,write_test_xp3
from portable_scripts import encode_unicode_scripts
from qlie_templates import virtual_file
from save_visual_contract import build
from verify_menu_style import rgba
from verify_packaged_host import desktop_payload

ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/save-visual-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.24-probe/TsukiOtome-Android-Probe-0.1.24-probe-debug.apk')


def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--expect-old',action='store_true');args=p.parse_args()
    apk=OLD if args.expect_old else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
    files,_=desktop_payload(apk)
    if args.staged:
        from staged_payload import overlay
        overlay(files)
    expected=build()
    files['AfterInit.tjs']=('global.SVExpected='+tjs(expected)+';\n'+(ROOT/'android/probe/save_visual_fixture.tjs').read_text(encoding='utf8')).encode('utf8')
    encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'save-visual.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as output:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=output,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,35)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    assert 'SAVE_VISUAL_DONE' in log and 'SAVE_VISUAL_ERROR' not in log,log[-5000:]
    checks={s.split('SAVE_VISUAL_CHECK ',1)[1].rsplit('=',1)[0]:s.endswith('=1') for s in log.splitlines() if 'SAVE_VISUAL_CHECK ' in s}
    difference={}
    for mode in ('save','load'):
        slots=load_abmp(virtual_file('script/saveload/'+mode+'_data.b'))
        back=Image.open(io.BytesIO(convert(virtual_file('script/saveload/'+mode+'_back.png').read_bytes()))).convert('RGBA')
        for suffix,source in [('slot',slots[0]),('nodata',slots[2]),('back',back)]:
            got=rgba(data/f'{mode}-{suffix}.bmp')
            checks[f'{mode}_{suffix}_original_rgba']=got.size==source.size and max(v[1] for v in ImageChops.difference(got,source).getextrema())==0
        # Reconstruct just the affected slot from original images over the real
        # scene composite without it. No generated/port image serves as oracle.
        base=rgba(data/f'{mode}-without-slot.bmp');sx,sy=expected[mode]['slots'][1];dx,dy=expected['thumbnail_offset']
        for suffix,index in [('shown',0),('hover',1)]:
            # Current logical slots disable empty Load targets, including hover.
            # Save targets remain enabled; their original hover art is tested.
            if mode=='load' and suffix=='hover':index=0
            reference=base.copy();reference.alpha_composite(slots[index],(sx,sy));reference.alpha_composite(slots[2],(sx+dx,sy+dy))
            got=rgba(data/f'{mode}-{suffix}.bmp')
            # Ignore moving story outside this slot; compare its final RGB.
            crop=(sx,sy,sx+435,sy+120)
            delta=ImageChops.difference(reference.convert('RGB').crop(crop),got.convert('RGB').crop(crop));err=max(v[1] for v in delta.getextrema());difference[mode+'_'+suffix]=err
            checks[f'{mode}_{suffix}_original_composite']=err<=3
    metadata=rgba(data/'metadata.bmp');ink=[(r,g,b,a) for r,g,b,a in metadata.get_flattened_data() if a>220]
    checks['metadata_actual_white_ink']=bool(ink) and all(r==255 and g==255 and b==255 for r,g,b,a in ink)
    checks['metadata_four_rows_source_pitch']=all(metadata.getchannel('A').crop((0,7+r*23,300,7+r*23+16)).getbbox() is not None for r in range(4))
    shown=rgba(data/'metadata-shown.bmp');hidden=rgba(data/'metadata-without.bmp')
    diff=ImageChops.difference(shown.convert('RGB'),hidden.convert('RGB'))
    checks['metadata_visible_in_final_composite']=diff.getbbox() is not None
    reference=hidden.copy();x,y=expected['save']['slots'][0];dx,dy=expected['text_offset'];reference.alpha_composite(metadata,(x+dx,y+dy))
    checks['metadata_white_composite_matches']=max(v[1] for v in ImageChops.difference(reference.convert('RGB'),shown.convert('RGB')).getextrema())<=3
    result=dict(ok=all(checks.values()),checks=checks,composite_max_error=difference,run=str(run),staged=args.staged,
                apk_sha256=None if args.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),host_audio_muted=True,android_device_verified=False)
    if args.expect_old:
        result['expected_rejection_passed']=not checks['save_page_0_anchor'] and not checks['save_slot_original_rgba'] and not checks['metadata_actual_white_ink']
    path=WORK/('negative-result.json' if args.expect_old else 'staged-result.json' if args.staged else 'result.json')
    path.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    assert result['expected_rejection_passed'] if args.expect_old else result['ok']

if __name__=='__main__':main()
