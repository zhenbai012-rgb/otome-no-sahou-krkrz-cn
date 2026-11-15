"""Original animation containers: actual native hits, middle pixels and waits."""
from host_process import wait_engine
import argparse,hashlib,json,shutil,subprocess,uuid,math,struct
from pathlib import Path
from PIL import Image,ImageChops
from verify_packaged_host import desktop_payload
from stage_android_probe import write_xp3
from portable_scripts import encode_unicode_scripts
from staged_payload import overlay
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/ui-transition-contract')
def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--apk',type=Path);p.add_argument('--expect-missing',action='store_true');a=p.parse_args()
    apk=a.apk or Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text())['apk'])
    files,_=desktop_payload(apk)
    if a.staged:overlay(files)
    files['AfterInit.tjs']=(ROOT/'android/probe/ui_transition_fixture.tjs').read_bytes();encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'ui-transition.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    write_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,50)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if a.expect_missing:
        result=dict(expected_rejection_passed='UI_TRANSITION_FAIL source_transition_runtime_present' in log,run=str(run),apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest())
        (WORK/'negative-result.json').write_text(json.dumps(result,indent=2));print(result);assert result['expected_rejection_passed'],log[-4000:];return
    assert 'UI_TRANSITION_PASS' in log and 'UI_TRANSITION_FAIL' not in log,log[-6500:]
    checks={}
    with Image.open(data/'shutter-old.bmp') as old,Image.open(data/'shutter-mid.bmp') as mid:
        old=old.convert('RGBA');mid=mid.convert('RGBA');dy=360*(0.5**2.4)
        errors=[]
        for x in range(120,1120,80):
            for y in [80,160,240,480,560,640]:
                z=y+dy if y<280 else y-dy;f=z-math.floor(z)
                expect=[round(u*(1-f)+v*f) for u,v in zip(old.getpixel((x,math.floor(z)))[:3],old.getpixel((x,math.ceil(z)))[:3])]
                errors.extend(abs(v-w) for v,w in zip(mid.getpixel((x,y))[:3],expect))
        checks['shutter_two_source_crops']=max(errors)<=4
        # Pillow's BI_RGB decoder discards alpha; inspect the serialized channel.
        raw=(data/'shutter-mid.bmp').read_bytes();offset=struct.unpack_from('<I',raw,10)[0]
        checks['shutter_transparent_middle']=all(raw[offset+((720-1-360)*1280+x)*4+3]==0 for x in range(0,1280,16))
        checks['shutter_source_region_opaque']=all(raw[offset+((720-1-y)*1280+x)*4+3]==255 for x in range(16,1260,16) for y in [80,160,240,480,560,640])
    with Image.open(data/'load-before-text.bmp') as before,Image.open(data/'load-after-text.bmp') as after:
        checks['restored_body_pixels_exact']=before.size==after.size and all(v==(0,0) for v in ImageChops.difference(before.convert('RGBA'),after.convert('RGBA')).getextrema())
    for n in ['save-enter','save-leave','config-enter','config-leave','log-enter','log-leave','read-restore']:
        with Image.open(data/(n+'-start.bmp')) as start,Image.open(data/(n+'-mid.bmp')) as mid:
            checks[n+'_intermediate_pixels_differ']=any(v!=(0,0) for v in ImageChops.difference(start.convert('RGBA'),mid.convert('RGBA')).getextrema())
        with Image.open(data/(n+'-old.bmp')) as old,Image.open(data/(n+'-start.bmp')) as start:
            checks[n+'_start_preserves_source_brightness']=max(v[1] for v in ImageChops.difference(old.convert('RGB'),start.convert('RGB')).getextrema())<=4
    result=dict(ok=all(checks.values()),checks=checks,assertions=[s for s in log.splitlines() if 'UI_TRANSITION_CHECK' in s],run=str(run),staged=a.staged,apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),android_device_verified=False)
    (WORK/('staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n');print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']
if __name__=='__main__':main()
