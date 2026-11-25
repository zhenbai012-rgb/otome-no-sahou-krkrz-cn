"""Host check: checkpoint boundaries must not complete on title/reentry."""
import json,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
WORK=Path('D:/Dev/TsukiAndroid/scene-seen-contract')


def main():
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    files['AfterInit.tjs']=(ROOT/'android/probe/scene_seen_fixture.tjs').read_bytes()
    encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'scene.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,60)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    checks=[l.split('SCENE_SEEN_CHECK ',1)[1] for l in log.splitlines() if 'SCENE_SEEN_CHECK ' in l]
    ok='SCENE_SEEN_PASS' in log and 'SCENE_SEEN_FAIL' not in log
    result=dict(ok=ok,checks=checks,check_count=len(checks),run=str(run),host_audio_muted=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print(log[-3000:]);print('Result:',ok,'checks:',len(checks));assert ok


if __name__=='__main__':main()