"""Host check for slot index copy/soft-delete independent of file copy/delete."""
import json,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
WORK=Path('D:/Dev/TsukiAndroid/qslots-contract')


def main():
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    first=files['scenario/first.ks'].decode('utf16').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[s]')
    first=first.replace('[eval exp="global.QTitle.open(true)"]','[s]')
    files['scenario/first.ks']=first.encode('utf8')
    files['AfterInit.tjs']=(ROOT/'android/probe/qslots_fixture.tjs').read_bytes()
    encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'qslots.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,40)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    checks=[l.split('QSLOTS_TEST_CHECK ',1)[1] for l in log.splitlines() if 'QSLOTS_TEST_CHECK ' in l]
    ok='QSLOTS_TEST_PASS' in log and 'QSLOTS_TEST_FAIL' not in log
    result=dict(ok=ok,checks=checks,check_count=len(checks),run=str(run),host_audio_muted=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print(log[-3000:]);print('Result:',ok,'checks:',len(checks));assert ok


if __name__=='__main__':main()