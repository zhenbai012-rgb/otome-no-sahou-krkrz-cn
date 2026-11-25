"""Source-backed save/copy/delete, real pointer dispatch, raw file and restart checks."""
from host_process import wait_engine
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import uuid
from build_host_storage import build
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3 as write_xp3
from stage_android_probe import scoped_reader_files,CHAPTERS
from verify_packaged_host import desktop_payload

ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/save-operation-contract')


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--staged',action='store_true');parser.add_argument('--apk',type=Path);parser.add_argument('--expect-missing',action='store_true');args=parser.parse_args()
    validation=json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf-8'))
    apk=args.apk or Path(validation['apk'])
    files,raw=desktop_payload(apk)
    if args.staged:
        from staged_payload import overlay
        overlay(files)
        assert (ROOT/'runtime/run/data/system/qlie_reader.ks').read_bytes()==(ROOT/'krkr/system/qlie_reader.ks').read_bytes(),'Stage the current reader before testing'
        for name in ['system/saveload.ks','system/sysbuttons.ks','system/qlie_reader.ks','system/qlie_save_state.ks',*CHAPTERS]:
            files[name]=(ROOT/'runtime/run/data'/name).read_bytes()
        files.update(scoped_reader_files())
        for path in (ROOT/'runtime/run/data/image/qreader').glob('*.png'):files['image/qreader/'+path.name]=path.read_bytes()
        for name in ['sl_cap_copysrc.png','sl_cap_copydest.png']:files['image/'+name]=(ROOT/'runtime/run/data/image'/name).read_bytes()
    files['AfterInit.tjs']=(ROOT/'android/probe/save_operation_fixture.tjs').read_bytes()
    files['host_storage.tjs']=(ROOT/'pipeline/host_storage.tjs').read_bytes();encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    engine=run/'save-operation.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');build(run/'plugin')
    write_xp3(run/'data.xp3',files)
    def launch(restart):
        output=run/('restart.txt' if restart else 'write.txt')
        with output.open('wb') as out:
            p=subprocess.Popen([str(engine),'-readencoding=Shift_JIS','-datapath='+str(data),'-save-op-restart='+str(int(restart))],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
            try:wait_engine(p,40)
            except subprocess.TimeoutExpired:p.terminate();p.wait()
        return output.read_bytes().decode('cp932',errors='replace')
    log=launch(False)
    if args.expect_missing:
        ok='SAVE_OP_FAIL copy_handler_present' in log
        result=dict(expected_rejection_passed=ok,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run))
        (WORK/'negative-result.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result));assert ok,log[-3000:];return
    assert 'SAVE_OP_WRITE_PASS' in log and 'SAVE_OP_FAIL' not in log,log[-6500:]
    checks={}
    for name,first,second in [
        ('cancel_save_keeps_exact_file','source-initial.kdt','after-save-no.kdt'),
        ('cancel_copy_keeps_exact_destination','source-initial.kdt','after-copy-no.kdt'),
        ('copy_failure_restores_exact_bookmark','source-initial.kdt','after-copy-failure.kdt'),
        ('copy_failure_restores_exact_thumbnail','initial-thumb.bmp','after-copy-failure.bmp'),
        ('copy_keeps_exact_bookmark_bytes','source-updated.kdt','data1.kdt'),
        ('cross_page_copy_keeps_exact_bookmark_bytes','source-initial.kdt','data10.kdt'),
        ('copy_keeps_exact_thumbnail_bytes','updated-thumb.bmp','tsuki-sl1.bmp'),
        ('cross_page_thumbnail_is_original','initial-thumb.bmp','tsuki-sl10.bmp')]:checks[name]=(data/first).read_bytes()==(data/second).read_bytes()
    checks['physical_files_deleted']=not (data/'data0.kdt').exists() and not (data/'tsuki-sl0.bmp').exists()
    checks['copy_backup_files_cleaned']=not list(data.glob('*.tsuki-copy-backup'))
    restart=launch(True);checks['second_process_load']= 'SAVE_OP_RESTART_PASS' in restart and 'SAVE_OP_FAIL' not in restart
    result=dict(ok=all(checks.values()),checks=checks,pointer_assertions=log.count('SAVE_OP_CHECK')+restart.count('SAVE_OP_CHECK'),
                staged=args.staged,apk_sha256=None if args.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run),
                desktop_storage_adapter='Win32 copy/delete only; no save-operation logic replaced',android_device_verified=False)
    (WORK/('staged-result.json' if args.staged else 'result.json')).write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));assert result['ok'],restart[-5000:]


if __name__=='__main__':main()
