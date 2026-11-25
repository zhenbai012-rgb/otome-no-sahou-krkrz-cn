"""Assert the final composite, not merely a loaded background's own bitmap."""
import argparse,hashlib,json,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from verify_packaged_host import desktop_payload
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3,wait_engine
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/story-background-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.23-probe/TsukiOtome-Android-Probe-0.1.23-probe-debug.apk')
def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--expect-old',action='store_true');args=p.parse_args()
    apk=OLD if args.expect_old else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
    files,_=desktop_payload(apk)
    if args.staged:
        from staged_payload import overlay
        overlay(files)
    files['AfterInit.tjs']=(ROOT/'android/probe/story_background_fixture.tjs').read_bytes();encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'story-background.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(run/'userdata')],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,45)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');checks={};differences={}
    for name in ['entry','cleared','loaded']:
        shown,reference=run/(name+'-shown.bmp'),run/(name+'-without-empty.bmp')
        if shown.exists() and reference.exists():
            delta=ImageChops.difference(Image.open(shown).convert('RGBA'),Image.open(reference).convert('RGBA'));maximum=max(e[1] for e in delta.getextrema());differences[name]=dict(max_channel_difference=maximum,changed_bbox=delta.convert('RGB').getbbox());checks['final_background_visible_'+name]=maximum==0
            own=Image.open(run/(name+'-base.bmp')).convert('RGBA');source=Image.open(run/(name+'-source.bmp')).convert('RGBA')
            checks['main_bitmap_matches_original_'+name]=max(e[1] for e in ImageChops.difference(own,source).getextrema())<=2
            checks['reference_contains_actual_background_'+name]=all(high-low>16 for low,high in Image.open(reference).convert('RGB').crop((100,260,1180,500)).getextrema())
        else:checks['final_background_visible_'+name]=False
    checks['native_start_and_load_lifecycle']='STORY_BG_PASS' in log and 'STORY_BG_FAIL' not in log
    result=dict(ok=all(checks.values()),checks=checks,differences=differences,run=str(run),staged=args.staged,apk_sha256=None if args.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),host_audio_muted=True,android_device_verified=False)
    if args.expect_old:
        result['expected_rejection_passed']=checks['native_start_and_load_lifecycle'] and not checks['final_background_visible_entry'] and checks['main_bitmap_matches_original_entry']
    path=WORK/('negative-result.json' if args.expect_old else ('staged-result.json' if args.staged else 'result.json'));path.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    passed=result['expected_rejection_passed'] if args.expect_old else result['ok']
    if not passed:print(log[-3500:]);raise SystemExit(1)
if __name__=='__main__':main()
