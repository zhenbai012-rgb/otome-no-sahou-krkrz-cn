"""R003 targeted gate probes: no engine launches, original round untouched.

Every negative case in R002-review-check.py is replayed against the R003 runner.
The script only mutates in-memory copies of correctness.json / benchmark logs,
or synthetic fixtures inside a marked temporary directory under the controlled
contract root. It writes R003-gate-probes.json next to itself.

Usage:
    py -3.14 -X utf8 R003-gate-probes.py <final-correctness-round> [selftest.json]
"""
import copy
import hashlib
import importlib.util
import json
import shutil
import sys
import uuid
from pathlib import Path
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parents[1]
spec = importlib.util.spec_from_file_location('r003_candidate', AUDIT / 'pipeline/verify_shutter_ab.py')
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main(argv):
    if len(argv) < 2:
        print('usage: R003-gate-probes.py <correctness-round> [selftest.json]', file=sys.stderr)
        return 2
    round_dir = Path(argv[1])
    selftest = Path(argv[2]) if len(argv) > 2 else (m.CONTRACT / 'selftest.json')
    correctness_path = round_dir / 'correctness.json'
    correctness = json.loads(correctness_path.read_text(encoding='utf8'))
    passes = json.loads((round_dir / 'benchmark-passes.json').read_text(encoding='utf8'))
    log = (round_dir / 'benchmark' / 'stdout.txt').read_bytes().decode('cp932', errors='replace')
    expected, proc = passes['expected'], passes['engine']
    original_read = Path.read_text
    out = dict(schema=m.SCHEMA, round=str(round_dir), engine_launches=0,
               correctness_sha256=digest(correctness_path),
               selftest_sha256=digest(selftest), gate_probes={}, benchmark_probes={},
               correctness_probes={}, path_probes={})

    def gate_probe(name, mutate, want_accepted=False):
        changed = copy.deepcopy(correctness)
        mutate(changed)

        def read(path, *args, **kwargs):
            if path.resolve() == correctness_path.resolve():
                return json.dumps(changed, ensure_ascii=False)
            return original_read(path, *args, **kwargs)

        with patch.object(Path, 'read_text', read):
            accepted, reasons, _ = m.benchmark_gate(round_dir, selftest)
        out['gate_probes'][name] = dict(accepted=accepted, expected_accepted=want_accepted,
                                        pass_=accepted == want_accepted, reasons=reasons[:8])

    gate_probe('positive', lambda x: None, True)
    gate_probe('clock_mismatch', lambda x: x['cases'][0]['frames'][0]['clock'].update(equal=False))
    gate_probe('sound_mismatch', lambda x: x['cases'][0]['frames'][0]['sounds'].update(equal=False))
    gate_probe('nonzero_diff_with_equal_true',
               lambda x: x['cases'][0]['frames'][0]['diff'].update(diff_pixels=1, max_rgba=[1, 0, 0, 0]))
    gate_probe('missing_nodes_and_clock_counts',
               lambda x: x['cases'][0]['frames'][0].update(nodes={'equal': True}, clock={'equal': True}))
    gate_probe('rebind_control_mismatch',
               lambda x: x['cases'][3]['frames'][0]['rebind'].update(matches_expected_control=False))
    gate_probe('missing_trace_receipt',
               lambda x: x['cases'][0]['frames'][0]['traces'].update(A=None))

    # R002's failed-receipt case: outer ok=true but its only case failed.
    bad_receipt = Path(m.CONTRACT) / ('_probe-' + uuid.uuid4().hex[:8] + '.json')
    try:
        report = m._fake_selftest_report()
        for case in report['cases']:
            if case['case'] == 'positive':
                case.update(ok=False, actual_exit=1, expected_exit=0)
        bad_receipt.write_text(json.dumps(report), encoding='utf8')
        accepted, reasons, _ = m.benchmark_gate(round_dir, bad_receipt)
        out['gate_probes']['selftest_child_failed_with_outer_ok'] = dict(
            accepted=accepted, expected_accepted=False, pass_=accepted is False, reasons=reasons[:8])
    finally:
        bad_receipt.unlink(missing_ok=True)

    for name, mutate in {
        'positive': lambda x: x,
        'late_exception': lambda x: x + '\nAn exception occured at buttonlayer.tjs(17)\n',
        'negative_ms': lambda x: m.re.sub(r'(frames=\d+:)\d+', r'\g<1>-1', x, count=1),
        'cleanup_errors_with_ok1': lambda x: x.replace('errors= planned=0', 'errors=release_failed planned=0'),
        'ready_false': lambda x: x.replace('SHAB_READY ready=1 system_ready=1', 'SHAB_READY ready=0 system_ready=0'),
        'missing_begin': lambda x: '\n'.join(s for s in x.splitlines() if 'BM_BEGIN ' not in s),
        'negative_cache': lambda x: m.re.sub(r'cache[01]=\d+', lambda z: z.group(0).split('=')[0] + '=-1', x),
        'negative_loads': lambda x: x.replace(' loads=0 ', ' loads=-1 '),
    }.items():
        result = m.validate_benchmark_run(round_dir / 'benchmark', expected, mutate(log), proc)
        want = name == 'positive'
        out['benchmark_probes'][name] = dict(accepted=result['ok'], expected_accepted=want,
                                             pass_=result['ok'] == want, failures=result['failures'][:5])

    base = m.CONTRACT / '_selftest' / ('probe-' + uuid.uuid4().hex[:8])
    base.mkdir(parents=True)
    (base / '.shutter-ab-round.json').write_text(json.dumps(
        dict(schema=m.SCHEMA, round=base.name, role='selftest', created=m.now_bj()),
        ensure_ascii=False), encoding='utf8')
    try:
        base = m._ensure_selftest_base(base)
        for name in ('positive', 'missing_all_trace', 'wrong_time', 'late_exception',
                     'cleanup_error_then_success'):
            folder = base / name
            expected_c = m._write_synth_run(folder, name, 'correctness')
            result = m.validate_correctness_run(folder, expected_c,
                                                (folder / 'stdout.txt').read_text(encoding='utf8'),
                                                json.loads((folder / 'proc.json').read_text(encoding='utf8')))
            want = name == 'positive'
            out['correctness_probes'][name] = dict(accepted=result['ok'], expected_accepted=want,
                                                   pass_=result['ok'] == want,
                                                   failures=result['failures'][:4])
    finally:
        shutil.rmtree(m._ensure_selftest_base(base), ignore_errors=True)

    def path_probe(name, func):
        try:
            func()
        except (ValueError, OSError) as exc:
            out['path_probes'][name] = dict(rejected=True, error=str(exc)[:160])
        else:
            out['path_probes'][name] = dict(rejected=False, error=None)

    path_probe('contract_root', lambda: m._ensure_under_contract(m.CONTRACT))
    path_probe('unmarked_dir', lambda: m._ensure_selftest_base(HERE))
    path_probe('selftest_nested_dir', lambda: m._ensure_selftest_base(m.CONTRACT / '_selftest'))

    groups = {}
    for key, value in list(out.items()):
        if key in ('gate_probes', 'benchmark_probes', 'correctness_probes', 'path_probes'):
            groups[key] = all(v.get('pass_', v.get('rejected', False)) for v in value.values())
    out['groups_ok'] = groups
    out['ok'] = all(groups.values())
    target = HERE / 'R003-gate-probes.json'
    target.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding='utf8')
    print(json.dumps(dict(ok=out['ok'], groups=groups, path=str(target)), ensure_ascii=False))
    return 0 if out['ok'] else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv))