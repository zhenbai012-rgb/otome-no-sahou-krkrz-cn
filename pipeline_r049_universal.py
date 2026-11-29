"""R049: universal runner APK (no media inside) + the game folder to copy to the phone.

APK  : rebuilt app (auto-entering launcher, localGameRoot lookup) + our engine library.
Folder: dist/TsukiOtome/{data.xp3,patch.xp3}  -- copy this folder to <sdcard>/TsukiOtome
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
PATCH_APK = A/'tsuki-krkr-audit/deliver/r046-launcher/TsukiOtome-Android-0.3.31-r046-launcher-Upgrade.apk'
V34 = Path('E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk')
NATIVE = ENV/'probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so'
LLVM_STRIP = ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe'
OUT = A/'tsuki-krkr-audit/deliver/r052-universal'
DIST = A/'dist/TsukiOtome'
VERSION = '0.3.38-r052'
CODE = 70
CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'
MEDIA = [f'part0{i}.bin' for i in range(8)]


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


def build_apk():
    OUT.mkdir(parents=True, exist_ok=True)
    native = OUT/'libkrkrz.so'
    native.write_bytes(NATIVE.read_bytes())
    subprocess.run([str(LLVM_STRIP), '--strip-unneeded', str(native)], check=True)
    nb = native.read_bytes()
    unsigned = OUT/'unsigned.apk'
    with zipfile.ZipFile(SRC) as src, zipfile.ZipFile(unsigned, 'w', allowZip64=True) as out:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/'):
                continue
            if info.filename == 'lib/arm64-v8a/libkrkrz.so':
                # the app declares extractNativeLibs=false: the library must stay
                # uncompressed (and 16 KB aligned by zipalign), otherwise Android
                # refuses the install with 'Failed to extract native libraries'.
                pinfo = zipfile.ZipInfo(info.filename, date_time=(2026, 11, 29, 0, 0, 0))
                pinfo.compress_type = zipfile.ZIP_STORED
                pinfo.external_attr = 0o644 << 16
                out.writestr(pinfo, nb)
                continue
            out.writestr(info, src.read(info))
    aligned = OUT/'aligned.apk'
    apk = OUT/f'TsukiOtome-Android-{VERSION}-Universal.apk'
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
    unsigned.unlink(); aligned.unlink()
    return apk, sha_bytes(nb)


def build_folder():
    DIST.mkdir(parents=True, exist_ok=True)
    data = DIST/'data.xp3'
    if not data.is_file() or data.stat().st_size != 4206065114:
        with zipfile.ZipFile(V34) as v34, open(data, 'wb') as dst:
            for part in MEDIA:
                with v34.open('assets/tsuki/' + part) as src:
                    while True:
                        chunk = src.read(8 << 20)
                        if not chunk:
                            break
                        dst.write(chunk)
        print('data.xp3 assembled', data.stat().st_size)
    with zipfile.ZipFile(PATCH_APK) as pa:
        patch = pa.read('assets/tsuki/part00.bin')
    (DIST/'patch.xp3').write_bytes(patch)
    return data, DIST/'patch.xp3'


def main():
    apk, native_sha = build_apk()
    data, patch = build_folder()
    assert data.stat().st_size == 4206065114, data.stat().st_size
    assert sha_file(data) == 'b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56'
    assert sha_file(patch) == sha_bytes((DIST/'patch.xp3').read_bytes())
    result = {
        'apk': str(apk), 'apk_sha256': sha_file(apk), 'apk_bytes': apk.stat().st_size,
        'version_code': CODE, 'version_name': VERSION,
        'native_sha256': native_sha,
        'game_folder': str(DIST),
        'data_xp3': {'bytes': data.stat().st_size, 'sha256': sha_file(data)},
        'patch_xp3': {'bytes': patch.stat().st_size, 'sha256': sha_file(patch)},
        'signature_verified': True, 'signing_cert_sha256': CERT,
        'alignment_16kb_verified': True,
        'usage': 'copy the TsukiOtome folder to <sdcard>/TsukiOtome, install the APK, tap the icon',
    }
    (OUT/'result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', 'utf8')
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()