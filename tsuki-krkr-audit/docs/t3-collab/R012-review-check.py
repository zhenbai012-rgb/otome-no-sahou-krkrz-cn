"""Independent R012 source, raw traces and fixed-trajectory CSV review; zero engines."""
import csv
import gzip
import hashlib
import importlib.util
import json
import statistics
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
spec = importlib.util.spec_from_file_location('candidate', ROOT/'pipeline/verify_shutter_ab.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
base = Path('D:/Dev/TsukiAndroid/shutter-ab-contract/R003-correctness-20261126-170933-83b272a9')
sha = lambda p: hashlib.sha256(Path(p).read_bytes()).hexdigest()
c = json.loads((base/'correctness.json').read_text(encoding='utf8'))
out = dict(engine_launches=0, candidate='27c00dc', cases=[], original_pixels_retained=False)
for case in c['cases']:
    folder = base/'cases'/case['case_id']
    items = [json.loads(line) for line in gzip.open(folder/'trace-records.ndjson.gz', 'rt', encoding='utf8')]
    index = {(x['sample'], x['path']): x for x in items}
    assert len(index) == len(items) == 2*len(case['frames'])
    for frame in case['frames']:
        a,b = [index[frame['sample_id'], side] for side in ('A','B')]
        assert a['text'] == b['text']
        sections = a['text'].split('#')
        assert [s[0] for s in sections] == list('NCES')
        for item in (a,b):
            assert hashlib.sha256(item['text'].encode()).hexdigest() == item['text_sha256']
            for section,key in zip(sections, ('nodes','clocks','events','sounds')):
                assert len([x for x in section[1:].split('|') if x]) == item[key] == item['declared'][key]
        d = frame['diff']
        assert d['diff_pixels'] == 0 and d['a_sha256'] == d['b_sha256']
    assert sha(folder/'stdout.txt') == case['engine']['log_sha256']
    raw = (folder/'stdout.txt').read_bytes().decode('cp932','replace')
    assert 'SHAB_FAIL' not in raw and 'An exception occured at' not in raw
    out['cases'].append(dict(case=case['case_id'],frames=len(case['frames']),traces=len(items),raw_semantics_equal=True))
rows = list(csv.DictReader((base/'benchmark.csv').open(encoding='utf8')))
groups = {}
for r in rows:
    groups.setdefault((r['phase'], int(r['pass']), r['path']), []).append(r)
formal_times = [int(r['time_ms']) for r in groups['formal',1,'A']]
assert len(formal_times)==100 and formal_times[0]==0 and formal_times[-1]==3000
for key,rr in groups.items():
    if key[0] != 'drift':
        assert [int(r['time_ms']) for r in rr] == formal_times
pair_rows = []
for a,b in ((1,2),(4,3),(5,6),(8,7)):
    ar,br = groups['formal',a,'A'],groups['formal',b,'B']
    av,bv = [[int(r['render_ms']) for r in rr] for rr in (ar,br)]
    for field in ('raster','resize','pixels','loads','paint_ops','shared'):
        assert ar[0][field] == br[0][field]
    assert int(ar[0]['planned'])==0 and int(br[0]['planned'])>0
    pair_rows.append(dict(a_pass=a,b_pass=b,a_ms=sum(av),b_ms=sum(bv),ratio=sum(bv)/sum(av)))
drift = [statistics.median(int(r['render_ms']) for r in groups['drift',n,'A']) for n in (0,1)]
rss = [int(rr[0]['rss_kb']) for key,rr in groups.items() if key[0]=='formal']
out['benchmark'] = dict(rows=len(rows),pairs=pair_rows,times=formal_times,
    typical_reduction=1-statistics.geometric_mean(p['ratio'] for p in pair_rows),
    drift_medians=drift,drift_ratio=abs(drift[1]-drift[0])/drift[0],rss_kb=rss,
    rss_last_over_first=rss[-1]/rss[0],rss_second_half_over_first_half_median=statistics.median(rss[4:])/statistics.median(rss[:4]))
before=json.loads((base/'input_manifest.json').read_text(encoding='utf8'))
after=json.loads((base/'input_manifest.after.json').read_text(encoding='utf8'))
assert before['inputs'] == after['inputs']
ok,reasons,_=m.benchmark_gate(base)
assert ok,reasons
out['source_gate']=dict(accepted=ok,reasons=reasons)
out['production_sha256']=sha(m.PRODUCTION)
old=subprocess.check_output(['git','show','f4901e5:tsuki-krkr-audit/krkr/system/qlie_abmp.ks']).decode('utf8')
new=m.PRODUCTION.read_text(encoding='utf8')
out['algorithm_functions_unchanged']={}
for name in ('particlesPlanned','particleLeafFast'):
    marker='global.QABMP.'+name+'=function'
    def body(s):
        a=s.index(marker);b=s.index('\n};',a)+3;return s[a:b].replace('\r\n','\n')
    assert body(old)==body(new)
    out['algorithm_functions_unchanged'][name]=hashlib.sha256(body(new).encode()).hexdigest()
(HERE/'R012-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps({k:v for k,v in out.items() if k!='benchmark'},indent=2))
print(json.dumps({k:v for k,v in out['benchmark'].items() if k!='times'},indent=2))
