"""Cross-chapter actor/face carry check on the real c02_02a -> c02_03a flow."""
import argparse,json,shutil,subprocess,uuid
from pathlib import Path

from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts

WORK=Path('D:/Dev/TsukiAndroid/chapter-carry-contract')
FIXTURE=ROOT/'android/probe/chapter_carry_fixture.tjs'


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--package',action='store_true');args=parser.parse_args()
    if args.package:
        from full_payload import packaged_host
        files=packaged_host(prelude='global.TsukiSkipTitle=true;\n')
    else:
        files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    first=files['scenario/first.ks'].decode('utf16')
    call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]'
    assert first.count(call)==1
    files['scenario/first.ks']=first.replace(call,'[s]').encode('utf8')
    files['AfterInit.tjs']=FIXTURE.read_text(encoding='utf8').encode('utf8')
    encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'chapter-carry.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe)
    shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,
                              stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,180)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    checks=[line.split('CC_CHECK ',1)[1] for line in log.splitlines() if 'CC_CHECK ' in line]
    ok='CC_PASS' in log and 'CC_FAIL' not in log
    result=dict(ok=ok,checks=checks,check_count=len(checks),run=str(run),
                source_actual_delivered_patch=args.package,
                covers=['c02_02a:80','footer','c02_03a:0','c02_03a:81','c02_03a:86','c02_03a:87','c02_03a:131','c02_03a:135','save/load','log return','ABMP hide/release'],
                no_qtitle_clear_story=True,host_audio_muted=True,
                old_bad_saves_migrated=False,android_device_verified=False)
    path=WORK/('packaged-result.json' if args.package else 'result.json')
    path.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print(log[-5000:]);print('Result:',ok,'checks:',len(checks),'->',path)
    assert ok


if __name__=='__main__':
    main()