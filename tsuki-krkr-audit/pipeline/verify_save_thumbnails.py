"""Actual APK save UI: separate writable data path, overwrite and second-process reload."""
from host_process import wait_engine
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import uuid
from PIL import Image,ImageChops,ImageStat
from host_process import write_test_xp3 as write_xp3
from verify_packaged_host import desktop_payload

ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/save-thumbnail-contract')


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--apk',type=Path);parser.add_argument('--expect-missing',action='store_true');args=parser.parse_args()
    report_path=Path('D:/Dev/TsukiAndroid/probe/apk-validation.json')
    apk=args.apk or Path(json.loads(report_path.read_text(encoding='utf-8'))['apk'])
    files,raw=desktop_payload(apk)
    files['AfterInit.tjs']=b'\xff\xfe'+(ROOT/'android/probe/save_thumbnail_fixture.tjs').read_text(encoding='utf-8').encode('utf-16-le')
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    engine=run/'save-test.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_xp3(run/'data.xp3',files)
    def launch(phase):
        path=run/(phase+'.txt')
        with path.open('wb') as output:
            p=subprocess.Popen([str(engine),'-readencoding=Shift_JIS','-datapath='+str(data),'-save-restart='+('1' if phase=='restart' else '0')],cwd=run,stdout=output,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
            try:wait_engine(p,40)
            except subprocess.TimeoutExpired:p.terminate();p.wait()
        return path.read_bytes().decode('cp932',errors='replace')
    log=launch('write');negative='SAVE_THUMB_ASSERT_FAIL thumbnail_written_to_save_directory' in log
    if args.expect_missing:
        result=dict(expected_rejection_passed=negative,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run))
        (WORK/'negative-result.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
        print(json.dumps(result));
        if not negative:print(log[-4000:]);raise SystemExit(1)
        return
    if 'SAVE_THUMB_WRITE_PASS' not in log or 'SAVE_THUMB_FAIL' in log:print(log[-5000:]);raise SystemExit(1)
    # Native BMP output must contain the pre-menu scene, not the Save panel.
    for i in (1,2):
        with Image.open(data/f'tsuki-save-game-before-{i}.bmp') as full,Image.open(data/f'tsuki-thumbnail-expected-{i}.bmp') as thumb:
            expected=full.convert('RGB').resize((160,90),Image.Resampling.BILINEAR)
            error=sum(ImageStat.Stat(ImageChops.difference(expected,thumb.convert('RGB'))).mean)/3
            assert error<8,(i,error)
    with Image.open(data/'tsuki-save-visible-thumb.bmp') as shown,Image.open(data/'tsuki-save-without-thumb.bmp') as hidden:
        box=ImageChops.difference(shown.convert('RGB'),hidden.convert('RGB')).getbbox()
        from save_visual_contract import build as save_visual
        visual=save_visual();sx,sy=visual['load']['slots'][9];dx,dy=visual['thumbnail_offset']
        assert box==(sx+dx,sy+dy,sx+dx+160,sy+dy+90),box
    saved=(data/'tsuki-sl99.bmp').read_bytes()
    restart=launch('restart')
    assert 'SAVE_THUMB_RESTART_PASS' in restart and 'SAVE_THUMB_FAIL' not in restart,restart[-5000:]
    assert (data/'tsuki-sl99.bmp').read_bytes()==saved,'Restart must not replace old saves with a new scene'
    result=dict(ok=True,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),actual_apk_story_and_save_ui=True,
        data_path_separate_from_game=True,pre_menu_scene_pixels=True,final_composite_thumbnail_visible=True,
        overwrite_cache_refreshed=True,second_process_reload=True,quick_and_scene_saves=True,
        checks=log.count('SAVE_THUMB_CHECK')+restart.count('SAVE_THUMB_CHECK'),run=str(run),android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8');print(json.dumps(result,indent=2))


if __name__=='__main__':main()
