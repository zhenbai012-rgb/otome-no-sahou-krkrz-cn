"""Build r056 patch.xp3: r055 + the reworked credit row (system/config.ks).

Only `system/config.ks` changes in this round; everything else is copied from
the r055 archive, so the title movie / UI fixes stay byte-identical.

Usage: python -X utf8 build_patch.py [--src patch-r055.xp3] [--dst ../patch.xp3]
"""
import argparse
import hashlib
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPACK = os.path.join(HERE, 'xp3_repack.py')
DEFAULT_SRC = os.path.join(HERE, 'patch-r055.xp3')
DEFAULT_DST = os.path.abspath(os.path.join(HERE, '..', 'patch.xp3'))
SCRIPT = ('system/config.ks', os.path.join(HERE, 'config.ks.src'))


def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(8 << 20), b''):
            h.update(b)
    return h.hexdigest()


def encode(src, dst):
    text = open(src, encoding='utf-8').read().replace('\r\n', '\n')
    with open(dst, 'wb') as fh:
        fh.write(b'\xff\xfe')
        fh.write(text.encode('utf-16-le'))
    print('wrote %s (%d bytes, utf-16le+bom)' % (dst, os.path.getsize(dst)))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--src', default=DEFAULT_SRC)
    ap.add_argument('--dst', default=DEFAULT_DST)
    args = ap.parse_args()
    for p in (args.src, SCRIPT[1]):
        if not os.path.isfile(p):
            raise SystemExit('missing ' + p)
    name, src = SCRIPT
    out = os.path.join(HERE, os.path.basename(name))
    encode(src, out)
    cmd = [sys.executable, '-X', 'utf8', REPACK, '--src', args.src, '--dst', args.dst,
           '--replace', name + '=' + out, '--verify', name,
           '--verify', 'system/title_main.mp4', '--verify', 'system/sysbuttons.ks',
           '--verify', 'system/qlie_title.ks']
    subprocess.run(cmd, check=True)
    print('patch:', args.dst, os.path.getsize(args.dst), 'bytes sha256', sha(args.dst))
    print('src  :', src, 'sha256', sha(src))


if __name__ == '__main__':
    main()