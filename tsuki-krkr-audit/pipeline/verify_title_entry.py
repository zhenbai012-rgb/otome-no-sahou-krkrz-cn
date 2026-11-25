"""Natural logo->title, original projection oracle and presented 30fps cadence."""
import argparse,hashlib,json,math,re,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from verify_packaged_host import desktop_payload
from staged_payload import overlay
from host_process import write_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
from build_qlie_effect_assets import tjs
from original_ab18_clock import NativeClock
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/title-entry-contract')

def main():
    p=argparse.ArgumentParser();p.add_argument('--apk',action='store_true');args=p.parse_args()
    apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk']);files,_=desktop_payload(apk)
    if not args.apk:overlay(files)
    files['startup.tjs']=files['startup.tjs'].decode('utf-16').replace('global.TsukiSkipTitle=true;','global.TsukiSkipTitle=false;').encode('utf8')
    oracle=NativeClock([]);cases=[]
    for z in [-700,-350,0,200,600]:
        for tilt in [0,0.15]:
            mat=[1,0,0,0,1,0,tilt,-tilt,1,130,110,z];w,h=79,66
            points=[(mat[0]*u+mat[1]*v+mat[9],mat[3]*u+mat[4]*v+mat[10],mat[6]*u+mat[7]*v+mat[11]) for u,v in [(0,0),(w,0),(w,h),(0,h)]]
            cases.append(dict(mat=mat,w=w,h=h,xy=oracle.project(points)))
    fixture=(ROOT/'android/probe/title_entry_fixture.tjs').read_text(encoding='utf8').replace('__PROJECTION_CASES__',tjs(cases))
    files['AfterInit.tjs']=fixture.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'entry.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(run/'userdata')],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,48)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    checks={l:True for l in re.findall(r'TITLE_ENTRY_CHECK ([^\r\n]+)',log)}
    metric=re.search(r'TITLE_ENTRY_METRIC (\d+) (\d+) (\d+) (\d+) (\d+)',log)
    metrics={}
    if metric:
        frames,duration,p95,maximum,cost=map(int,metric.groups());metrics=dict(frames=frames,duration_ms=duration,present_fps=frames*1000/duration,p95_gap_ms=p95,max_gap_ms=maximum,max_draw_ms=cost)
        checks['host_presented_29_to_31_fps']=29<=metrics['present_fps']<=31
        checks['host_p95_gap_no_catchup_stutter']=p95<=50 and maximum<100
    for a,b in [('entry-0','entry-500'),('entry-500','entry-1500'),('entry-1500','entry-3500'),('entry-3500','entry-5200')]:
        pa,pb=run/(a+'.bmp'),run/(b+'.bmp')
        if pa.exists() and pb.exists():checks['composite_changes_'+a+'_'+b]=max(e[1] for e in ImageChops.difference(Image.open(pa).convert('RGBA'),Image.open(pb).convert('RGBA')).getextrema())>0
    result=dict(ok='TITLE_ENTRY_PASS' in log and 'TITLE_ENTRY_FAIL' not in log and bool(metrics) and all(checks.values()),checks=checks,metrics=metrics,run=str(run),staged=not args.apk,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest() if args.apk else None,host_audio_muted=True,android_device_verified=False,projection_oracle='Original executable 4DC4F0, ten 4-vertex cases')
    (WORK/('result.json' if args.apk else 'staged-result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    if not result['ok']:print(log[-5200:]);raise SystemExit(1)
if __name__=='__main__':main()
