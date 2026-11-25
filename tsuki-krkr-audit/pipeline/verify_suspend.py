"""Two-process suspend/resume check (host/Windows, silent)."""
import json,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
WORK=Path('D:/Dev/TsukiAndroid/suspend-contract')


def make_files(fixture):
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    first=files['scenario/first.ks'].decode('utf16')
    call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]'
    assert first.count(call)==1
    files['scenario/first.ks']=first.replace(call,'[s]').encode('utf8')
    files['AfterInit.tjs']=(ROOT/'android/probe'/fixture).read_bytes()
    encode_unicode_scripts(files)
    return files


def run(name,fixture,data):
    run=WORK/name;run.mkdir(parents=True,exist_ok=True)
    exe=run/'suspend.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe)
    if not (run/'plugin').exists():shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_split_test_xp3(run/'data.xp3',make_files(fixture))
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,60)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    return (run/'stdout.txt').read_bytes().decode('cp932',errors='replace')


def main():
    WORK.mkdir(exist_ok=True);tag=uuid.uuid4().hex;data=WORK/tag;data.mkdir()
    one=run(tag+'-exit','suspend_exit_fixture.tjs',data)
    ok=('SUSPEND_EXIT_AT 本編/c02_03a:2' in one) and (data/'SystemSuspend.svd').is_file()
    two=run(tag+'-resume','suspend_resume_fixture.tjs',data) if ok else ''
    ok=ok and 'SUSPEND_RESUME_OK 本編/c02_03a:2' in two and 'SX_PASS' in two
    result=dict(ok=ok,exit_log=one[-1500:],resume_log=two[-1500:],suspend_file=(data/'SystemSuspend.svd').is_file(),run=str(data),host_audio_muted=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print(one[-1200:]);print(two[-1200:]);print('Result:',ok);assert ok


if __name__=='__main__':main()