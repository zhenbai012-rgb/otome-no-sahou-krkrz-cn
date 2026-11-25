"""Native menu hits and original title timeline from staged or actual APK data."""
import argparse,hashlib,json,shutil,subprocess,uuid
from pathlib import Path
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3,wait_engine
from verify_packaged_host import desktop_payload
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/title-contract')

def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');a=p.parse_args()
    apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
    if not apk.is_file():apk=Path(json.loads((ROOT/'STATE.json').read_text(encoding='utf8'))['android_probe']['apk'])
    files,_=desktop_payload(apk)
    if a.staged:
        from staged_payload import overlay
        overlay(files)
    files['AfterInit.tjs']=(ROOT/'android/probe/title_fixture.tjs').read_bytes();encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'title.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(run/'userdata')],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,55)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    result=dict(ok='TITLE_PASS' in log and 'TITLE_FAIL' not in log,staged=a.staged,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run),checks=[l for l in log.splitlines() if 'TITLE_CHECK' in l],android_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    if not result['ok']:print(log[-6000:]);raise SystemExit(1)

if __name__=='__main__':main()
