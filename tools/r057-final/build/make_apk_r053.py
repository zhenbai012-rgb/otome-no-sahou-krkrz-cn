"""Swap libkrkrz.so into an existing APK, zipalign and sign (debug key)."""
import os
import subprocess
import sys
import zipfile
from pathlib import Path

ENV = Path('D:/Dev/TsukiAndroid')
TOOLS = ENV / 'sdk/build-tools/36.0.0'
JAVA = ENV / 'jdk/jdk-21.0.13+9/bin/java.exe'
JAVA_HOME = str(ENV / 'jdk/jdk-21.0.13+9')


def run(args):
    r = subprocess.run([str(a) for a in args], capture_output=True, text=True,
                       env=dict(os.environ, JAVA_HOME=JAVA_HOME))
    if r.returncode:
        raise SystemExit(f'{args[0]} failed: {r.stdout}\n{r.stderr}')
    return r.stdout + r.stderr


def swap(base, lib, out):
    nb = Path(lib).read_bytes()
    assert nb[:4] == b'\x7fELF'
    unsigned = Path(out).with_suffix('.unsigned.apk')
    aligned = Path(out).with_suffix('.aligned.apk')
    with zipfile.ZipFile(base) as src, zipfile.ZipFile(unsigned, 'w', allowZip64=True) as dst:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/'):
                continue
            if info.filename == 'lib/arm64-v8a/libkrkrz.so':
                pinfo = zipfile.ZipInfo(info.filename, date_time=(2026, 11, 29, 0, 0, 0))
                pinfo.compress_type = zipfile.ZIP_STORED
                pinfo.external_attr = 0o644 << 16
                dst.writestr(pinfo, nb)
                continue
            dst.writestr(info, src.read(info))
    run([TOOLS / 'zipalign.exe', '-P', '16', '-f', '4', unsigned, aligned])
    run([JAVA, '-jar', TOOLS / 'lib/apksigner.jar', 'sign',
         '--ks', 'C:/Users/27828/.android/debug.keystore', '--ks-key-alias', 'androiddebugkey',
         '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true',
         '--v4-signing-enabled', 'false', '--out', out, aligned])
    run([TOOLS / 'zipalign.exe', '-c', '-P', '16', '4', out])
    unsigned.unlink()
    aligned.unlink()
    print('built', out, Path(out).stat().st_size)


if __name__ == '__main__':
    if len(sys.argv) != 4:
        raise SystemExit('usage: make_apk.py <base.apk> <libkrkrz.so> <out.apk>')
    swap(sys.argv[1], sys.argv[2], sys.argv[3])