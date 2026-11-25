"""GPT independent R002 review; no engine launches, original artifacts untouched."""
import copy
import csv
import hashlib
import importlib.util
import json
import re
import statistics
import tempfile
import zipfile
from pathlib import Path
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parents[1]
spec = importlib.util.spec_from_file_location('r002_candidate', AUDIT / 'pipeline/verify_shutter_ab.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
manifest = json.loads((HERE / 'R002-artifacts.json').read_text(encoding='utf8'))
round_dir = Path(manifest['final_round']['path'])
digest = lambda p: hashlib.sha256(Path(p).read_bytes()).hexdigest()
out = dict(candidate='5e5e0c7d83e340fd195d30929540600172b3dfa4', engine_launches=0,
           artifact_hashes={}, benchmark_probes={}, gate_probes={}, correctness_probes={})
for name, info in manifest['final_round']['main_artifacts'].items():
    path = round_dir / name
    out['artifact_hashes'][name] = dict(exists=path.is_file(), matches=path.is_file() and digest(path) == info['sha256'])
correctness = json.loads((round_dir / 'correctness.json').read_text(encoding='utf8'))
passes = json.loads((round_dir / 'benchmark-passes.json').read_text(encoding='utf8'))
log = (round_dir / 'benchmark/stdout.txt').read_bytes().decode('cp932', errors='replace')
expected, proc = passes['expected'], passes['engine']
for name, mutate in {
    'positive': lambda x: x,
    'late_exception': lambda x: x + '\nAn exception occured at buttonlayer.tjs(17)\n',
    'negative_ms': lambda x: re.sub(r'(frames=\d+:)\d+', r'\g<1>-1', x, count=1),
    'cleanup_errors_with_ok1': lambda x: x.replace('errors= planned=0', 'errors=release_failed planned=0'),
    'ready_false': lambda x: x.replace('SHAB_READY ready=1 system_ready=1', 'SHAB_READY ready=0 system_ready=0'),
    'missing_begin': lambda x: '\n'.join(s for s in x.splitlines() if 'BM_BEGIN ' not in s),
    'negative_cache': lambda x: re.sub(r'cache[01]=\d+', lambda z: z.group(0).split('=')[0] + '=-1', x),
    'negative_loads': lambda x: x.replace(' loads=0 ', ' loads=-1 '),
}.items():
    result = m.validate_benchmark_run(round_dir / 'benchmark', expected, mutate(log), proc)
    out['benchmark_probes'][name] = dict(accepted=result['ok'], failures=result['failures'][:5])

# Patch only the in-memory read of the real report, never its on-disk evidence.
original_read = Path.read_text
def gate_probe(name, mutate):
    changed = copy.deepcopy(correctness)
    mutate(changed)
    def read(path, *args, **kwargs):
        if path.resolve() == (round_dir / 'correctness.json').resolve():
            return json.dumps(changed, ensure_ascii=False)
        return original_read(path, *args, **kwargs)
    with patch.object(Path, 'read_text', read):
        accepted, reasons, _ = m.benchmark_gate(round_dir)
    out['gate_probes'][name] = dict(accepted=accepted, reasons=reasons[:8])
gate_probe('positive', lambda x: None)
gate_probe('clock_mismatch', lambda x: x['cases'][0]['frames'][0]['clock'].update(equal=False))
gate_probe('sound_mismatch', lambda x: x['cases'][0]['frames'][0]['sounds'].update(equal=False))
gate_probe('nonzero_diff_with_equal_true', lambda x: x['cases'][0]['frames'][0]['diff'].update(diff_pixels=1, max_rgba=[1,0,0,0]))
gate_probe('missing_nodes_and_clock_counts', lambda x: x['cases'][0]['frames'][0].update(nodes={'equal':True}, clock={'equal':True}))
gate_probe('rebind_control_mismatch', lambda x: x['cases'][3]['frames'][0]['rebind'].update(matches_expected_control=False))

# Real validator + synthetic files; no heavy host, bounded and auto-removed.
with tempfile.TemporaryDirectory(prefix='R002-gpt-review-', dir=m.CONTRACT) as temp:
    base = Path(temp)
    bad_receipt = base / 'failed-selftest.json'
    bad_receipt.write_text(json.dumps(dict(schema=m.SCHEMA, ok=True,
        validator_sha256=digest(Path(m.__file__)), fixture_sha256=digest(m.FIXTURE),
        cases=[dict(case='positive',ok=False,actual_exit=1,expected_exit=0)])),encoding='utf8')
    accepted,reasons,_=m.benchmark_gate(round_dir,bad_receipt)
    out['gate_probes']['selftest_child_failed_with_outer_ok'] = dict(accepted=accepted,reasons=reasons)
    for name in ('positive', 'missing_all_trace', 'wrong_time', 'late_exception', 'cleanup_error_then_success'):
        folder = base / name
        e = m._write_synth_run(folder, name, 'correctness')
        r = m.validate_correctness_run(folder, e, (folder / 'stdout.txt').read_text(encoding='utf8'),
                                       json.loads((folder / 'proc.json').read_text(encoding='utf8')))
        out['correctness_probes'][name] = dict(accepted=r['ok'], failures=r['failures'][:4])

rows = list(csv.DictReader((round_dir / 'benchmark.csv').open(encoding='utf8', newline='')))
groups = {}
for row in rows:
    groups.setdefault((row['phase'], int(row['pass']), row['path']), []).append(int(row['render_ms']))
p95 = lambda xs: sorted(xs)[round((len(xs)-1)*0.95)]
pairs = []
for a,b in [(1,2),(4,3),(5,6),(8,7)]:
    av,bv = groups['formal',a,'A'],groups['formal',b,'B']
    pairs.append(dict(a=a,b=b,a_total=sum(av),b_total=sum(bv),ratio=sum(bv)/sum(av),p95_ratio=p95(bv)/p95(av)))
pre,post = [statistics.median(groups['drift',i,'A']) for i in (0,1)]
out['recomputed'] = dict(rows=len(rows), groups={str(k):len(v) for k,v in groups.items()},pairs=pairs,
    typical_reduction=1-statistics.geometric_mean(p['ratio'] for p in pairs),
    p95_regression=statistics.median(p['p95_ratio'] for p in pairs)-1,
    drift_pre=pre,drift_post=post,drift=abs(post-pre)/pre)
out['actual_cases'] = [dict(case=c['case_id'], frames=len(c['frames']),
    exception_count=c['engine']['host_exception_count'],
    trace_counts=[sum(f['nodes'][k] for f in c['frames']) for k in ('count_a','count_b')],
    raw_log_hash_matches=digest(c['engine']['log'])==c['engine']['log_sha256']) for c in correctness['cases']]
out['production_hash'] = digest(m.PRODUCTION)
out['actual_runtime_production_hash'] = digest(m.PC_DATA / 'system/qlie_abmp.ks')
out['r001_archive_hash'] = digest(m.R001_ZIP)
out['source_locations'] = {}
for path, needles in [(Path(m.__file__), ['def correctness_gate(', 'def selftest_gate(',
    'def validate_benchmark_run(', 'rss_ok = True', 'def _write_synth_run(', 'def cmd_smoke(']),
    (m.FIXTURE, ['global.SHAB.releaseTemp=function', 'global.SHAB.cleanup=function',
                 'global.SHAB.cleanErrors=errors', 'o.sounds=[]', 'global.SHAB.bmPassEnd=function'])]:
    lines=path.read_text(encoding='utf8').splitlines()
    out['source_locations'][str(path)]={n:[i+1 for i,l in enumerate(lines) if n in l] for n in needles}

# Preserve compact originals before a future two-round rotation. No game media.
archive = HERE / 'R002-original-evidence.zip'
if not archive.exists():
    originals = [p for p in round_dir.rglob('*') if p.is_file() and
                 (p.suffix in ('.json','.csv') or p.name=='stdout.txt')]
    smokes = [Path(manifest['smoke'][n]['path']) for n in ('normal','capture_injection')]
    with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED) as z:
        entries = []
        for path in originals + [Path(manifest['selftest']['path'])] + smokes:
            arcname = 'round/'+str(path.relative_to(round_dir)).replace('\\','/') if path.is_relative_to(round_dir) else 'supplement/'+path.parent.name+'/'+path.name
            z.write(path,arcname)
            entries.append(dict(name=arcname,sha256=digest(path),bytes=path.stat().st_size))
        z.writestr('archive-manifest.json',json.dumps(entries,ensure_ascii=False,indent=2))
with zipfile.ZipFile(archive) as z:
    entries=json.loads(z.read('archive-manifest.json'))
    assert all(hashlib.sha256(z.read(e['name'])).hexdigest()==e['sha256'] for e in entries)
out['archive'] = dict(path=str(archive),sha256=digest(archive),bytes=archive.stat().st_size,files=len(entries))
(HERE / 'R002-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps(out,ensure_ascii=False,indent=2))
