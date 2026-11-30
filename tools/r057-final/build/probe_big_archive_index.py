"""Parse the tail slice of the big data.xp3 index (read via adb tail -c)."""
import json
import os
import struct
import sys
import zlib

TAIL = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'full_idx2.bin')
TOTAL = 4206065114
IDX_OFF = 4204986820


def main():
    blob = open(TAIL, 'rb').read()
    base = TOTAL - len(blob)
    pos = IDX_OFF - base
    flag, packed, plain = struct.unpack_from('<BQQ', blob, pos)
    print('flag', flag, 'packed', packed, 'plain', plain)
    idx = zlib.decompress(blob[pos + 17:pos + 17 + packed])
    print('index bytes', len(idx))
    recs = []
    p = 0
    while p < len(idx):
        tag = idx[p:p + 4]
        size = struct.unpack_from('<Q', idx, p + 4)[0]
        body = p + 12
        if tag != b'File':
            p = body + size
            continue
        rec = {'segments': [], 'adler': 0}
        q = body
        while q < body + size:
            ktag = idx[q:q + 4]
            ksize = struct.unpack_from('<Q', idx, q + 4)[0]
            kbody = q + 12
            if ktag == b'info':
                flags, original, archived, n = struct.unpack_from('<IQQH', idx, kbody)
                rec.update(name=idx[kbody + 22:kbody + 22 + n * 2].decode('utf-16-le'),
                           size=original, flags=flags)
            elif ktag == b'segm':
                for i in range(0, ksize, 28):
                    rec['segments'].append(struct.unpack_from('<IQQQ', idx, kbody + i))
            elif ktag == b'adlr':
                rec['adler'] = struct.unpack_from('<I', idx, kbody)[0]
            q = kbody + ksize
        recs.append(rec)
        p = body + size
    print('entries', len(recs))
    with open(os.path.join(os.path.dirname(TAIL), 'full_index.json'), 'w', encoding='utf-8') as fh:
        json.dump([{'name': r['name'], 'size': r['size'], 'flags': r['flags'],
                    'segments': r['segments']} for r in recs], fh, ensure_ascii=False)
    roots = {}
    for r in recs:
        top = r['name'].split('/')[0] if '/' in r['name'] else '(root)'
        roots[top] = roots.get(top, 0) + 1
    for k, v in sorted(roots.items()):
        print('%6d  %s' % (v, k))
    print('--- root files ---')
    for r in recs:
        if '/' not in r['name']:
            print('  %10d %s' % (r['size'], r['name']))
    print('--- movie ---')
    for r in recs:
        if r['name'].startswith('movie/'):
            print('  %12d %s' % (r['size'], r['name']))


if __name__ == '__main__':
    main()