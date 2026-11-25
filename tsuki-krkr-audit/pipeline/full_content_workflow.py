"""Bounded full-story delivery checks; no manual traversal or repeated media copies.

--native runs only the checks affected by the full-content extension. --seal
records their results and the exact deliverable scripts, without another run.
"""
import argparse,datetime,json,subprocess,sys
from pathlib import Path
from full_payload import ROOT,collect,script_fingerprint,thin_host

WORK=ROOT/'build/full-content'
SUITES={
 'expressions':('verify_full_expressions.py','full-expression-contract'),
 'entries':('verify_full_content.py','full-content-contract'),
 'routes':('verify_routes.py','route-contract'),
 'chapter_carry':('verify_chapter_carry.py','chapter-carry-contract'),
 'media':('verify_full_media.py','full-media-contract'),
 'resume':('verify_full_resume.py','full-resume-contract'),
 'movie':('verify_full_movie.py','full-movie-contract'),
 'sysaux':('verify_sysaux.py','sysaux-contract'),
 'suspend':('verify_suspend.py','suspend-contract'),
 'title_skip':('verify_title_skip.py','title-skip-contract'),
}
RELATED=('expressions','entries','routes','chapter_carry','sysaux','suspend','title_skip')

def run_suites(names):
    before=script_fingerprint(collect(android=True))
    reports={}
    for name in names:
        script,folder=SUITES[name];print('Checking',name,flush=True)
        with (WORK/(name+'.log')).open('wb') as out:
            subprocess.run([sys.executable,'-u','-X','utf8',str(ROOT/'pipeline'/script)],cwd=ROOT,stdout=out,stderr=subprocess.STDOUT,check=True)
        path=Path('D:/Dev/TsukiAndroid')/folder/'result.json'
        result=json.loads(path.read_text(encoding='utf8'));assert result['ok'],name
        reports[name]=dict(report=str(path),result=result)
    assert before==script_fingerprint(collect(android=True)),'Runtime changed during checks'
    return reports

def seal_related(reports):
    fingerprint=script_fingerprint(collect(android=True))
    result=dict(ok=True,created=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                android_script_fingerprint=fingerprint,
                related_scope=list(RELATED),full_suite_run=False,
                reading_units=41882,scenarios=280,checks=reports,
                host_audio_muted=True,android_device_verified=False,
                complete_visual_fidelity_verified=False,
                chapter_carry=reports['chapter_carry']['result'])
    (WORK/'verified-inputs.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print('Verified related input receipt:',WORK/'verified-inputs.json')

def main():
    p=argparse.ArgumentParser();p.add_argument('--native',action='store_true');p.add_argument('--seal',action='store_true');p.add_argument('--related',action='store_true');a=p.parse_args()
    WORK.mkdir(exist_ok=True)
    if a.related:
        seal_related(run_suites(RELATED))
        return
    if a.native:
        before=script_fingerprint(collect(android=True))
        for name,(script,_) in SUITES.items():
            print('Checking',name,flush=True)
            with (WORK/(name+'.log')).open('wb') as out:
                subprocess.run([sys.executable,'-u','-X','utf8',str(ROOT/'pipeline'/script)],cwd=ROOT,stdout=out,stderr=subprocess.STDOUT,check=True)
        assert before==script_fingerprint(collect(android=True)),'Runtime changed during checks'
    if a.native or a.seal:
        reports={}
        for name,(_,folder) in SUITES.items():
            path=Path('D:/Dev/TsukiAndroid')/folder/'result.json'
            result=json.loads(path.read_text(encoding='utf8'));assert result['ok'],name
            reports[name]=dict(report=str(path),result=result)
        compiled=json.loads((WORK/'compile.json').read_text(encoding='utf8'))
        assert compiled['ok'] and compiled['accepted_reading_data_unchanged']
        assert compiled['units']==41882 and len(compiled['chapters'])==280
        entries=reports['entries']['result'];assert len([c for c in entries['native_checks'] if c.startswith('entry_')])==263
        # Main/after/APR source programs must still be the exact chapter bytes
        # actually opened by the native entry checks, including helper scripts.
        current=script_fingerprint(collect())
        # The native host intentionally substitutes the verified silent movie
        # path. Compare its actual test inputs; it is not a production edit.
        tested=script_fingerprint(thin_host(collect()))
        assert all(tested[n]==sha for n,sha in entries['compiled_scripts_sha256'].items()),'Chapter scripts changed after native checks'
        assert current['system/qlie_route_data.tjs']==reports['routes']['result']['source_sha256'],'Route programs changed after checks'
        movie=json.loads((WORK/'movie-check.json').read_text(encoding='utf8'));assert movie['ok']
        result=dict(ok=True,created=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=8))).isoformat(),
                    android_script_fingerprint=script_fingerprint(collect(android=True)),
                    checks=reports,reading_units=41882,scenarios=280,
                    accepted_six_chapter_reading_data_unchanged=True,original_movie_frames_identical=movie,
                    full_manual_traversal=False,host_audio_muted=True,
                    android_device_verified=False,complete_visual_fidelity_verified=False)
        (WORK/'verified-inputs.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
        print('Verified input receipt:',WORK/'verified-inputs.json')

if __name__=='__main__':main()
