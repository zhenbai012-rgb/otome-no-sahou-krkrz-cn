"""R053: rebuild the universal runner APK with the r053 libkrkrz.so.

Same shell/launcher as r052 (versionCode 70 / versionName 0.3.38-r052 inside the
manifest; only the native library changes), output renamed ...-r053-Universal.apk
so it cannot be confused with the r052 artifact.

Usage: python pipeline_r053_apk.py
"""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import zipfile

A = Path(r'D:\Projects\tsuki-otome')
ENV = Path('D:/Dev/TsukiAndroid')
TOOLS = ENV/'sdk/build-tools/36.0.0'
SRC = ENV/'r013-android/build/android/app/outputs/apk/debug/TsukiOtome-Android-R018-0.3.38-r052-debug.apk'
NATIVE = ENV/'probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so'
LLVM_STRIP = ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe'
OUT = A/'tsuki-krkr-audit/deliver/r053-titleloop'
VERSION = '0.3.38-r052'   # manifest version of the shell APK (kept: no shell rebuild)
CODE = 70
APK_NAME = 'TsukiOtome-Android-0.3.38-r053-Universal.apk'
CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'


def sha_bytes(b):
    return hashlib.sha256(b).hexdigest()


def sha_file(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for chunk in iter(lambda: f.read(8 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def run(args, name):
    env = dict(os.environ, JAVA_HOME=str(ENV/'jdk/jdk-21.0.13+9'), GRADLE_USER_HOME=str(ENV/'gradle-cache'))
    r = subprocess.run(list(map(str, args)), env=env, capture_output=True)
    (OUT/(name+'.log')).write_bytes(r.stdout + r.stderr)
    if r.returncode:
        raise RuntimeError(name + ': ' + (r.stdout+r.stderr).decode('utf8', 'replace')[-3000:])
    return r.stdout.decode('utf8', 'replace')


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    native = OUT/'libkrkrz.so'
    native.write_bytes(NATIVE.read_bytes())
    subprocess.run([str(LLVM_STRIP), '--strip-unneeded', str(native)], check=True)
    nb = native.read_bytes()
    print('libkrkrz.so stripped:', len(nb), 'sha256', sha_bytes(nb))

    unsigned = OUT/'unsigned.apk'
    with zipfile.ZipFile(SRC) as src, zipfile.ZipFile(unsigned, 'w', allowZip64=True) as out:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/'):
                continue
            if info.filename == 'lib/arm64-v8a/libkrkrz.so':
                # extractNativeLibs=false: the library must stay uncompressed and
                # 16 KB aligned by zipalign, otherwise install fails.
                pinfo = zipfile.ZipInfo(info.filename, date_time=(2026, 11, 29, 0, 0, 0))
                pinfo.compress_type = zipfile.ZIP_STORED
                pinfo.external_attr = 0o644 << 16
                out.writestr(pinfo, nb)
                continue
            out.writestr(info, src.read(info))

    aligned = OUT/'aligned.apk'
    apk = OUT/APK_NAME
    run([TOOLS/'zipalign.exe', '-P', '16', '-f', '4', unsigned, aligned], 'align')
    run([ENV/'jdk/jdk-21.0.13+9/bin/java.exe', '-jar', TOOLS/'lib/apksigner.jar', 'sign',
         '--ks', 'C:/Users/27828/.android/debug.keystore', '--ks-key-alias', 'androiddebugkey',
         '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true',
         '--v4-signing-enabled', 'false', '--out', apk, aligned], 'sign')
    assert CERT in run([TOOLS/'apksigner.bat', 'verify', '--print-certs', apk], 'signature')
    badging = run([TOOLS/'aapt2.exe', 'dump', 'badging', apk], 'badging')
    assert f"versionCode='{CODE}'" in badging and f"versionName='{VERSION}'" in badging
    run([TOOLS/'zipalign.exe', '-c', '-P', '16', '4', apk], 'alignment-check')
    unsigned.unlink()
    aligned.unlink()
    result = {
        'apk': str(apk), 'apk_sha256': sha_file(apk), 'apk_bytes': apk.stat().st_size,
        'shell_version_code': CODE, 'shell_version_name': VERSION,
        'native_sha256': sha_bytes(nb),
        'signature_verified': True, 'signing_cert_sha256': CERT,
    }
    (OUT/'result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', 'utf8')
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()