"""Run the shared scrollbar fixture against actual APK contents, including old failures."""
from host_process import wait_engine
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
from PIL import Image,ImageChops
from host_process import write_test_xp3 as write_xp3
from verify_packaged_host import desktop_payload

ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/log-scroll-contract')


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--apk',type=Path,required=True);parser.add_argument('--expect-blocked',action='store_true');parser.add_argument('--expect-hidden',action='store_true')
    args=parser.parse_args();files,raw=desktop_payload(args.apk)
    first=files['scenario/first.ks'].decode('utf-16')
    first=first.replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/scroll_host.ks"]')
    files['scenario/first.ks']=b'\xff\xfe'+first.encode('utf-16-le')
    files['scenario/log_scroll_diagnostics.ks']=b'\xff\xfe'+(ROOT/'android/probe/log_scroll_diagnostics.ks').read_text(encoding='utf-8').encode('utf-16-le')
    fixture='''*MAIN
[iscript]
global.Diag=%[];
global.Diag.check=function(ok,name){if(!ok){global.Debug.message("SCROLL_FAIL SCROLL_ASSERT "+name);throw "SCROLL_ASSERT "+name;}global.Debug.message("SCROLL_CHECK "+name);};
global.Diag.snapshot=function(name){global.QReader.capture(name);};
[endscript]
[call storage="scenario/log_scroll_diagnostics.ks"]
[iscript]
global.Debug.message("SCROLL_PASS");global.System.exit();
[endscript]
[s]
'''
    files['scenario/scroll_host.ks']=b'\xff\xfe'+fixture.encode('utf-16-le')
    files['AfterInit.tjs']=b'\xff\xfe'+('kag.visible=false;System.exceptionHandler=function(e){Debug.message("SCROLL_FAIL "+'
        '(typeof e=="String"?e:e.message));System.exit();return true;};').encode('utf-16-le')
    WORK.mkdir(exist_ok=True);engine=WORK/'scroll-test.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True);write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine),'-readencoding=Shift_JIS'],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,25)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    ok='SCROLL_PASS' in log and 'SCROLL_FAIL' not in log
    rejected='SCROLL_FAIL SCROLL_ASSERT scrollbar_newest_inside_track' in log
    visible=False
    if ok:
        with Image.open(next(WORK.rglob('tsuki-log-scroll-bottom.bmp'))) as shown,Image.open(next(WORK.rglob('tsuki-log-scroll-without-thumb.bmp'))) as hidden:
            # A few exposed edge pixels at the rail's rounded end are not a
            # visible thumb. Require its complete original bitmap bounds.
            visible=ImageChops.difference(shown.convert('RGB'),hidden.convert('RGB')).getbbox()==(1125,548,1144,586)
    report=dict(ok=ok,expected_old_rejection_passed=rejected,apk_sha256=hashlib.sha256(args.apk.read_bytes()).hexdigest(),
                fixture='android/probe/log_scroll_diagnostics.ks',composite_thumb_visible=visible,
                expected_hidden_rejection_passed=(ok and not visible),android_device_verified=False)
    name='hidden-negative-result.json' if args.expect_hidden else 'negative-result.json' if args.expect_blocked else 'result.json'
    (WORK/name).write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(report,indent=2))
    passed=(ok and not visible) if args.expect_hidden else rejected if args.expect_blocked else ok and visible
    if not passed:print(log[-4000:]);raise SystemExit(1)


if __name__=='__main__':main()
