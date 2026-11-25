"""GPT independent R001 review. No engine launch; no production mutations."""
import csv
import hashlib
import importlib.util
import json
import math
import re
import shutil
import statistics
import tempfile
from collections import defaultdict
from pathlib import Path
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parents[1]
RUN = Path('D:/Dev/TsukiAndroid/shutter-ab-contract/R001-correctness-20261126-023711-07b520d9')
CONTRACT = RUN.parent.resolve()
OUT = HERE / 'R001-review-evidence.json'

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def quantile(values, q):
    ordered = sorted(values)
    return ordered[round((len(ordered) - 1) * q)]

def main():
    spec = importlib.util.spec_from_file_location('r001_review_subject', AUDIT / 'pipeline/verify_shutter_ab.py')
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    manifest = json.loads((HERE / 'R001-artifacts.json').read_text(encoding='utf8'))
    hashes = {}
    for name, data in manifest['artifacts'].items():
        if isinstance(data, dict) and 'sha256' in data:
            path = Path(data.get('path', str(RUN / name)))
            hashes[name] = dict(path=str(path), expected=data['sha256'], actual=sha(path))
            hashes[name]['matches'] = hashes[name]['expected'] == hashes[name]['actual']
    correctness = json.loads((RUN / 'correctness.json').read_text(encoding='utf8'))
    source = json.loads((RUN / 'source-inputs.json').read_text(encoding='utf8'))
    inputs = {}
    for name in ('runner', 'fixture', 'production', 'engine', 'raster', 'abmp_source'):
        path = Path(source['source'][name])
        inputs[name] = dict(path=str(path), actual=sha(path), expected=source['source'][name + '_sha256'])
        inputs[name]['matches'] = inputs[name]['actual'] == inputs[name]['expected']
    case_checks = []
    for case in correctness['cases']:
        frames = case['frames']
        log = Path(case['engine']['log']).read_bytes().decode('cp932', 'replace')
        trace_lines = [x for x in log.splitlines() if 'CB_TRACE ' in x]
        frame_checks = []
        for f in frames:
            d = f.get('diff', {})
            frame_checks.append(dict(sample=f['sample_id'], reenter=f.get('reenter'),
                rgba_zero=(d.get('diff_pixels') == 0 and d.get('max_rgba') == [0]*4 and d.get('a_sha256') == d.get('b_sha256')),
                nodes_a=f.get('nodes_a'), nodes_b=f.get('nodes_b'),
                recorded_nodes_a=f.get('nodes', {}).get('count_a'),
                trace_records=sum('sample=' + f['sample_id'] + ' ' in x for x in trace_lines)))
        case_checks.append(dict(case=case['case_id'], frames=len(frames), reported_ok=case['ok'],
            all_rgba_zero=all(f['rgba_zero'] for f in frame_checks),
            host_finalize_exception=case['engine'].get('host_finalize_exception'),
            missing_trace_frames=[f for f in frame_checks if f['trace_records'] != 2],
            trace_vs_node_count_discrepancies=[f for f in frame_checks if int(f.get('nodes_a') or 0) != f.get('recorded_nodes_a')]))
    with (RUN / 'benchmark.csv').open(encoding='utf8', newline='') as handle:
        rows = list(csv.DictReader(handle))
    groups = defaultdict(list)
    for row in rows:
        groups[(row['phase'], int(row['pass']), row['path'])].append(row)
    passes = []
    for (phase, p, path), data in groups.items():
        values = [int(d['render_ms']) for d in data]
        passes.append(dict(phase=phase, pass_id=p, path=path, frames=len(data),
            total=sum(values), median=statistics.median(values), p95=quantile(values, .95), max=max(values),
            long_frames=sum(v > 1000/30 for v in values), zero_frames=values.count(0),
            strictly_increasing=all(int(a['time_ms']) < int(b['time_ms']) for a,b in zip(data,data[1:])),
            rss_kb=int(data[0]['rss_kb']), loads=int(data[0]['loads']),
            cache0=int(data[0]['cache0']),cache1=int(data[0]['cache1'])))
    formal = {p['pass_id']:p for p in passes if p['phase']=='formal'}
    pairs = []
    for a,b in ((1,2),(4,3),(5,6),(8,7)):
        pairs.append(dict(a=a,b=b,a_total=formal[a]['total'],b_total=formal[b]['total'],
            ratio=formal[b]['total']/formal[a]['total'],p95_ratio=formal[b]['p95']/formal[a]['p95']))
    drift = [p for p in passes if p['phase']=='drift']
    reduction=1-math.exp(sum(math.log(p['ratio']) for p in pairs)/4)
    drift_ratio=abs(drift[1]['median']-drift[0]['median'])/drift[0]['median']
    benchmark = dict(rows=len(rows), passes=passes, pairs=pairs, typical_reduction=reduction,
        p95_regression=statistics.median(p['p95_ratio'] for p in pairs)-1,
        drift_percent=drift_ratio,
        note='Arithmetic verification only; not an acceptance of runner lifecycle or prerequisite gates.')
    probes=[]
    temp=Path(tempfile.mkdtemp(prefix='_gpt-review-R001-',dir=CONTRACT)).resolve()
    assert temp.is_relative_to(CONTRACT) and temp != CONTRACT
    try:
        for variant in ('control','missing_all_trace','wrong_time','late_exception','cleanup_error_then_success'):
            d,expected,log,proc=m.synthetic_run(temp, variant)
            if variant=='missing_all_trace':
                log='\n'.join(x for x in log.splitlines() if 'CB_TRACE ' not in x)
            elif variant=='wrong_time':
                log=log.replace(' t=500 ', ' t=777 ')
            elif variant=='late_exception':
                log+='\n==== An exception occured at buttonlayer.tjs(17)[(function) finalize], VM ip = 2 ====\n'
                proc['host_finalize_exception']=True
            elif variant=='cleanup_error_then_success':
                log=log.replace('SHAB_CLEAN ok=1', 'SHAB_CLEAN ok=0 errors=release\nSHAB_CLEAN ok=1')
            result=m.validate_correctness_run(d,expected,log,proc)
            probes.append(dict(name=variant,actual_ok=result['ok'],failures=result['failures'],
                expected_ok=(variant=='control')))
            assert d.resolve().is_relative_to(temp)
            shutil.rmtree(d)
        d,expected,log,proc=m.benchmark_synthetic(temp,'negative_ms')
        lines=[]
        for line in log.splitlines():
            if 'BM_PASS ' in line:
                old=int(re.search(r'total_ms=(\d+)',line).group(1))
                line=line.replace('frames=0:1,','frames=0:-1,')
                line=re.sub(r'total_ms=\d+',f'total_ms={old-2}',line)
            lines.append(line)
        result=m.validate_benchmark_run(d,expected,'\n'.join(lines),proc)
        probes.append(dict(name='benchmark_negative_ms_consistent_total',actual_ok=result['ok'],
            failures=result['failures'],expected_ok=False))
        shutil.rmtree(d)
        gate=temp/'failed_correctness_gate';gate.mkdir()
        (gate/'correctness.json').write_text('{"ok":false,"cases":[]}',encoding='utf8')
        original_engine,original_related=m.run_engine,m.related_engines
        class LaunchAttempt(Exception): pass
        def no_launch(*args,**kwargs): raise LaunchAttempt('benchmark launch reached despite correctness.ok=false')
        m.run_engine=no_launch;m.related_engines=lambda:[]
        attempted=False
        try:
            result=m.cmd_benchmark(SimpleNamespace(round=str(gate),timeout=1))
        except LaunchAttempt:
            attempted=True
        finally:
            m.run_engine=original_engine;m.related_engines=original_related
        probes.append(dict(name='failed_correctness_gate',actual_launch_attempted=attempted,
            expected_launch_attempted=False,note='Intercepted before subprocess creation; no engine launched.'))
    finally:
        assert temp.is_relative_to(CONTRACT) and temp.name.startswith('_gpt-review-R001-')
        shutil.rmtree(temp)
    result=dict(candidate_commit='299d4feefefa4af8c06305592e993ecb30d9e948',
        artifact_hashes=hashes,input_hashes=inputs,correctness_cases=case_checks,
        benchmark=benchmark,negative_probes=probes,engine_runs_by_review=0,
        review_verdict='REWORK',production_changed_by_review=False)
    OUT.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(json.dumps(dict(output=str(OUT),hashes_match=all(x['matches'] for x in hashes.values()),
        inputs_match=all(x['matches'] for x in inputs.values()),cases=case_checks,
        reduction=reduction,drift=drift_ratio,probes=probes),ensure_ascii=False))

if __name__=='__main__':
    main()
