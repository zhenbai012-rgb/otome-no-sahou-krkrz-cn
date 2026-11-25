"""Host-side storage temp/copy/delete rollback check (Android backend not claimed)."""
import json,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
from build_host_storage import build
WORK=Path('D:/Dev/TsukiAndroid/storage-selftest-contract')


def main():
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    files['scenario/first.ks']=files['scenario/first.ks'].decode('utf16').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[s]').encode('utf8')
    files['AfterInit.tjs']=(ROOT/'android/probe/storage_selftest_fixture.tjs').read_bytes()
    files['host_storage.tjs']=(ROOT/'pipeline/host_storage.tjs').read_bytes()
    encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'storage.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');build(run/'plugin')
    write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,60)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    checks=[l.split('STORAGE_TEST_CHECK ',1)[1] for l in log.splitlines() if 'STORAGE_TEST_CHECK ' in l]
    ok='STORAGE_TEST_PASS' in log and 'STORAGE_TEST_FAIL' not in log
    self_test=[l for l in log.splitlines() if 'SAVE_OP_DIAG' in l and 'storageSelfTest' in l]
    result=dict(ok=ok,checks=checks,check_count=len(checks),storage_self_test=self_test,run=str(run),host_audio_muted=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print(log[-3500:]);print('Result:',ok,'checks:',len(checks));assert ok


if __name__=='__main__':main()