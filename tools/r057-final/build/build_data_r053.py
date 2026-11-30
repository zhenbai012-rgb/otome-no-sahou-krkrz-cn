"""Rebuild the r053 test data.xp3: inject system/qlie_title.ks (UTF-16LE) into the
r052 test dataset (streaming, so a 4.2 GB archive could be used too).

  python build_data.py [--src ...] [--dst ...]

Defaults point at the r052 handoff dataset and the r053 delivery folder.
"""
import argparse
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
HANDOFF = os.path.abspath(os.path.join(HERE, '..', '..'))
DEFAULT_SRC = os.path.join(HANDOFF, '07-title-video-only', 'data.xp3')
DEFAULT_DST = os.path.join(HANDOFF, '08-title-loop-fix', 'data.xp3')
KS_SRC = os.path.join(HERE, 'qlie_title.ks.src')
KS_OUT = os.path.join(HERE, 'qlie_title.ks')
REPACK = os.path.join(HERE, 'xp3_repack.py')
# The title movie the user wants: the 2560x1440 / 60fps master (not the 720p
# transcode). The layer path copies 1:1, so the engine downscales it to the
# primary layer size in the decoder (SetLayerTargetSize).
MOVIE = os.path.join(HANDOFF, '06-title-video', 'build', 'movie', 'title_main.mp4')


def build_ks():
    text = open(KS_SRC, encoding='utf-8').read()
    data = text.encode('utf-16-le')
    with open(KS_OUT, 'wb') as fh:
        fh.write(b'\xff\xfe')
        fh.write(data)
    print('wrote %s (%d bytes, %d chars)' % (KS_OUT, len(data) + 2, len(text)))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--src', default=DEFAULT_SRC)
    ap.add_argument('--dst', default=DEFAULT_DST)
    ap.add_argument('--movie', default=MOVIE)
    args = ap.parse_args()

    build_ks()
    for p in (args.src, args.movie):
        if not os.path.isfile(p):
            raise SystemExit('missing source: ' + p)
    cmd = [sys.executable, '-X', 'utf8', REPACK,
           '--src', args.src, '--dst', args.dst,
           '--replace', 'system/qlie_title.ks=' + KS_OUT,
           '--replace', 'movie/title_main.mp4=' + args.movie,
           '--verify', 'system/qlie_title.ks',
           '--verify', 'movie/title_main.mp4']
    print(' '.join(cmd))
    subprocess.run(cmd, check=True)


if __name__ == '__main__':
    main()