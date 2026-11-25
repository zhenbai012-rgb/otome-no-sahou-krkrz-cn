"""Wait for the loaded conductor to settle; compare real text pixels and advance."""
from host_process import wait_engine
import argparse
import hashlib
import json
import re
from pathlib import Path
import shutil
import subprocess
import uuid
from PIL import Image,ImageChops
from portable_scripts import encode_unicode_scripts
from host_process import write_test_xp3 as write_xp3
from stage_android_probe import scoped_reader_files,CHAPTERS
from verify_packaged_host import desktop_payload

ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/read-resume-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.13-probe/TsukiOtome-Android-Probe-0.1.13-probe-debug.apk')


def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--apk',type=Path);p.add_argument('--expect-rewind',action='store_true');p.add_argument('--legacy',action='store_true');a=p.parse_args()
    apk=a.apk or Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf-8'))['apk'])
    def payload(path,staged=False):
        files,_=desktop_payload(path)
        if staged:
            from staged_payload import overlay
            overlay(files)
            for n in ['system/qlie_reader.ks','system/qlie_save_state.ks','system/saveload.ks',*CHAPTERS]:files[n]=(ROOT/'runtime/run/data'/n).read_bytes()
            files.update(scoped_reader_files())
        files['AfterInit.tjs']=(ROOT/'android/probe/read_resume_fixture.tjs').read_bytes();encode_unicode_scripts(files);return files
    files=payload(apk,a.staged)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'read-resume.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    def launch(mode):
        out=run/(mode+'.txt')
        with out.open('wb') as output:
            proc=subprocess.Popen([str(exe),'-datapath='+str(data),'-readencoding=Shift_JIS','-resume-mode='+mode],cwd=run,stdout=output,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
            try:wait_engine(proc,55)
            except subprocess.TimeoutExpired:proc.terminate();proc.wait()
        return out.read_bytes().decode('cp932',errors='replace')
    if a.legacy:
        write_xp3(run/'data.xp3',payload(OLD));writer=launch('legacy-write');assert 'READ_RESUME_LEGACY_WRITTEN' in writer,writer[-4000:]
        write_xp3(run/'data.xp3',files);log=launch('legacy-read');assert 'READ_RESUME_RESTART_PASS' in log and 'READ_RESUME_FAIL' not in log,log[-6500:]
        log=writer+'\n'+log
    else:
        write_xp3(run/'data.xp3',files);log=launch('write')
        if a.expect_rewind:
            result=dict(expected_rejection_passed='READ_RESUME_FAIL restored_wait_not_rewound' in log,run=str(run),apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest())
            (WORK/'negative-result.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result));assert result['expected_rejection_passed'],log[-5000:];return
        assert 'READ_RESUME_WRITE_PASS' in log and 'READ_RESUME_FAIL' not in log,log[-6500:]
        restart=launch('restart');assert 'READ_RESUME_RESTART_PASS' in restart and 'READ_RESUME_FAIL' not in restart,restart[-6500:];log+=restart
    checks={}
    for kind in ('text','background','actor'):
        with Image.open(data/f'resume-before-{kind}.bmp') as before,Image.open(data/f'resume-loaded-{kind}.bmp') as after:
            checks[kind+'_pixels_identical']=before.size==after.size and all(v==(0,0) for v in ImageChops.difference(before.convert('RGBA'),after.convert('RGBA')).getextrema())
    matrices=re.findall(r'READ_RESUME_GEOMETRY resume-(before|loaded) ([^\r\n]+)',log)
    checks['actor_geometry_identical']=bool(matrices) and len({v for k,v in matrices})==1
    result=dict(ok=all(checks.values()),legacy_0113_save=a.legacy,visible_text_pixels_identical=checks['text_pixels_identical'],pixel_checks=checks,
                delayed_conductor_and_next_click=True,checks=log.count('READ_RESUME_CHECK'),run=str(run),
                staged=a.staged,apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),android_device_verified=False)
    (WORK/(('legacy-' if a.legacy else '')+('staged-result.json' if a.staged else 'result.json'))).write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));assert result['ok']


if __name__=='__main__':main()
