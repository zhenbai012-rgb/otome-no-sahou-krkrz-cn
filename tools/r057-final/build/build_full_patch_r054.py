"""Build the full-game patch.xp3 (r054): original patch + r054 title script + the
1440p title movie stored at `system/title_main.mp4`.

Why `system/` and not `movie/`:
  the full game's data.xp3 `startup.tjs` registers autopaths for
  `patch.xp3>`, `patch.xp3>system/`, `patch.xp3>system/reader/`,
  `patch.xp3>scenario/`, ... but NOT for `patch.xp3>movie/`.
  TVPGetPlacedPath("movie/title_main.mp4") therefore returns "" no matter what
  the archive contains, while any entry directly under `system/` resolves
  exactly like the scripts do.

Usage: python build_full_patch.py [--src ...] [--dst ...]
"""
import argparse
import hashlib
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
HANDOFF = os.path.abspath(os.path.join(HERE, '..', '..'))
DEFAULT_SRC = os.path.join(HERE, 'patch-original.xp3')
DEFAULT_DST = os.path.join(HERE, 'patch.xp3')
# ユーザー指定の 2560x1440 / 60fps 母版 (720p の再エンコードは使わない)。
MOVIE = os.path.join(HANDOFF, '06-title-video', 'build', 'movie', 'title_main.mp4')
KS_SRC = os.path.join(HERE, 'qlie_title.ks.src')
KS_OUT = os.path.join(HERE, 'qlie_title.ks')
REPACK = os.path.join(HERE, 'xp3_repack.py')
MOVIE_NAME = 'system/title_main.mp4'


def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(8 << 20), b''):
            h.update(b)
    return h.hexdigest()


def build_ks():
    text = open(KS_SRC, encoding='utf-8').read()
    data = text.encode('utf-16-le')
    with open(KS_OUT, 'wb') as fh:
        fh.write(b'\xff\xfe')
        fh.write(data)
    print('wrote %s (%d bytes)' % (KS_OUT, len(data) + 2))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--src', default=DEFAULT_SRC)
    ap.add_argument('--dst', default=DEFAULT_DST)
    ap.add_argument('--movie', default=MOVIE)
    args = ap.parse_args()
    for p in (args.src, args.movie, KS_SRC):
        if not os.path.isfile(p):
            raise SystemExit('missing ' + p)

    build_ks()
    cmd = [sys.executable, '-X', 'utf8', REPACK,
           '--src', args.src, '--dst', args.dst,
           '--replace', 'system/qlie_title.ks=' + KS_OUT,
           '--add', MOVIE_NAME + '=' + args.movie,
           '--verify', 'system/qlie_title.ks',
           '--verify', MOVIE_NAME]
    print(' '.join(cmd))
    subprocess.run(cmd, check=True)
    print('patch:', args.dst, os.path.getsize(args.dst), 'bytes sha256', sha(args.dst))
    print('ks  :', KS_OUT, os.path.getsize(KS_OUT), 'bytes sha256', sha(KS_OUT))
    print('movie:', args.movie, os.path.getsize(args.movie), 'bytes sha256', sha(args.movie))


if __name__ == '__main__':
    main()