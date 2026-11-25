"""Focused original chapter boundary, window layout and scene-menu lifecycle."""
import argparse,hashlib,json,shutil,subprocess,uuid,zipfile,io
from pathlib import Path
from PIL import Image,ImageChops
from verify_menu_style import rgba
from verify_packaged_host import desktop_payload
from staged_payload import overlay
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3,wait_engine
from xp3_reader import XP3Reader
from tjs_data import assignment
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/window-transition-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.27-probe/TsukiOtome-Android-Probe-0.1.27-probe-debug.apk')
def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--expect-old',action='store_true');a=p.parse_args()
    apk=OLD if a.staged or a.expect_old else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text())['apk'])
    files,_=desktop_payload(apk)
    if a.staged:overlay(files)
    decode=lambda b:b.decode('utf-16') if b.startswith(b'\xff\xfe') else b.decode('utf8')
    first=decode(files['scenario/first.ks']);call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]';assert first.count(call)==1
    first=first.replace(call,'[eval exp=\'global.QReader.setFrame("full")\']\n[call storage="scenario/本編/c02_01a.ks" target="*MAIN"]')
    with zipfile.ZipFile(OLD) as z:reference=decode(XP3Reader(z.read('assets/data.xp3')).read('system/qlie_transitions.ks'))
    start=reference.index('global.QTransitions.draw=function(');end=reference.index('global.QTransitions.lock=function(',start)
    function=reference[start:end].replace('global.QTransitions.draw=function(','global.WT.referenceDraw=function(',1)
    fixture=(ROOT/'android/probe/window_transition_fixture.tjs').read_text(encoding='utf8').replace('// REFERENCE_DRAW',function)
    files['scenario/first.ks']=first.encode('utf8');files['AfterInit.tjs']=fixture.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'window.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,60)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');print(log[-6500:])
    checks={line.split('WINDOW_CHECK ',1)[1].rsplit('=',1)[0]:line.endswith('=1') for line in log.splitlines() if 'WINDOW_CHECK ' in line}
    if a.expect_old:
        result=dict(expected_rejection_passed=any('WINDOW_FAIL '+n in log for n in ['runtime_window_geometry','early_click_cut_clears_menu_transition']),apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run))
        (WORK/'negative-result.json').write_text(json.dumps(result,indent=2));assert result['expected_rejection_passed'];return
    assert 'WINDOW_PASS' in log and 'WINDOW_FAIL' not in log,log[-4000:]
    before=rgba(data/'date-ending.bmp').convert('RGB');after=rgba(data/'date-without-overlay.bmp').convert('RGB')
    checks['date_ending_has_no_stale_menu_snapshot']=ImageChops.difference(before,after).getbbox() is None
    for n in ['0','1','2','3']:
        checks['transition_pixels_equivalent_'+n]=max(v[1] for v in ImageChops.difference(rgba(data/('reference-'+n+'.bmp')),rgba(data/('direct-'+n+'.bmp'))).getextrema())<=3
    contract=assignment(decode(files['system/qlie_scene_data.tjs']))['window_frame'];expected=Image.new('RGBA',(1280,720))
    for part in contract['parts']:
        art=Image.open(io.BytesIO(files[part['storage']])).convert('RGBA')
        if part['track']=='Back':art.putalpha(art.getchannel('A').point(lambda v:v*178//255))
        expected.alpha_composite(art,tuple(part['offset']))
    checks['yellow_window_source_rgba']=max(v[1] for v in ImageChops.difference(expected,rgba(data/'window-frame.bmp')).getextrema())<=3
    checks['old_window_bookmark_text_pixels_restored']=ImageChops.difference(rgba(data/'window-body.bmp').convert('RGB').crop((300,530,1150,655)),rgba(data/'window-migrated.bmp').convert('RGB').crop((300,530,1150,655))).getbbox() is None
    result=dict(ok=all(checks.values()),checks=checks,run=str(run),apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),staged=a.staged,android_device_verified=False)
    (WORK/('staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2));print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']
if __name__=='__main__':main()
