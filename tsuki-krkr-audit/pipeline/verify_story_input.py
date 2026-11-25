"""Advance actual packaged story using native-selected pointer targets.

No direct onPrimaryClick/conductor trigger, and no replacement story scenario.
"""
from host_process import wait_engine
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
from host_process import write_test_xp3 as write_xp3
from verify_packaged_host import desktop_payload

ROOT=Path(__file__).resolve().parents[1]
PROJECT=Path('D:/Dev/TsukiAndroid/probe')
WORK=PROJECT.parent/'story-input-contract'


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--apk',type=Path);parser.add_argument('--expect-blocked',action='store_true')
    args=parser.parse_args()
    validation=json.loads((PROJECT/'apk-validation.json').read_text(encoding='utf-8'))
    apk=args.apk or Path(validation['apk'])
    files,raw=desktop_payload(apk)
    files['AfterInit.tjs']=b'\xff\xfe'+(ROOT/'android/probe/story_input_fixture.tjs').read_text(encoding='utf-8').encode('utf-16-le')
    WORK.mkdir(exist_ok=True)
    engine=WORK/'input-test.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine),'-readencoding=Shift_JIS'],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,35)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    ok='STORY_INPUT_PASS' in log and 'STORY_INPUT_FAIL' not in log
    blocked='STORY_INPUT_FAIL story input: frame_input_independent_of_opacity' in log
    report=dict(ok=ok,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),actual_packaged_story=True,
        native_hit_target_down_up_dispatch=True,direct_advance_calls=False,
        frame_block_regression_reproduced=blocked,android_device_verified=False,physical_touch_dispatch_verified=False,
        assertions=[l for l in log.splitlines() if 'STORY_INPUT_CHECK' in l or 'STORY_INPUT_PASS' in l])
    name='negative-result.json' if args.expect_blocked else 'result.json'
    (WORK/name).write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    passed=blocked if args.expect_blocked else ok
    print(json.dumps(dict(ok=ok,expected_block_reproduced=blocked,apk_sha256=report['apk_sha256']),indent=2))
    if not passed:print(log[-5000:]);raise SystemExit(1)


if __name__=='__main__':main()
