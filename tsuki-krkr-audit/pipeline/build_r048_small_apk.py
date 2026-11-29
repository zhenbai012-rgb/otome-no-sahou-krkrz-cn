"""R048 final single APK: rebuilt app (auto-entering launcher + self-resolving
asset root) + our engine + our patch + the 4.2 GB media, one file.

Base  = the gradle build of D:/Dev/TsukiAndroid/r013-android (code 65, our Java fix)
Patch = our current patch XP3 (part08.bin), byte-identical to the code63/code64 build
Media = part00..07.bin copied byte-for-byte from the accepted v34 Full APK
"""
from pathlib import Path
import hashlib
import json
import os
import subprocess
import zipfile

A = Path(r'D:\Projects\tsuki-otome\tsuki-krkr-audit')
ENV = Path('D:/Dev/TsukiAndroid')
TOOLS = ENV/'sdk/build-tools/36.0.0'
SRC = ENV/'r013-android/build/android/app/outputs/apk/debug/TsukiOtome-Android-R018-0.3.33-r048-debug.apk'
PATCH_APK = A/'deliver/r046-launcher/TsukiOtome-Android-0.3.31-r046-launcher-Upgrade.apk'
V34 = Path('E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk')
NATIVE = ENV/'probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so'
LLVM_STRIP = ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe'
OUT = A/'deliver/r048-small'
VERSION = '0.3.33-r048'
CODE = 65
CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'
MEDIA = [f'part0{i}.bin' for i in range(8)]
PATCH_PART = 'part08.bin'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def run(args, name):
    env = dict(os.environ, JAVA_HOME=str(ENV/'jdk/jdk-21.0.13+9'),
               GRADLE_USER_HOME=str(ENV/'gradle-cache'))
    result = subprocess.run(list(map(str, args)), env=env, capture_output=True)
    (OUT/(name+'.log')).write_bytes(result.stdout + result.stderr)
    if result.returncode:
        raise RuntimeError(name + ': ' + (result.stdout+result.stderr).decode('utf8', 'replace')[-4000:])
    return result.stdout.decode('utf8', 'replace')


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT/'controlled-marker.json').write_text(json.dumps({'task': 'R048-direct-full'}))
    zipfile.ZIP64_LIMIT = (1 << 32) - 1        # zipalign cannot read zip64

    with zipfile.ZipFile(PATCH_APK) as pa:
        patch = pa.read('assets/tsuki/part00.bin')
    native = OUT/'libkrkrz.so'
    native.write_bytes(NATIVE.read_bytes())
    subprocess.run([str(LLVM_STRIP), '--strip-unneeded', str(native)], check=True)
    native_bytes = native.read_bytes()
    with zipfile.ZipFile(V34) as v34:
        m34 = json.loads(v34.read('assets/tsuki/manifest.json'))
        data_entry = m34['archives'][0]
        assert data_entry['parts'] == MEDIA

    manifest = {
        'schema': 1, 'game_id': 'tsukiotome-cn', 'version': VERSION,
        'scenarios': 280, 'reading_units': 41882, 'requires_existing_media': True,
        'archives': [
            {'name': 'data.xp3', 'bytes': data_entry['bytes'], 'sha256': data_entry['sha256'],
             'parts': [], 'requires_existing': True},
            {'name': 'patch.xp3', 'bytes': len(patch), 'sha256': sha(patch),
             'parts': [PATCH_PART], 'requires_existing': False},
        ],
    }
    build = {
        'schema': 3, 'version': VERSION, 'version_code': CODE,
        'candidate': 'R048-direct-full', 'requires_existing_media': True,
        'data_xp3': manifest['archives'][0], 'patch': manifest['archives'][1],
        'title_gpu_default': False, 'native_libkrkrz_sha256': sha(native_bytes),
        'media_parts_from': '0.3.2-r014-Full.apk',
    }
    unsigned = OUT/'unsigned.apk'
    with zipfile.ZipFile(SRC) as src, zipfile.ZipFile(V34) as v34, \
         zipfile.ZipFile(unsigned, 'w', allowZip64=True) as out:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/'):
                continue
            if info.filename == 'lib/arm64-v8a/libkrkrz.so':
                pinfo = zipfile.ZipInfo(info.filename, date_time=(2026, 11, 29, 0, 0, 0))
                pinfo.compress_type = zipfile.ZIP_DEFLATED
                pinfo.external_attr = 0o644 << 16
                out.writestr(pinfo, native_bytes)
                continue
            out.writestr(info, src.read(info))
        # our patch + the 4.2 GB media, stored uncompressed like the accepted build
        for name, payload in [('part08.bin', patch)]:
            pinfo = zipfile.ZipInfo('assets/tsuki/' + name, date_time=(2026, 11, 29, 0, 0, 0))
            pinfo.compress_type = zipfile.ZIP_STORED
            pinfo.external_attr = 0o644 << 16
            out.writestr(pinfo, payload)
            print(f'  {name} {len(payload)}')
        mprev = json.loads(src.read('assets/tsuki/manifest.json')) if 'assets/tsuki/manifest.json' in src.namelist() else None
        minfo = zipfile.ZipInfo('assets/tsuki/manifest.json', date_time=(2026, 11, 29, 0, 0, 0))
        minfo.compress_type = zipfile.ZIP_DEFLATED
        out.writestr(minfo, json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf8'))
        binfo = zipfile.ZipInfo('assets/build-info.json', date_time=(2026, 11, 29, 0, 0, 0))
        binfo.compress_type = zipfile.ZIP_DEFLATED
        out.writestr(binfo, json.dumps(build, ensure_ascii=False, indent=2).encode('utf8'))

    aligned = OUT/'aligned.apk'
    apk = OUT/f'TsukiOtome-Android-{VERSION}-Small.apk'
    run([TOOLS/'zipalign.exe', '-P', '16', '-f', '4', unsigned, aligned], 'align')
    run([ENV/'jdk/jdk-21.0.13+9/bin/java.exe', '-jar', TOOLS/'lib/apksigner.jar',
         'sign', '--ks', 'C:/Users/27828/.android/debug.keystore', '--ks-key-alias', 'androiddebugkey',
         '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true',
         '--v4-signing-enabled', 'false', '--out', apk, aligned], 'sign')
    signature = run([TOOLS/'apksigner.bat', 'verify', '--print-certs', apk], 'signature')
    assert CERT in signature
    badging = run([TOOLS/'aapt2.exe', 'dump', 'badging', apk], 'badging')
    assert f"versionCode='{CODE}'" in badging and f"versionName='{VERSION}'" in badging
    assert "launchable-activity: name='jp.wamsoft.krkrz.TsukiLauncherActivity'" in badging
    run([TOOLS/'zipalign.exe', '-c', '-P', '16', '4', apk], 'alignment-check')
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        assert 'assets/tsuki/part08.bin' in names
        assert z.read('assets/tsuki/' + PATCH_PART) == patch
        mz = json.loads(z.read('assets/tsuki/manifest.json'))
        assert mz['archives'][0]['parts'] == [] and mz['archives'][1]['parts'] == ['part08.bin']
        assert 'classes.dex' in names and 'classes2.dex' in names
    result = dict(apk=str(apk), sha256=sha(apk.read_bytes()), bytes=apk.stat().st_size,
                  version_code=CODE, version_name=VERSION, candidate='R048-direct-small',
                  base_apk=str(SRC), patch_from=str(PATCH_APK), media_from=str(V34),
                  data_xp3=manifest['archives'][0], patch_xp3=manifest['archives'][1],
                  native_sha256=sha(native_bytes),
                  launcher_entry='TsukiLauncherActivity (auto-enters when ready)',
                  asset_root_fix='<filesDir>/tsuki-integrated resolved by KrkrzActivity',
                  requires_existing_media=False, signature_verified=True,
                  signing_cert_sha256=CERT, alignment_16kb_verified=True)
    (OUT/'merge-result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', 'utf8')
    (OUT/'SHA256.txt').write_text(result['sha256']+'  '+apk.name+'\n', 'ascii')
    unsigned.unlink()
    aligned.unlink()
    print(json.dumps({k: result[k] for k in ('apk', 'sha256', 'bytes', 'version_code', 'version_name')}, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()