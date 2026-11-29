"""R047: single-APK full build (media inside, launcher-entry, install-and-play).

Base = the launcher-entry build (code63), which already carries our DEX, native
library and patch archive.  The 4.2 GB media is added as eight 512 MiB parts
copied byte-for-byte from the accepted v34 Full APK, and the embedded manifest is
rewritten to concatenate them into data.xp3 on first launch (requires_existing
false), so a fresh device needs nothing else.
"""
from pathlib import Path
import hashlib
import json
import os
import shutil
import subprocess
import zipfile

A = Path(__file__).resolve().parents[1]
ROOT = A.parent
ENV = Path('D:/Dev/TsukiAndroid')
TOOLS = ENV / 'sdk/build-tools/36.0.0'
SRC = A/'deliver/r047-shell/TsukiOtome-Android-0.3.32-r047-full-Upgrade.apk'
V34 = Path('E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk')
OUT = A/'deliver/r047-full'
VERSION = '0.3.32-r047-full'
CODE = 64
CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'
PARTS = [f'part0{i}.bin' for i in range(8)]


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
    # Android's zipalign cannot read zip64.  The accepted v34 Full APK is 4.25 GB
    # (below 4 GiB) and uses 32-bit offsets, so lift CPython's 2 GiB threshold to
    # keep the archive non-zip64, exactly like the accepted build.
    zipfile.ZIP64_LIMIT = (1 << 32) - 1

    OUT.mkdir(parents=True, exist_ok=True)
    (OUT/'controlled-marker.json').write_text(json.dumps({'task': 'R047-full-single-apk'}))
    with zipfile.ZipFile(SRC) as z:
        manifest = json.loads(z.read('assets/tsuki/manifest.json'))
        build = json.loads(z.read('assets/build-info.json'))
        patch = manifest['archives'][1]
        patch_bytes, patch_sha = patch['bytes'], patch['sha256']
    with zipfile.ZipFile(V34) as v34:
        m34 = json.loads(v34.read('assets/tsuki/manifest.json'))
        data_entry = m34['archives'][0]
        assert data_entry['name'] == 'data.xp3' and data_entry['parts'] == PARTS

    manifest['version'] = VERSION
    manifest['requires_existing_media'] = False
    manifest['archives'] = [
        {'name': 'data.xp3', 'bytes': data_entry['bytes'], 'sha256': data_entry['sha256'],
         'parts': PARTS, 'requires_existing': False},
        {'name': 'patch.xp3', 'bytes': patch_bytes, 'sha256': patch_sha,
         'parts': ['part00.bin'], 'requires_existing': False},
    ]
    # part00.bin in our build is the patch archive; the media parts keep their names
    # from the accepted v34 APK, so they would collide.  Rename the media parts.
    media_names = list(PARTS)          # part00..part07, exactly like the accepted v34 build
    PATCH_PART = 'part08.bin'          # v34 keeps the patch right after the media parts
    manifest['archives'][0]['parts'] = media_names
    manifest['archives'][1]['parts'] = [PATCH_PART]
    build.update(version=VERSION, version_code=CODE, candidate='R047-full-single-apk',
                 title_gpu_default=False, requires_existing_media=False,
                 media_parts_from='0.3.2-r014-Full.apk',
                 media_source_size=V34.stat().st_size)
    unsigned = OUT/'unsigned.apk'
    with zipfile.ZipFile(SRC) as src, zipfile.ZipFile(V34) as v34, \
         zipfile.ZipFile(unsigned, 'w', allowZip64=True) as out:
        for info in src.infolist():
            if info.filename.upper().startswith('META-INF/'):
                continue
            if info.filename == 'assets/tsuki/part00.bin':
                continue                      # written below as part08.bin
            if info.filename == 'assets/tsuki/manifest.json':
                out.writestr(info, json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf8'))
            elif info.filename == 'assets/build-info.json':
                out.writestr(info, json.dumps(build, ensure_ascii=False, indent=2).encode('utf8'))
            else:
                out.writestr(info, src.read(info))
        patch_data = zipfile.ZipFile(SRC).read('assets/tsuki/part00.bin')
        pinfo = zipfile.ZipInfo('assets/tsuki/' + PATCH_PART, date_time=(2026, 11, 29, 0, 0, 0))
        pinfo.compress_type = zipfile.ZIP_STORED
        pinfo.external_attr = 0o644 << 16
        out.writestr(pinfo, patch_data)
        print('  patch', PATCH_PART, len(patch_data))
        # append the eight media parts, stored (no compression) like the accepted build
        for i, name in enumerate(media_names):
            data = v34.read('assets/tsuki/' + PARTS[i])
            info = zipfile.ZipInfo('assets/tsuki/' + name, date_time=(2026, 11, 29, 0, 0, 0))
            info.compress_type = zipfile.ZIP_STORED
            info.external_attr = 0o644 << 16
            # writestr with known data: no data descriptor, so zipalign can read it
            out.writestr(info, data)
            print(f'  media {name} {len(data)}')
    aligned = OUT/'aligned.apk'
    apk = OUT/f'TsukiOtome-Android-{VERSION}-Full.apk'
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
    run([TOOLS/'zipalign.exe', '-c', '-P', '16', '4', apk], 'alignment-check')
    with zipfile.ZipFile(apk) as z:
        assert all(('assets/tsuki/'+n) in z.namelist() for n in media_names)
        man = json.loads(z.read('assets/tsuki/manifest.json'))
        assert man['archives'][0]['parts'] == media_names
        assert z.read('assets/tsuki/' + PATCH_PART) == zipfile.ZipFile(SRC).read('assets/tsuki/part00.bin')
    result = dict(apk=str(apk), sha256=sha(apk.read_bytes()), bytes=apk.stat().st_size,
                  version_code=CODE, version_name=VERSION, candidate='R047-full-single-apk',
                  base_apk=str(SRC), media_from=str(V34),
                  data_xp3=manifest['archives'][0], patch_xp3=manifest['archives'][1],
                  launcher_entry=True, requires_existing_media=False,
                  signature_verified=True, signing_cert_sha256=CERT,
                  alignment_16kb_verified=True)
    (OUT/'merge-result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', 'utf8')
    (OUT/'SHA256.txt').write_text(result['sha256']+'  '+apk.name+'\n', 'ascii')
    unsigned.unlink()
    aligned.unlink()
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()