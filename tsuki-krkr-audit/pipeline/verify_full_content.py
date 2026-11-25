"""Source unit/asset completeness and native first-reading entry for new chapters."""
import hashlib,json,re,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from build_qlie_effect_assets import tjs
from portable_scripts import encode_unicode_scripts
from host_process import write_split_test_xp3 as write_test_xp3,wait_engine
WORK=Path('D:/Dev/TsukiAndroid/full-content-contract')

def main():
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    units=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf8'))
    # Only new story files. Helpers/root programs are checked by route fixtures.
    scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
    chapters=[n.removeprefix('scenario/').removesuffix('.ks') for n in scope['added_chapters'] if '/' in n.removeprefix('scenario/') and units[n.removeprefix('scenario/').removesuffix('.ks')]]
    counts={};source_hashes={}
    for chapter in scope['chapters']:
        key=chapter.removeprefix('scenario/').removesuffix('.ks');raw=files[chapter];text=raw.decode('utf16');count=len(units[key]);counts[key]=count
        found=[int(x) for x in re.findall(r'global.QReader.unit\("[^"]+", (\d+)\)',text)]
        assert found==list(range(count)),(key,count,len(found))
        if count:assert 'QRoutes.advance' in text or key in ('ed_movie','aftered_movie'),key
        source_hashes[chapter]=hashlib.sha256(raw).hexdigest()
        if key in chapters:
            text=re.sub(r'\[wait\s+[^\]]*\]','[wait time=1 canskip=false]',text)
            files[chapter]=text.encode('utf8')
    first=files['scenario/first.ks'].decode('utf16');call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]';assert first.count(call)==1
    files['scenario/first.ks']=first.replace(call,'[s]').encode('utf8')
    files['AfterInit.tjs']=('global.FCFiles='+tjs(chapters)+';\n'+(ROOT/'android/probe/full_content_fixture.tjs').read_text(encoding='utf8')).encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir();exe=run/'full-content.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(proc,800)
        except subprocess.TimeoutExpired:proc.terminate();proc.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');checks=[l.split('FULL_CHECK ',1)[1] for l in log.splitlines() if 'FULL_CHECK ' in l]
    result=dict(ok='FULL_PASS' in log and 'FULL_FAIL' not in log,chapters=len(counts),reading_units=sum(counts.values()),new_story_entries=len(chapters),native_checks=checks,run=str(run),compiled_scripts_sha256=source_hashes,host_audio_muted=True,test_only_wait_acceleration=True,android_device_verified=False,complete_visual_fidelity_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8');print(log[-2500:]);print('Result:',result['ok'],'entries:',len(checks));assert result['ok']
if __name__=='__main__':main()
