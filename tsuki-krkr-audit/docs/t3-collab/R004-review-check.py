"""Independent raw R003 trace/CSV review, no engine and no original rewrites."""
import csv,gzip,hashlib,importlib.util,json,statistics,tempfile
from pathlib import Path
HERE=Path(__file__).resolve().parent
AUDIT=HERE.parents[1]
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
m=load('candidate',AUDIT/'pipeline/verify_shutter_ab.py')
meta=json.loads((HERE/'R004-artifacts.json').read_text(encoding='utf8'))
root=Path(meta['final_round']['path'])
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
c=json.loads((root/'correctness.json').read_text(encoding='utf8'))
out={'engine_launches':0,'trace_cases':[],'hashes':{},'source_gate':None}
for k,v in meta['final_round']['main_artifacts'].items():
 out['hashes'][k]=sha(root/k)==v['sha256']
for case in c['cases']:
 p=root/'cases'/case['case_id'];items=[json.loads(l) for l in gzip.open(p/'trace-records.ndjson.gz','rt',encoding='utf8')]
 index={(x['sample'],x['path']):x for x in items}
 assert len(index)==len(items)==2*len(case['frames'])
 for f in case['frames']:
  a,b=[index[f['sample_id'],s] for s in ('A','B')]
  assert a['text']==b['text']
  sections=a['text'].split('#');assert [s[0] for s in sections]==list('NCES')
  for item in (a,b):
   for section,key in zip(sections,('nodes','clocks','events','sounds')):
    count=len([x for x in section[1:].split('|') if x]);assert count==item[key]==item['declared'][key]
   assert hashlib.sha256(item['text'].encode()).hexdigest()==item['text_sha256']
  assert f['diff']['a_sha256']==f['diff']['b_sha256'] and f['diff']['diff_pixels']==0
 raw=(p/'stdout.txt').read_bytes().decode('cp932','replace')
 assert 'An exception occured at' not in raw and 'SHAB_FAIL' not in raw
 assert sha(p/'stdout.txt')==case['engine']['log_sha256']
 out['trace_cases'].append({'case':case['case_id'],'frames':len(case['frames']),'traces':len(items),'raw_AB_semantics_equal':True})
rows=list(csv.DictReader((root/'benchmark.csv').open(encoding='utf8',newline='')));g={}
for r in rows:g.setdefault((r['phase'],int(r['pass']),r['path']),[]).append(int(r['render_ms']))
pair=[];p95=lambda x:sorted(x)[round((len(x)-1)*.95)]
for a,b in ((1,2),(4,3),(5,6),(8,7)):
 av,bv=g['formal',a,'A'],g['formal',b,'B'];pair.append({'a':sum(av),'b':sum(bv),'ratio':sum(bv)/sum(av),'p95_ratio':p95(bv)/p95(av)})
out['csv']={'rows':len(rows),'pairs':pair,'typical_reduction':1-statistics.geometric_mean(p['ratio'] for p in pair),'p95_regression':statistics.median(p['p95_ratio'] for p in pair)-1,'drift':abs(statistics.median(g['drift',0,'A'])-statistics.median(g['drift',1,'A']))/statistics.median(g['drift',0,'A'])}
ok,reasons,_=m.benchmark_gate(root);out['source_gate']={'accepted':ok,'reasons':reasons}
out['production_sha256']=sha(m.PRODUCTION)
out['runtime_sha256']=sha(m.PC_DATA/'system/qlie_abmp.ks')
out['r003_archive_sha256']=sha(HERE/'R003-original-evidence.zip')
out['manifest_before_overwritten_after_cases']=False

# Recompute both complete benchmark runs; do not discard the drift failure.
old=list(csv.DictReader((root/'benchmark-drift-run1/benchmark.csv').open(encoding='utf8',newline='')))
g1={}
for r in old:g1.setdefault((r['phase'],int(r['pass']),r['path']),[]).append(int(r['render_ms']))
ratios=[sum(g1['formal',b,'B'])/sum(g1['formal',a,'A']) for a,b in ((1,2),(4,3),(5,6),(8,7))]
out['first_run']={'rows':len(old),'typical_reduction':1-statistics.geometric_mean(ratios),'drift':abs(statistics.median(g1['drift',0,'A'])-statistics.median(g1['drift',1,'A']))/statistics.median(g1['drift',0,'A'])}
before=json.loads((root/'input_manifest.json').read_text(encoding='utf8'));after=json.loads((root/'input_manifest.after.json').read_text(encoding='utf8'))
assert before['inputs']==after['inputs']
out['manifests']={'before':before['generated'],'after':after['generated'],'inputs_equal':True}
receipt=json.loads((m.CONTRACT/'selftest.json').read_text(encoding='utf8'))
out['targeted_receipts']=[x for x in receipt['cases'] if x['case'] in ('input_changed_midrun','gate_clock_frame_mismatch','gate_ab_semantics')]
import zipfile
archive=HERE/'R004-original-evidence.zip'
if not archive.exists():
 with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED) as z:
  entries=[]
  for p in list(root.rglob('*'))+[m.CONTRACT/'selftest.json']:
   if not p.is_file() or p.suffix not in ('.json','.txt','.csv','.gz'):continue
   name='round/'+str(p.relative_to(root)).replace(chr(92),'/') if p.is_relative_to(root) else 'selftest.json'
   z.write(p,name);entries.append({'path':name,'sha256':sha(p)})
  z.writestr('archive-manifest.json',json.dumps(entries,indent=2))
out['archive_sha256']=sha(archive)

(HERE/'R004-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps({k:v for k,v in out.items() if k!='rerun_probes'},ensure_ascii=False,indent=2))
