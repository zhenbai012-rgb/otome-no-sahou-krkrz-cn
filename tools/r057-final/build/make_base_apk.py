"""Rebuild the r056 base APK with a new libkrkrz.so and/or a patched dex string.

Usage:
  python -X utf8 make_base_apk.py --src BASE.apk --native libkrkrz.so --dst OUT.apk
                                  [--dex old=new ...]

The dex patch is byte-for-byte: replacement must encode to the same UTF-8 length
so no offsets in the dex change.  Header checksum (adler32) and SHA-1 signature
are recomputed, which ART verifies on load.

Everything is re-signed with the same debug certificate as the released APKs.
"""
from __future__ import annotations
import argparse
import hashlib
import os
import struct
import subprocess
import sys
import zipfile
import zlib

ENV = r'D:\Dev\TsukiAndroid'
TOOLS = ENV + r'\sdk\build-tools\36.0.0'
JAVA = ENV + r'\jdk\jdk-21.0.13+9\bin\java.exe'
KEYSTORE = r'C:/Users/27828/.android/debug.keystore'
CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'
SCRATCH = r'E:\dsh-scratch\base-apk'


def sha_file(p: str) -> str:
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(8 << 20), b''):
            h.update(b)
    return h.hexdigest()


def fix_dex(data: bytes) -> bytes:
    assert data[:4] == b'dex\n', 'not a dex'
    body = bytearray(data)
    body[12:32] = hashlib.sha1(bytes(body[32:])).digest()
    body[8:12] = struct.pack('<I', zlib.adler32(bytes(body[12:])) & 0xffffffff)
    return bytes(body)


def patch_dex(data: bytes, pairs) -> tuple[bytes, int]:
    n = 0
    for old, new in pairs:
        ob = old.encode('utf-8')
        nb = new.encode('utf-8')
        if len(ob) != len(nb):
            raise SystemExit('dex replacement length differs: %r(%d) vs %r(%d)' % (old, len(ob), new, len(nb)))
        c = data.count(ob)
        if c != 1:
            raise SystemExit('expected exactly one %r in dex, found %d' % (old, c))
        data = data.replace(ob, nb)
        n += c
    return fix_dex(data), n


def run(args, name):
    env = dict(os.environ, JAVA_HOME=ENV + r'\jdk\jdk-21.0.13+9')
    r = subprocess.run([str(a) for a in args], capture_output=True, env=env)
    if r.returncode:
        raise SystemExit('%s failed: %s' % (name, (r.stdout + r.stderr).decode('utf8', 'replace')[-3000:]))
    return (r.stdout + r.stderr).decode('utf8', 'replace')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--src', required=True)
    ap.add_argument('--native', required=True)
    ap.add_argument('--dst', required=True)
    ap.add_argument('--dex', action='append', default=[])
    args = ap.parse_args()

    os.makedirs(SCRATCH, exist_ok=True)
    native = open(args.native, 'rb').read()
    pairs = [d.split('=', 1) for d in args.dex]
    unsigned = os.path.join(SCRATCH, 'unsigned.apk')
    aligned = os.path.join(SCRATCH, 'aligned.apk')
    for p in (unsigned, aligned):
        if os.path.exists(p):
            os.remove(p)

    print('native', len(native), hashlib.sha256(native).hexdigest())
    with zipfile.ZipFile(args.src) as src, zipfile.ZipFile(unsigned, 'w', allowZip64=True) as out:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/'):
                continue
            if info.filename == 'lib/arm64-v8a/libkrkrz.so':
                zi = zipfile.ZipInfo(info.filename, date_time=(2026, 11, 30, 10, 0, 0))
                zi.compress_type = zipfile.ZIP_STORED
                zi.external_attr = 0o644 << 16
                out.writestr(zi, native)
                print('replaced', info.filename, info.file_size, '->', len(native))
                continue
            data = src.read(info)
            if pairs and info.filename == 'classes3.dex':
                data, n = patch_dex(data, pairs)
                print('dex patched', info.filename, n, 'string(s)')
            out.writestr(info, data)

    run([TOOLS + r'\zipalign.exe', '-P', '16', '-f', '4', unsigned, aligned], 'align')
    os.remove(unsigned)
    run([JAVA, '-jar', TOOLS + r'\lib\apksigner.jar', 'sign',
         '--ks', KEYSTORE, '--ks-key-alias', 'androiddebugkey',
         '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true',
         '--v4-signing-enabled', 'false', '--out', args.dst, aligned], 'sign')
    os.remove(aligned)
    certs = run([TOOLS + r'\apksigner.bat', 'verify', '--print-certs', args.dst], 'verify')
    if CERT not in certs:
        raise SystemExit('cert mismatch\n' + certs)
    run([TOOLS + r'\zipalign.exe', '-c', '-P', '16', '4', args.dst], 'align-check')
    badging = run([TOOLS + r'\aapt2.exe', 'dump', 'badging', args.dst], 'badging')
    print([l for l in badging.splitlines() if l.startswith('package:')][0])
    print('dst', args.dst, os.path.getsize(args.dst), sha_file(args.dst))


if __name__ == '__main__':
    main()