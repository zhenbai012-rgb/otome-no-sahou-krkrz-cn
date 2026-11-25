"""Scoped original-include conversion + native frame/state/audio verification."""
import argparse,hashlib,json,re,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from convert_s3 import Converter,load_assets,scenario_lines,decode_script
from cleanup_contract import ALIASES
from build_qlie_effect_assets import tjs
from verify_packaged_host import desktop_payload
from staged_payload import overlay
from portable_scripts import encode_unicode_scripts
from host_process import wait_engine,write_test_xp3
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/cleanup-contract')

def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');a=p.parse_args()
    validation=json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf-8'))
    apk=Path(validation['apk'])
    if a.staged and not apk.is_file():apk=Path(json.loads((ROOT/'STATE.json').read_text(encoding='utf-8'))['android_probe']['apk'])
    files,_=desktop_payload(apk)
    if a.staged:overlay(files)
    data=json.loads((ROOT/'build/fidelity/cleanup-source.json').read_text(encoding='utf-8'))
    chapters='\n'.join((v.decode('utf-16') if v.startswith(b'\xff\xfe') else v.decode('utf-8')) for k,v in files.items() if k.startswith('scenario/') and k.endswith('.ks') and '/本編/' in k)
    music=re.search(r'\[playbgm storage="([^"]+)"',chapters)[1]
    voice=re.search(r'QReader.playVoice\("([^"]+)"\)',chapters)[1]
    bg='data2/画像/ev/zzz07a.png'
    assert bg in files and music in files and voice in files
    script=['*MAIN']
    for flavor in ('avg','avg2'):
        c=Converter({},{});c.flavor=flavor
        script.append("[eval exp='global.CUT.setup("+json.dumps(flavor)+")']")
        for name in ALIASES.values():
            out=[];alias=next(k for k,v in ALIASES.items() if v==name)
            c.convert_lines('^include,'+alias+('\n^sentence,fade:cut' if name==list(ALIASES.values())[0] else '')+'\n\n',out,'cleanup_test')
            script.extend(out)
            if name==list(ALIASES.values())[0]:
                script+=['[eval exp="global.CUT.hidden()"]','[wait time=180 canskip=false]','[eval exp="global.CUT.midAudio()"]',
                         '[wait time=1050 canskip=false]','[eval exp="global.CUT.audioEnd()"]']
            else:script+=['[eval exp="global.CUT.cleaned()"]','[wait time=240 canskip=false]','[eval exp="global.CUT.finished()"]']
    script+=['[eval exp=\'global.Debug.message("CLEANUP_PASS checks="+global.CUT.checks);global.System.exit()\']','[s]']
    files['scenario/cleanup_test.ks']='\n'.join(script).encode('utf-8')
    first=files['scenario/first.ks'];first=first.decode('utf-16') if first.startswith(b'\xff\xfe') else first.decode('utf-8')
    first=first.replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/cleanup_test.ks" target="*MAIN"]')
    assert 'scenario/cleanup_test.ks' in first
    files['scenario/first.ks']=first.encode('utf-8')
    files['AfterInit.tjs']=('global.CUTAssets='+tjs(dict(bg=bg,music=music,voice=voice))+';\n'+(ROOT/'android/probe/cleanup_fixture.tjs').read_text(encoding='utf-8')).encode('utf-8')
    encode_unicode_scripts(files);WORK.mkdir(parents=True,exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();user=run/'userdata';user.mkdir()
    exe=run/'cleanup.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(user)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,30)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');assert 'CLEANUP_PASS' in log and 'CLEANUP_FAIL' not in log,log[-6000:]
    checks={}
    for f in ('avg','avg2'):
        for n in ('actual-capture','presented-capture'):
            with Image.open(user/(f+'-expected-capture.bmp')) as x,Image.open(user/(f+'-'+n+'.bmp')) as y:
                checks[f+'_'+n+'_rgb_exact']=ImageChops.difference(x.convert('RGB'),y.convert('RGB')).getbbox() is None
    with Image.open(user/'avg-message-after-clear.bmp') as x,Image.open(user/'avg-message-reference-clear.bmp') as y:
        checks['source_clear_removes_actual_message_pixels']=all(v==(0,0) for v in ImageChops.difference(x.convert('RGBA'),y.convert('RGBA')).getextrema())
    # Call-site coverage is structural, not a claim every route was played.
    counts=0
    for source in (ROOT/'scenario_cn').rglob('*.s'):
        text=decode_script(source.read_bytes())
        # Native source files can have CRCRLF; count normalized source lines.
        expected=sum(l.strip() in ['^include,'+n for n in ALIASES] for l in scenario_lines(text))
        if expected:
            output=(ROOT/'krkr/scenario'/source.relative_to(ROOT/'scenario_cn').with_suffix('.ks')).read_text(encoding='utf-8')
            assert output.count('global.QCleanup.refresh(')>=expected,(str(source),expected)
            assert not any('tag="include" arg="'+n+'"' in output for n in ALIASES)
            counts+=expected
    checks['all_376_call_sites_lowered']=counts==376
    result=dict(ok=all(checks.values()),checks=checks,assertions=[l for l in log.splitlines() if 'CLEANUP_CHECK' in l],run=str(run),staged=a.staged,
                apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),source_programs=data['programs'],full_suite_run=False,android_device_verified=False)
    (WORK/('staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k not in ('assertions','source_programs')},ensure_ascii=False,indent=2));assert result['ok']

if __name__=='__main__':main()
