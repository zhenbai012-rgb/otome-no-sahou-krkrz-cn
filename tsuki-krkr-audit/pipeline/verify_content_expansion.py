"""Native traversal of just the added batch, source BG samples and saved text."""
import argparse,hashlib,io,json,re,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from actor_contract import read
from build_qlie_effect_assets import tjs
from convert_s3 import load_assets,resolve
from host_process import wait_engine,write_test_xp3
from portable_scripts import encode_unicode_scripts
from stage_android_probe import CONTENT_SCOPE,END_BOUNDARY
from verify_menu_style import rgba
from verify_packaged_host import desktop_payload
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/content-expansion-contract')


def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');a=p.parse_args()
    baseline=json.loads((ROOT/'workflow/content-baseline-0.1.25.json').read_text(encoding='utf8'))
    apk=Path(baseline['apk']) if a.staged else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
    files,_=desktop_payload(apk)
    if a.staged:
        from staged_payload import overlay
        overlay(files)
    def text(n):return files[n].decode('utf-16') if files[n].startswith(b'\xff\xfe') else files[n].decode('utf8')
    chapters=CONTENT_SCOPE['added_chapters'];units=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf8'))
    keys=[n.removeprefix('scenario/').removesuffix('.ks') for n in chapters]
    expected=dict(files=keys,chapters=chapters,counts={n:len(units[n]) for n in keys},backgrounds={})
    for n,key in zip(chapters,keys):
        source=read(ROOT/'scenario_cn'/(key+'.s'))
        bg=re.search(r'^\^bg01,file:(bg/BG\d+\w*)',source,re.M)[1]
        storage,found=resolve(load_assets(),'img',bg);assert found,bg;expected['backgrounds'][key]=storage
        script=text(n).replace('\r\n','\n')
        # This isolated archive accelerates waits but retains every native [p],
        # actual text renderer, graphic command, voice load and chapter jump.
        script=re.sub(r'\[wait\s+[^\]]*\]','[wait time=1 canskip=false]',script)
        script=re.sub(r'QFx.finishScene\(("[^"]+"), \d+,',r'QFx.finishScene(\1, 1,',script)
        script=script.replace('*MAIN\n','*MAIN\n[iscript]\nglobal.EX.sections.push('+json.dumps(n,ensure_ascii=False)+');\n[endscript]\n',1)
        files[n]=script.encode('utf8')
    previous=CONTENT_SCOPE['chapters'][CONTENT_SCOPE['chapters'].index(chapters[0])-1]
    prev_key=previous.removeprefix('scenario/').removesuffix('.ks');last=len(units[prev_key])-1
    tail=text(previous);start=tail.index("[eval exp='global.QReader.unit("+json.dumps(prev_key,ensure_ascii=False)+', '+str(last)+")']")
    files[previous]=('*MAIN\n'+re.sub(r'\[wait\s+[^\]]*\]','[wait time=1 canskip=false]',tail[start:])).encode('utf8')
    first=text('scenario/first.ks');original='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]'
    assert first.count(original)==1
    files['scenario/first.ks']=first.replace(original,'[call storage="'+previous+'" target="*MAIN"]').encode('utf8')
    files[END_BOUNDARY]=b'*MAIN\n[eval exp="global.EX.ended=true;global.QScenes.complete();global.QTitle.open(false);"]\n[s]\n'
    files['AfterInit.tjs']=('global.EXExpected='+tjs(expected)+';\n'+(ROOT/'android/probe/content_expansion_fixture.tjs').read_text(encoding='utf8')).encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'content-expansion.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    def launch(restart):
        output=run/('restart.txt' if restart else 'traverse.txt')
        with output.open('wb') as out:
            proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data),'-expansion-restart='+str(int(restart))],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
            try:wait_engine(proc,155 if not restart else 35)
            except subprocess.TimeoutExpired:proc.terminate();proc.wait()
        return output.read_bytes().decode('cp932',errors='replace')
    log=launch(False);assert 'EXPANSION_PASS' in log and 'EXPANSION_FAIL' not in log,log[-7000:]
    restart=launch(True);assert 'EXPANSION_RESTART_PASS' in restart and 'EXPANSION_FAIL' not in restart,restart[-5000:]
    checks={};differences={}
    for key in keys:
        name=key.split('/')[1];got=rgba(data/(name+'-base.bmp'))
        original=Image.open(io.BytesIO(files[expected['backgrounds'][key]])).convert('RGBA')
        reference=Image.new('RGBA',(1280,720),(0,0,0,255));reference.alpha_composite(original,(int((1280-original.width)/2),int((720-original.height)/2)))
        error=max(v[1] for v in ImageChops.difference(got,reference).getextrema());differences[name]=error;checks[name+'_source_centered_background']=error<=2
        checks[name+'_background_not_occluded_by_empty_layers']=max(v[1] for v in ImageChops.difference(rgba(data/(name+'-shown.bmp')),rgba(data/(name+'-without-empty.bmp'))).getextrema())==0
    for kind in ('text','background','actor1','actor2'):
        before=rgba(data/f'before-{kind}.bmp')
        for phase in ('loaded','restart'):
            got=rgba(data/f'{phase}-{kind}.bmp');checks[f'{phase}_{kind}_matches_saved']=before.size==got.size and max(v[1] for v in ImageChops.difference(before,got).getextrema())==0
    checks['no_missing_reader_units']='QLIE_READER_UNIT_MISSING' not in log
    checks['no_text_integrity_failure']='text_integrity_failed' not in log
    result=dict(ok=all(checks.values()),checks=checks,background_max_channel_differences=differences,new_units=sum(expected['counts'].values()),source_chapters=chapters,
                pointer_and_source_assertions=log.count('EXPANSION_CHECK')+restart.count('EXPANSION_CHECK'),run=str(run),
                baseline_last_unit_entry_only=True,test_only_wait_acceleration=True,host_audio_muted=True,
                staged=a.staged,apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),android_device_verified=False,complete_fidelity_verified=False)
    (WORK/('staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2));assert result['ok']

if __name__=='__main__':main()
