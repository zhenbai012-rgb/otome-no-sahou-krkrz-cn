import json
import struct
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parents[2]
OUT = AUDIT / 'r022s01-work'
RUN = AUDIT / 'r019-work' / 'run'
R = json.loads((OUT / 'contract-results.json').read_text(encoding='utf-8'))


def frame_path(key: str) -> Path:
    return RUN / f'r022s01-{key}' / 's01cap' / 'frame.bmp'


def bmp(path: Path):
    data = path.read_bytes()
    off = struct.unpack_from('<I', data, 10)[0]
    w, h = struct.unpack_from('<ii', data, 18)
    bpp = struct.unpack_from('<H', data, 28)[0]
    return w, abs(h), bpp, data[off:]


def cmp_frame(a: Path, b: Path):
    wa, ha, ba, pa = bmp(a)
    wb, hb, bb, pb = bmp(b)
    res = dict(a=a.name, b=b.name, wa=wa, ha=ha, bpp=ba, equal=False)
    if (wa, ha, ba) != (wb, hb, bb) or len(pa) != len(pb):
        res['reason'] = 'shape'
        return res
    diff = [i for i in range(len(pa)) if pa[i] != pb[i]]
    res['diff_bytes'] = len(diff)
    res['equal'] = not diff
    if diff:
        px = diff[0] // 4
        res['first_pixel'] = [px % wa, px // wa]
        o = px * 4
        res['first_bgra'] = [list(pa[o:o + 4]), list(pb[o:o + 4])]
    al = pa[3::4]
    res['alpha'] = dict(min=min(al), max=max(al), non255=sum(1 for x in al if x != 255),
                        zero=sum(1 for x in al if x == 0))
    return res


def norm_trace(rec):
    d = {k: rec.get(k) for k in ('type', 'node', 'sak', 'rect', 'mat', 'opa', 'blend', 'clip', 'pts')}
    d['srchash'] = rec.get('srchash', '') if rec.get('sak') == '1' else ''
    return d


def norm_reg(rec):
    return {k: rec.get(k) for k in ('node', 'rect', 'mat', 'opa', 'blend', 'clip', 'quad', 'pts', 'srchash')}


def compare_traces(a, b):
    ta, tb = a['trace'], b['trace']
    out = dict(count_a=len(ta), count_b=len(tb), equal=False)
    if len(ta) != len(tb):
        out['reason'] = 'count'
        return out
    diffs = []
    for i, (x, y) in enumerate(zip(ta, tb)):
        nx, ny = norm_trace(x), norm_trace(y)
        if nx != ny:
            diffs.append(dict(index=i, a=nx, b=ny))
            if len(diffs) >= 3:
                break
    out['equal'] = not diffs
    out['diffs'] = diffs
    return out


def compare_state(a, b):
    fields = ('nodeIndex', 'nodes', 'clocks', 'sounds', 'mathRand', 'raster', 'pixels',
              'paint', 'resize', 'loads', 'shared')
    out = {f: [a['state'].get(f), b['state'].get(f)] for f in fields}
    out['equal'] = all(v[0] == v[1] for v in out.values())
    return out


def reg_vs_trace(rec):
    traces = [t for t in rec['trace'] if t.get('sak') == '1']
    regs = rec['reg']
    out = dict(trace_sak=len(traces), regs=len(regs), equal=False, diffs=[])
    if len(traces) != len(regs):
        out['reason'] = 'count'
        return out
    for i, (t, g) in enumerate(zip(traces, regs)):
        expect_type = 'Q' if g.get('quad') == '1' else 'E'
        checks = dict(
            type=t.get('type') == expect_type,
            node=t.get('node') == g.get('node'),
            rect=t.get('rect') == g.get('rect'),
            mat=t.get('mat') == g.get('mat'),
            opa=t.get('opa') == g.get('opa'),
            blend=t.get('blend') == g.get('blend'),
            clip=t.get('clip') == g.get('clip'),
            pts=t.get('pts') == g.get('pts'),
            srchash=t.get('srchash') == g.get('srchash'),
        )
        if not all(checks.values()):
            out['diffs'].append(dict(index=i, checks=checks,
                                     trace=t, reg=g))
            if len(out['diffs']) >= 3:
                break
    out['equal'] = not out['diffs']
    return out


def main():
    report = dict(poses={}, negative={}, throwing={}, probe={})
    for pose in (4500, 9000):
        before = R[f'before-off-{pose}']
        new_off = R[f'new-off-{pose}']
        new_rec = R[f'new-rec-{pose}']
        report['poses'][str(pose)] = dict(
            before_state=before['state'], new_off_state=new_off['state'],
            new_rec_state=new_rec['state'],
            state_before_vs_new=compare_state(before, new_off),
            state_off_vs_rec=compare_state(new_off, new_rec),
            frame_before_vs_off=cmp_frame(frame_path(f'before-off-{pose}'), frame_path(f'new-off-{pose}')),
            frame_before_vs_rec=cmp_frame(frame_path(f'before-off-{pose}'), frame_path(f'new-rec-{pose}')),
            frame_off_vs_rec=cmp_frame(frame_path(f'new-off-{pose}'), frame_path(f'new-rec-{pose}')),
            trace_before_vs_off=compare_traces(before, new_off),
            trace_before_vs_rec=compare_traces(before, new_rec),
            trace_off_vs_rec=compare_traces(new_off, new_rec),
            reg_vs_trace=reg_vs_trace(new_rec),
        )
    neg = R['new-neg-4500']
    report['negative'] = dict(
        counts=neg['neg'],
        reg_records=len(neg['reg']),
        trace_sak=sum(1 for t in neg['trace'] if t.get('sak') == '1'),
        frame_vs_rec=cmp_frame(frame_path('new-neg-4500'), frame_path('new-rec-4500')),
    )
    thr = R['new-throw-4500']
    report['throwing'] = dict(
        reg_records=len(thr['reg']), trace_sak=sum(1 for t in thr['trace'] if t.get('sak') == '1'),
        frame_vs_off=cmp_frame(frame_path('new-throw-4500'), frame_path('new-off-4500')),
        state_vs_off=compare_state(thr, R['new-off-4500']),
    )
    # alpha probe: exactly one 0x80 alpha pixel in a 4x4 dfAlpha layer
    probe = RUN / 'r022s01-new-rec-4500' / 's01cap' / 'probe.bmp'
    w, h, bpp, px = bmp(probe)
    alphas = list(px[3::4])
    report['probe'] = dict(w=w, h=h, bpp=bpp, alpha_values=sorted(set(alphas)),
                           has_128=128 in alphas, count_128=alphas.count(128))
    (OUT / 'contract-compare.json').write_text(json.dumps(report, ensure_ascii=False, indent=1), encoding='utf-8')
    print(json.dumps(report, ensure_ascii=False, indent=1))


if __name__ == '__main__':
    main()