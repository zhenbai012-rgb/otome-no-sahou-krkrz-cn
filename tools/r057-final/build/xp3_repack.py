"""Streaming XP3 v1 repacker: replace/add/remove entries without loading the archive.

Keeps every untouched entry byte-identical (compressed segments are copied as-is),
so a 4.2 GB archive can be patched with a few MB of extra RAM.

Usage:
  python xp3_repack.py --src in.xp3 --dst out.xp3 \
      --replace system/qlie_title.ks=path/to/qlie_title.ks \
      --add movie/title_main.mp4=path/to/title_main.mp4 \
      --remove movie/company.mp4 --remove movie/title_intro.png \
      --verify system/qlie_title.ks --verify movie/title_main.mp4
"""
import argparse
import os
import struct
import sys
import zlib

MAGIC = b'XP3\r\n \n\x1a\x8bg\x01'
CHUNK = 8 << 20


def parse_index(f):
    f.seek(0)
    if f.read(11) != MAGIC:
        raise ValueError('Not XP3 v1')
    idx_off = struct.unpack('<Q', f.read(8))[0]
    f.seek(idx_off)
    flag, packed, plain = struct.unpack('<BQQ', f.read(17))
    if flag != 1 or plain > 128 * 1024 * 1024:
        raise ValueError('Unsupported XP3 index')
    index = zlib.decompress(f.read(packed))
    if len(index) != plain:
        raise ValueError('XP3 index length mismatch')

    def blocks(blob, base=0):
        p = base
        while p < len(blob):
            tag = blob[p:p + 4]
            size = struct.unpack_from('<Q', blob, p + 4)[0]
            if p + 12 + size > len(blob):
                raise ValueError('Truncated XP3 block')
            yield tag, p + 12, size
            p += 12 + size

    records = []
    p = 0
    while p < len(index):
        tag = index[p:p + 4]
        size = struct.unpack_from('<Q', index, p + 4)[0]
        body = p + 12
        if tag != b'File':
            p = body + size
            continue
        rec = {'segments': [], 'adler': None}
        q = body
        while q < body + size:
            ktag = index[q:q + 4]
            ksize = struct.unpack_from('<Q', index, q + 4)[0]
            kbody = q + 12
            if ktag == b'info':
                flags, original, archived, n = struct.unpack_from('<IQQH', index, kbody)
                if flags:
                    raise ValueError('Protected XP3 entry')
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


def copy_range(src, dst, offset, length):
    src.seek(offset)
    left = length
    while left:
        buf = src.read(min(CHUNK, left))
        if not buf:
            raise IOError('Unexpected EOF copying entry data')
        dst.write(buf)
        left -= len(buf)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--src', required=True)
    ap.add_argument('--dst', required=True)
    ap.add_argument('--replace', action='append', default=[], metavar='NAME=PATH')
    ap.add_argument('--add', action='append', default=[], metavar='NAME=PATH')
    ap.add_argument('--remove', action='append', default=[], metavar='NAME')
    ap.add_argument('--verify', action='append', default=[], metavar='NAME')
    args = ap.parse_args()

    repl = {}
    expected = {}
    for spec in args.replace + args.add:
        name, path = spec.split('=', 1)
        with open(path, 'rb') as fh:
            repl[name] = fh.read()
        expected[name] = repl[name]
    removes = set(args.remove)

    src_size = os.path.getsize(args.src)
    with open(args.src, 'rb') as src, open(args.dst, 'wb') as dst:
        records = parse_index(src)
        names = set(r['name'] for r in records)
        added_names = set(s.split('=', 1)[0] for s in args.add)
        for name in added_names:
            if name in names:
                raise SystemExit('refusing --add for existing entry ' + name)
        dst.write(MAGIC)
        dst.write(b'\0' * 8)
        out = []
        for rec in records:
            name = rec['name']
            if name in removes:
                print('remove %-40s %12d' % (name, rec['size']))
                continue
            if name in repl:
                data = repl.pop(name)
                off = dst.tell()
                dst.write(data)
                segs = [(0, off, len(data), len(data))]
                out.append({'name': name, 'size': len(data), 'segments': segs,
                            'adler': zlib.adler32(data) & 0xffffffff})
                print('replace %-39s %12d' % (name, len(data)))
                continue
            else:
                offs = []
                pos = dst.tell()
                for flags, offset, plain, packed in rec['segments']:
                    offs.append([flags, pos, plain, packed])
                    copy_range(src, dst, offset, packed)
                    pos += packed
                segs = [tuple(s) for s in offs]
            out.append({'name': name, 'size': rec['size'],
                        'segments': segs, 'adler': rec['adler']})
        # entries that were --add'ed but did not exist yet
        for name, data in repl.items():
            off = dst.tell()
            dst.write(data)
            out.append({'name': name, 'size': len(data),
                        'segments': [(0, off, len(data), len(data))],
                        'adler': zlib.adler32(data) & 0xffffffff})
            print('add     %-39s %12d' % (name, len(data)))

        idx_off = dst.tell()
        parts = []
        for rec in out:
            info = struct.pack('<IQQH', 0, rec['size'], sum(s[3] for s in rec['segments']),
                               len(rec['name'].encode('utf-16-le')) // 2)
            info += rec['name'].encode('utf-16-le')
            segm = b''.join(struct.pack('<IQQQ', *s) for s in rec['segments'])
            adlr = struct.pack('<I', rec['adler'] or 0)
            block = (b'info' + struct.pack('<Q', len(info)) + info +
                     b'segm' + struct.pack('<Q', len(segm)) + segm +
                     b'adlr' + struct.pack('<Q', len(adlr)) + adlr)
            parts.append(b'File' + struct.pack('<Q', len(block)) + block)
        index = b''.join(parts)
        packed = zlib.compress(index, 9)
        dst.write(struct.pack('<BQQ', 1, len(packed), len(index)) + packed)
        dst.seek(11)
        dst.write(struct.pack('<Q', idx_off))
        dst.flush()
    print('wrote', args.dst, os.path.getsize(args.dst), 'bytes from', src_size)
    print('entries:', len(out))

    if os.path.getsize(args.dst) > 1500 * 1024 * 1024:
        print('skip the memory-heavy self check for large archive')
        return
    # Self-check with the independent reader (loads the archive, so only use it
    # on the small test dataset; big archives get spot checks separately).
    sys.path.insert(0, r'D:\Projects\tsuki-otome\tsuki-krkr-audit\pipeline')
    from xp3_reader import XP3Reader
    with open(args.dst, 'rb') as fh:
        data = fh.read()
    rd = XP3Reader(data)
    print('verify: entries', len(rd.files), 'expected', len(out))
    for name in args.verify:
        blob = rd.read(name)
        same = (name in expected and blob == expected[name])
        print('verify %-40s %12d %s' % (name, len(blob), 'OK' if same else 'content differs'))


if __name__ == '__main__':
    main()