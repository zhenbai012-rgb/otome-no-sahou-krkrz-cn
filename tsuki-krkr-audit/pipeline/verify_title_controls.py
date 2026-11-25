"""Differential title control test against original executable machine code."""
import argparse,hashlib,json,re,shutil,subprocess,uuid,zipfile
from pathlib import Path
from original_ab18_clock import NativeClock,packed_motions,EXE,ENTRY
from qlie_templates import virtual_file
from qlie_abdata import read_image_members13
from qlie_animation import parse_animation
from build_qlie_effect_assets import tjs
from xp3_reader import XP3Reader
from host_process import write_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/title-control-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.21-probe/TsukiOtome-Android-Probe-0.1.21-probe-debug.apk')

def main():
    p=argparse.ArgumentParser();p.add_argument('--apk',action='store_true');p.add_argument('--expect-old',action='store_true');args=p.parse_args()
    apk=None;sha=None
    if args.apk or args.expect_old:
        apk=OLD if args.expect_old else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
        sha=hashlib.sha256(apk.read_bytes()).hexdigest()
        with zipfile.ZipFile(apk) as z:xp3=XP3Reader(z.read('assets/data.xp3'))
        module=xp3.read('system/qlie_abmp.ks').decode('utf-16')
    else:module=(ROOT/'krkr/system/qlie_abmp.ks').read_text(encoding='utf8')
    files={'system/qlie_abmp_data.tjs':b'global.QABMPData=%[];'}
    files['abmp.tjs']=re.search(r'\[iscript\](.*?)\[endscript\]',module,re.S)[1].encode('utf8')
    seen=set();jobs=[]
    def collect(raw,label):
        identity=hashlib.sha256(raw).hexdigest()
        if identity in seen:return
        seen.add(identity);parsed=parse_animation(raw)
        for mi,m in enumerate(packed_motions(raw)):
            native=NativeClock(m['tracks']);expected=[]
            for step in range(0,26001,32):
                expected.append(native.advance(0 if step==0 else 32))
            jobs.append(dict(name=label+':'+str(mi),motion=parsed['motions'][mi],states=expected,step=32,flags=[],targets=[]))
        for member in read_image_members13(raw):
            if member['data'].startswith(b'abmp'):collect(member['data'],label+'/'+member['name'])
    for rel in ['script/title/back.b','script/title/new.b','script/title/button.b','script/logo/logo.b']:
        collect(virtual_file(rel).read_bytes(),rel)
    # A real button key with a conditional flag / indirect target exercises the
    # ABI fields independently; production containers are never rewritten.
    raw=virtual_file('script/title/button.b').read_bytes();motion=packed_motions(raw)[0];parsed=parse_animation(raw)['motions'][0]
    import copy,struct
    tracks=copy.deepcopy(motion['tracks']);candidate=copy.deepcopy(parsed)
    for i,t in enumerate(tracks):
        for j,k in enumerate(t['keys']):
            if k[52]!=1:continue
            b=bytearray(k);struct.pack_into('<hh',b,139,1,2);t['keys'][j]=bytes(b)
            candidate['layers'][i]['frames'][j][54:56]=[1,2]
    for flag in [False,True]:
        native=NativeClock(tracks,flags={1:flag},targets={2:1});expected=[]
        for step in range(0,4201,32):expected.append(native.advance(0 if step==0 else 32))
        jobs.append(dict(name='native_flag_and_target_'+str(flag),motion=candidate,states=expected,step=32,flags=[False,flag],targets=[255,255,1]))
    oracle=NativeClock([]);normalizers=[dict(end=end,first=first,time=t,want=oracle.normalize(end,first,t)) for end,first in [(1000,0),(1000,200),(0,0)] for t in [-10,0,16,999,1000,2000,3200,4200]]
    common=oracle.common_pair()
    source=json.loads((ROOT/'build/fidelity/abmp-source.json').read_text(encoding='utf8'))['bundles']['d431a6a17af0cb34e99e8702']['motions'][0]['layers']
    startup=r'''
System.exceptionHandler=function(e){Debug.message("TITLE_CONTROL_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};
global.kag=new Window();global.kag.visible=false;var base=new Layer(kag,null);base.setImageSize(1280,720);base.visible=true;global.kag.fore=%[base:base];
Scripts.execStorage("abmp.tjs");var jobs=__JOBS__,states=0;
for(var j=0;j<jobs.count;j++){
 var job=jobs[j],owner=%[clocks:%[],flags:job.flags,targets:job.targets];
 for(var i=0;i<job.states.count;i++){
  var c=global.QABMP.clockStep(owner,"oracle",job.motion,i*job.step,[],[1280,720]);
  for(var k=0;k<c.tracks.count;k++){__NEGATIVE_FILTER__if(global.Math.abs(c.tracks[k].time-job.states[i][k])>0.001)throw job.name+" sample="+i+" track="+k+" port="+c.tracks[k].time+" original="+job.states[i][k];states++;}
 }
 Debug.message("TITLE_CONTROL_CHECK "+job.name);
}
var n=__NORMALIZERS__;for(var i=0;i<n.count;i++){var j=n[i];if(global.QABMP.normalizeTime(%[depth:j.end,extra:[j.first,1]],j.time)!=j.want)throw "original time normalization "+i;}
var common=__COMMON__,c=global.QABMP.sample(__SHIFT__,8000,[],[1280,720],[]),s=global.QABMP.sample(__PARTICLE__,8000,[],[1280,720],[]);global.QABMP.combine(s,c);
for(var i=0;i<8;i++)if(s["v"+(107+i)]!=common.params[i])throw "original common particle slot "+i;
if(s.v13!=common.seek[0] || s.v14!=common.seek[1])throw "original common two seek values";
Debug.message("TITLE_CONTROL_CHECK native_normalizer_and_common_stack");
if(WaveSoundBuffer.globalVolume!=0)throw "not muted";Debug.message("TITLE_CONTROL_PASS states="+states);System.exit();
'''.replace('__JOBS__',tjs(jobs)).replace('__NORMALIZERS__',tjs(normalizers)).replace('__COMMON__',tjs(common)).replace('__SHIFT__',tjs(source[7])).replace('__PARTICLE__',tjs(source[8])).replace('__NEGATIVE_FILTER__','if(job.name=="script/title/back.b:0" && k==0)continue;' if args.expect_old else '')
    files['startup.tjs']=startup.encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();exe=run/'control.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,40)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');ok='TITLE_CONTROL_PASS' in log and 'TITLE_CONTROL_FAIL' not in log
    result=dict(ok=ok,jobs=len(jobs),oracle='Original executable function '+hex(ENTRY),oracle_exe_sha256=hashlib.sha256(EXE.read_bytes()).hexdigest(),run=str(run),staged=not args.apk,apk_sha256=sha,host_audio_muted=True,android_device_verified=False)
    if args.expect_old:
        result['expected_rejection_passed']=not ok and 'TITLE_CONTROL_FAIL script/title/back.b:0' in log
        target='negative-result.json';passed=result['expected_rejection_passed']
    else:target='result.json' if args.apk else 'staged-result.json';passed=ok
    (WORK/target).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2));print(log[-2500:]);assert passed

if __name__=='__main__':main()
