"""Traverse all three real sections in KAG with waits accelerated for testing.

Only this isolated archive changes waits. Shipping scripts retain source times.
This detects missing resources, script/runtime failures and broken section links;
it does not certify visual equivalence or Android behavior.
"""
from host_process import wait_engine
import json,hashlib,argparse
from pathlib import Path
import re
import shutil
import subprocess
from host_process import write_test_xp3 as write_xp3
from stage_android_probe import PC_DATA,CHAPTERS

ROOT=Path(__file__).resolve().parents[1]
WORK=Path(r'D:\Dev\TsukiAndroid\prologue-contract')

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--apk',action='store_true');args=parser.parse_args()
    WORK.mkdir(exist_ok=True)
    engine=WORK/'story-test.exe'
    shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    files={}
    for folder in ('system','image','rule','others','sound'):
        for p in (PC_DATA/folder).rglob('*'):
            if p.is_file() and not p.name.startswith('cfg_'):files[p.relative_to(PC_DATA).as_posix()]=p.read_bytes()
    for name in [*CHAPTERS,'scenario/ui_init.ks','scenario/first.ks']:
        files[name]=(PC_DATA/name).read_bytes()
    apk_sha=None
    if args.apk:
        from verify_packaged_host import desktop_payload
        apk=Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk']);files,_=desktop_payload(apk);apk_sha=hashlib.sha256(apk.read_bytes()).hexdigest()
        for name in list(files):
            if name.endswith(('.tjs','.ks')):files[name]=files[name].decode('utf-16').encode('utf8')
    for name in CHAPTERS:
        text=files[name].decode('utf-8').replace('\r\n','\n')
        references=re.findall(r'storage="([^"\n]+)"',text)+re.findall(r'"(?:file|storage|rep[0-3])"\s*=>\s*"((?:data\d+|dpng_fixed)/[^"\n]+)"',text)
        references+=re.findall(r'QReader\.playVoice\("([^"\n]+)"\)',text)
        for relative in references:
            p=PC_DATA/relative
            if not args.apk and not relative.endswith('.ks') and p.is_file():files[relative]=p.read_bytes()
        text=re.sub(r'\[(p(?:\s+[^\]]*)?|l)\]',
                    '[eval exp="global.StoryPages++"][wait time=1 canskip=false]',text)
        text=re.sub(r'\[wait\s+[^\]]*\]','[wait time=1 canskip=false]',text)
        text=re.sub(r'QFx.finishScene\(("[^"]+"), \d+,',r'QFx.finishScene(\1, 1,',text)
        entry='*MAIN\n[nowait]\n[iscript]\nglobal.StorySections.push('+json.dumps(name,ensure_ascii=False)+');\n[endscript]\n'
        if text.count('*MAIN\n')!=1:raise RuntimeError('Section entry changed: '+name)
        files[name]=text.replace('*MAIN\n',entry,1).encode('utf-8')
    startup=files['startup.tjs'].decode('utf8') if args.apk else (PC_DATA/'startup.tjs').read_text(encoding='utf-8')
    files['startup.tjs']=('global.TsukiSkipTitle=true;Debug.logLocation=System.exePath;Debug.startLogToFile();\n'+startup).encode('utf-8')
    files['AfterInit.tjs']=b'''global.StoryPages=0;global.StorySections=[];global.sf.qSceneSeen=%[];
System.exceptionHandler=function(e){Debug.message("STORY_FAIL: "+(typeof e=="String"?e:e.message));System.exit();return true;};kag.visible=false;
'''
    files['scenario/本編/c02_01a.ks']='''*MAIN
[iscript]
if(global.StorySections.count!=3 || global.StoryPages<300)throw "prologue not traversed";
Debug.message("STORY_PASS pages="+global.StoryPages+" sections="+global.StorySections.join(","));System.exit();
[endscript]
[s]
'''.encode('utf-8')
    from portable_scripts import encode_unicode_scripts
    encode_unicode_scripts(files)
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,150)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    ok='STORY_PASS' in log and 'STORY_FAIL' not in log
    report=dict(ok=ok,exit_code=p.returncode,sections=CHAPTERS,accelerated_test_only=True,
                deferred_effect_calls=log.count('QLIE_EFFECT_DEFERRED'),android_verified=False,apk_sha256=apk_sha,staged=not args.apk)
    if ok:report['result']=next(l for l in log.splitlines() if 'STORY_PASS' in l)
    (WORK/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(report,ensure_ascii=False,indent=2))
    if not ok:print(log[-5000:]);raise SystemExit(1)

if __name__=='__main__':main()
