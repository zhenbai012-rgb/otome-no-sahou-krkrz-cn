"""Independent read-only S01 audit: actual test XP3, logs, four-byte BMPs.
Does not launch engine/GL/builds and does not infer GPU acceptance.
"""
import datetime
import hashlib
import json
import pathlib
import re
import struct
import sys

ROOT = pathlib.Path('D:/Projects/tsuki-otome')
AUDIT = ROOT / 'tsuki-krkr-audit'
C = AUDIT / 'docs/t3-collab'
W = AUDIT / 'r022s01-work'
sys.path.insert(0, str(AUDIT / 'pipeline'))
from xp3_reader import XP3Reader


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def decode(b):
    return b.decode('utf-16') if b[:2] in (b'\xff\xfe', b'\xfe\xff') else b.decode('utf8')


def bitmap(p):
    b = p.read_bytes()
    assert b[:2] == b'BM' and struct.unpack_from('<H', b, 28)[0] == 32
    off = struct.unpack_from('<I', b, 10)[0]
    w, h = struct.unpack_from('<ii', b, 18)
    assert w > 0 and h and off + w * abs(h) * 4 <= len(b)
    rows = [b[off + (y if h < 0 else abs(h)-1-y) * w * 4:
              off + (y if h < 0 else abs(h)-1-y) * w * 4 + w * 4]
            for y in range(abs(h))]
    return w, abs(h), b''.join(rows)


def parse_lines(text, tag):
    out = []
    for line in text.splitlines():
        if tag not in line:
            continue
        parts = line.split(tag, 1)[1].split('|')
        out.append(dict(v.split('=', 1) for v in parts if '=' in v))
    return out


def main():
    cases = json.loads((W / 'contract-results.json').read_text(encoding='utf8'))
    before = C / 'r022s01/qlie_abmp.before.ks'
    after = AUDIT / 'krkr/system/qlie_abmp.ks'
    assert sha(before) == '0286a14bb46726195ac2770779a9de245ec85f6dbcaba11c1c7d1268b38bef15'
    assert sha(after) == '7c17bbcd9c4e9e901849439262879543c4480e6f2e108b2895c98f79dfc5897d'
    evidence = {'schema': 'R022-S01-gpt-review-1',
                'generated_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
                'engine_gpu_build_executed': False, 'cases': {}, 'poses': {},
                'acceptance_scope': 'ENTRY_CONTRACT_ONLY', 'gpu_render_accepted': False}
    for name, case in cases.items():
        assert case['exit'] == 0
        directory = pathlib.Path(case['case'])
        log_path = pathlib.Path(case['log'])
        log = log_path.read_text(encoding='utf8')
        assert 'S01_DONE=1' in log and 'S01_FAIL' not in log and 'S01_CAPFAIL' not in log
        z = XP3Reader((directory / 'patch.xp3').read_bytes())
        actual = decode(z.read('system/qlie_abmp.ks')).replace('\r\n', '\n')
        expected = (before if name.startswith('before') else after).read_text(encoding='utf8').replace('\r\n', '\n')
        assert actual == expected, name
        regs = parse_lines(log, 'S01_REG=')
        assert len(regs) == len(case['reg'])
        for raw, rec in zip(regs, case['reg']):
            assert all(rec[k] == v for k, v in raw.items())
        for row in case['trace'] + case['reg']:
            if row.get('src') not in ('-', None):
                assert sha(pathlib.Path(case['cap']) / row['src']) == row['srchash']
        frame = pathlib.Path(case['cap']) / 'frame.bmp'
        width, height, pixels = bitmap(frame)
        assert (width, height) == (1280, 720)
        evidence['cases'][name] = {
            'actual_patch_binds_source': True, 'patch_sha256': sha(directory / 'patch.xp3'),
            'frame_sha256': sha(frame), 'log_sha256': sha(log_path),
            'log_registration_count': len(regs),
            'alpha_min': min(pixels[3::4]), 'alpha_non255': sum(v != 255 for v in pixels[3::4]),
            'host_exception_headers': [s for s in log.splitlines() if 'An exception occured' in s],
        }
    fields = ('nodeIndex', 'nodes', 'clocks', 'sounds', 'mathRand', 'raster',
              'pixels', 'paint', 'resize', 'loads', 'shared')
    compare_fields = ('node', 'rect', 'mat', 'opa', 'blend', 'clip', 'pts', 'srchash')
    for pose in (4500, 9000):
        names = [f'before-off-{pose}', f'new-off-{pose}', f'new-rec-{pose}']
        values = [cases[n] for n in names]
        images = [bitmap(pathlib.Path(v['cap']) / 'frame.bmp')[2] for v in values]
        assert images[0] == images[1] == images[2]
        assert all(all(v['state'][f] == values[0]['state'][f] for f in fields) for v in values)
        cpu = [t for t in values[0]['trace'] if t['sak'] == '1']
        regs = values[2]['reg']
        assert len(cpu) == len(regs) > 0
        for t, r in zip(cpu, regs):
            assert all(t[f] == r[f] for f in compare_fields)
            assert t['type'] == ('Q' if r['quad'] == '1' else 'E')
        assert len({r['node'] for r in regs}) == len(regs)
        evidence['poses'][str(pose)] = {
            'CPU_three_way_full_BGRA_equal': True, 'state_fields_equal': list(fields),
            'reference_CPU_target_leaf_count': len(cpu), 'registration_count': len(regs),
            'quad': sum(r['quad'] == '1' for r in regs),
            'affine': sum(r['quad'] == '0' for r in regs),
            'source_and_all_registration_parameters_match_reference': True,
        }
    negative = cases['new-neg-4500']['neg']
    assert negative == {'nontitle': '0', 'nontarget': '0', 'ctxAfter': '0'}
    thrown = cases['new-throw-4500']
    ordinary = cases['new-off-4500']
    assert bitmap(pathlib.Path(thrown['cap']) / 'frame.bmp')[2] == bitmap(pathlib.Path(ordinary['cap']) / 'frame.bmp')[2]
    assert all(thrown['state'][f] == ordinary['state'][f] for f in fields)
    assert len(thrown['reg']) == 30 and thrown['state']['regN'] == '31'
    _, _, probe = bitmap(pathlib.Path(cases['new-rec-4500']['cap']) / 'probe.bmp')
    assert set(probe[3::4]) == {0, 128} and list(probe[3::4]).count(128) == 1
    evidence['negative'] = negative
    evidence['throwing_recorder_keeps_CPU_frame_and_recorded_state'] = True
    evidence['alpha_probe_preserved_0_and_128'] = True
    z = XP3Reader((W / 'new-patch.xp3').read_bytes())
    shards = {}
    for key in ('b0afdd05', 'd431a6a1'):
        path = f'system/abmp-story00-{key}-0.tjs'
        raw = z.read(path)
        text = decode(raw)
        shards[key] = {'path': path, 'sha256': hashlib.sha256(raw).hexdigest(),
                       'depth': int(re.search(r'"depth"\s*=>\s*(\d+)', text).group(1)),
                       'extra0': int(re.search(r'"extra"\s*=>\s*\[\s*(\d+)', text).group(1))}
    assert shards['b0afdd05']['depth'] == 1000 and shards['d431a6a1']['depth'] == 0
    evidence['actual_shard_depths'] = shards
    evidence['premise_corrected'] = 'container depth0 != child depth1000; actual simple leaf routes mostly through emitQuad'
    evidence['limitations'] = [
        'generic positive path not reached by actual selected title data',
        'native missing/reject branch not isolated: first quad returns unsupported before native check',
        'real sound events not exercised, only zero sound counts',
        'baseline and modified CPU host logs include common config/finalize exceptions',
        'recorded fields are not a full event trace or actual GPU execution',
    ]
    (C / 'R022-S01-review-evidence.json').write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + '\n', encoding='utf8')
    print(json.dumps({'accepted': 'ENTRY_CONTRACT_WITH_LIMITS', 'poses': evidence['poses'],
                      'depths': shards, 'CPU_host_exceptions_preserved': True}))


if __name__ == '__main__':
    main()
