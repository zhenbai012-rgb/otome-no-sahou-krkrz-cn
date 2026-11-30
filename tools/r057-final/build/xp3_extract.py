"""List / extract individual entries from an XP3 v1 archive without loading the whole file."""
import argparse
import os
import struct
import sys
import zlib

MAGIC = b'XP3\r\n \n\x1a\x8bg\x01'


def parse_index(f):
    f.seek(0)
    if f.read(11) != MAGIC:
        raise SystemExit('Not XP3 v1')
    idx_off = struct.unpack('<Q', f.read(8))[0]
    f.seek(idx_off)
    flag, packed, plain = struct.unpack('<BQQ', f.read(17))
    if flag != 1 or plain > 128 * 1024 * 1024:
        raise SystemExit('Unsupported XP3 index')
    index = zlib.decompress(f.read(packed))
    if len(index) != plain:
        raise SystemExit('XP3 index length mismatch')
    records = []
    p = 0
    while p < len(index):
        tag = index[p:p + 4]
        size = struct.unpack_from('<Q', index, p + 4)[0]
        body = p + 12
        if tag == b'File':
            rec = {'segments': [], 'adler': 0}
            q = body
            while q < body + size:
                ktag = index[q:q + 4]
                ksize = struct.unpack_from('<Q', index, q + 4)[0]
                kbody = q + 12
                if ktag == b'info':
                    flags, original, archived, n = struct.unpack_from('<IQQH', index, kbody)
                    if flags:
                        raise SystemExit('Protected XP3 entry')
                    rec.update(name=index[kbody + 22:kbody + 22 + n * 2].decode('utf-16-le'),
                               size=original)
                elif ktag == b'segm':
                    for i in range(0, ksize, 28):
                        rec['segments'].append(struct.unpack_from('<IQQQ', index, kbody + i))
                elif ktag == b'adlr':
                    rec['adler'] = struct.unpack_from('<I', index, kbody)[0]
                q = kbody + ksize
            records.append(rec)
        p = body + size
    return records


def read_entry(f, rec):
    pieces = []
    for flags, offset, plain, packed in rec['segments']:
        f.seek(offset)
        piece = f.read(packed)
        if flags == 1:
            piece = zlib.decompress(piece)
        elif flags != 0:
            raise SystemExit('Unsupported segment flags')
        if len(piece) != plain:
            raise SystemExit('segment length mismatch for ' + rec['name'])
        pieces.append(piece)
    data = b''.join(pieces)
    if len(data) != rec['size']:
        raise SystemExit('size mismatch for ' + rec['name'])
    if rec['adler'] and (zlib.adler32(data) & 0xffffffff) != rec['adler']:
        raise SystemExit('adler mismatch for ' + rec['name'])
    return data


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--xp3', required=True)
    ap.add_argument('--list', action='store_true')
    ap.add_argument('--grep', default=None)
    ap.add_argument('--out', default=None, help='output directory for --get')
    ap.add_argument('--get', action='append', default=[])
    args = ap.parse_args()
    with open(args.xp3, 'rb') as f:
        recs = parse_index(f)
        if args.list or args.grep:
            for r in recs:
                if args.grep and args.grep.lower() not in r['name'].lower():
                    continue
                print('%12d  %s' % (r['size'], r['name']))
            return
        byname = {r['name']: r for r in recs}
        for name in args.get:
            if name not in byname:
                print('MISSING', name)
                continue
            data = read_entry(f, byname[name])
            dst = os.path.join(args.out or '.', name.replace('/', os.sep))
            os.makedirs(os.path.dirname(dst) or '.', exist_ok=True)
            with open(dst, 'wb') as fh:
                fh.write(data)
            print('wrote', dst, len(data))


if __name__ == '__main__':
    main()