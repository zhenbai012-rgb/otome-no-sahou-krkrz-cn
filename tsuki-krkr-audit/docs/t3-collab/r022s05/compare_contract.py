"""R022-S05 host contract evidence: frames/state/parameter order.

This compares the production TJS entry with a same-name TJS receiver on the
old 2017 host.  It is a TJS parameter-contract test, not native execution.
"""
import hashlib
import json
import struct
from pathlib import Path

AUDIT = Path(r'D:/Projects/tsuki-otome/tsuki-krkr-audit')
RUN = AUDIT / 'r019-work' / 'run'
OUT = AUDIT / 'r022s05-work'


def bmp(path: Path):
    d = path.read_bytes()
    off = struct.unpack_from('<I', d, 10)[0]
    w, h = struct.unpack_from('<ii', d, 18)
    bpp = struct.unpack_from('<H', d, 28)[0]
    td = h < 0
    h = abs(h)
    stride = w * 4
    raw = bytearray(stride * h)
    for y in range(h):
        s = off + (y if td else h - 1 - y) * stride
        raw[y * stride:(y + 1) * stride] = d[s:s + stride]
    return w, h, bpp, bytes(raw)


def cmp_frame(a: Path, b: Path):
    wa, ha, ba, pa = bmp(a)
    wb, hb, bb, pb = bmp(b)
    out = dict(a=str(a), b=str(b), shape=[wa, ha, ba, wb, hb, bb])
    if (wa, ha, ba) != (wb, hb, bb):
        out.update(equal=False, reason='shape')
        return out
    diff = [i for i in range(min(len(pa), len(pb))) if pa[i] != pb[i]]
    out.update(equal=not diff and len(pa) == len(pb), diff_bytes=len(diff),
               bytes=len(pa))
    if diff:
        i = diff[0]
        px = i // 4
        out.update(first=i, first_pixel=[px % wa, px // wa],
                   first_values=[list(pa[px * 4:px * 4 + 4]), list(pb[px * 4:px * 4 + 4])])
    al = pa[3::4]
    out['alpha'] = dict(min=min(al), max=max(al), zero=sum(1 for x in al if x == 0),
                        non255=sum(1 for x in al if x != 255))
    return out


def nums(text):
    return [float(x) for x in text.split(',')]


def qreg_from(record):
    return dict(rect=[int(x) for x in record['rect'].split(',')],
                quad=nums(record['quad']),
                clip=[int(x) for x in record['clip'].split(',')],
                opa=int(record['opa']), blend=int(record['blend']),
                srchash=record.get('srchash', ''))


def cmp_params(cpu_q, host_q):
    def norm(a):
        return dict(rect=[int(x) for x in a['rect'].split(',')],
                    clip=[int(x) for x in a['clip'].split(',')],
                    opa=int(a['opa']), blend=int(a['blend']),
                    quad=nums(a['pts']), srchash=a.get('srchash', ''))
    out = dict(cpu_calls=len(cpu_q), host_calls=len(host_q), ordered=True, mismatch=[])
    for i, (raw, b) in enumerate(zip(cpu_q, host_q)):
        a = norm(raw)
        bad = []
        if a['rect'] != b['rect']:
            bad.append('rect')
        if a['clip'] != b['clip']:
            bad.append('clip')
        if a['opa'] != b['opa']:
            bad.append('opa')
        if a['blend'] != b['blend']:
            bad.append('blend')
        if len(a['quad']) != len(b['quad']) or any(abs(x - y) > 1e-9 for x, y in zip(a['quad'], b['quad'])):
            bad.append('quad')
        if a['srchash'] and b['srchash'] and a['srchash'] != b['srchash']:
            bad.append('srchash')
        if bad:
            out['mismatch'].append(dict(index=i, fields=bad, cpu=raw, host=b))
    out['equal'] = len(cpu_q) == len(host_q) and not out['mismatch']
    return out


def main():
    s01 = json.loads((AUDIT / 'r022s01-work' / 'contract-results.json').read_text(encoding='utf-8'))
    s05 = json.loads((OUT / 'contract-results.json').read_text(encoding='utf-8'))
    report = dict(frames={}, params={}, states={})
    for pose in (4500, 9000):
        base = RUN / f'r022s01-new-off-{pose}' / 's01cap' / 'frame.bmp'
        rec = RUN / f'r022s01-new-rec-{pose}' / 's01cap' / 'frame.bmp'
        new = RUN / f'r022s05-new-quadstub-{pose}' / 's05cap' / 'frame.bmp'
        report['frames'][f'quadstub-{pose}'] = dict(
            vs_off=cmp_frame(base, new), vs_rec=cmp_frame(rec, new))
        cpu_q = [x for x in s01[f'new-off-{pose}']['trace'] if x['type'] == 'Q']
        host_q = [qreg_from(x) for x in s05[f'new-quadstub-{pose}']['qreg']]
        report['params'][f'quadstub-{pose}'] = cmp_params(cpu_q, host_q)
        keys = ('nodeIndex', 'nodes', 'clocks', 'sounds', 'mathRand', 'raster',
                'pixels', 'paint', 'resize', 'loads', 'shared')
        a = s01[f'new-off-{pose}']['state']
        b = s05[f'new-quadstub-{pose}']['state']
        report['states'][f'quadstub-{pose}'] = {k: [a.get(k), b.get(k)] for k in keys if a.get(k) != b.get(k)}
    for mode in ('missing', 'throw', 'zero'):
        base = RUN / 'r022s01-new-off-4500' / 's01cap' / 'frame.bmp'
        new = RUN / f'r022s05-new-{mode}-4500' / 's05cap' / 'frame.bmp'
        report['frames'][f'{mode}-4500'] = cmp_frame(base, new)
    (OUT / 'compare.json').write_text(json.dumps(report, ensure_ascii=False, indent=1), encoding='utf-8')
    print(json.dumps(report, ensure_ascii=False, indent=1))


if __name__ == '__main__':
    main()