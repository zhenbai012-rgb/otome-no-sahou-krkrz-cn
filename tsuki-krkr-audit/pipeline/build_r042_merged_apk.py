"""Overlay the isolated R042 delivery onto the accepted code38 APK.

Reuse its exact DEX/native/resources; build only a versioned Android manifest.
No main-tree dirty production files or new experimental native library are used.
"""
from pathlib import Path
import hashlib
import json
import os
import re
import shutil
import subprocess
import zipfile

from stage_integrated import write_compact
from xp3_reader import XP3Reader

A = Path(__file__).resolve().parents[1]
ROOT = A.parent
BASE = Path('E:/tsuki-r022-s28d-1/TsukiOtome-Android-0.3.6-r022-s28d-Upgrade.apk')
V34 = Path('E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk')
DELIVERY = A / 'deliver/credit-sysvoice-r042'
OUT = A / 'deliver/merged-r042'
SHELL = ROOT / '.local/r042-merged-shell'
ENV = Path('D:/Dev/TsukiAndroid')
TOOLS = ENV / 'sdk/build-tools/36.0.0'
VERSION = '0.3.27-r042-merged'
CODE = 59
SCRIPT_OVERLAYS = {}
NATIVE_OVERRIDE = None
CANDIDATE = None  # candidate label override for the build-info table
CPU_SKIP_IMPLEMENTED = False
BASE_SHA = '9604e5674cf1d0a99a8fe775ec0d6fd7aca4f5bfb839a4ef046767e9801c2c45'
CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'


def sha(b):
    return hashlib.sha256(b).hexdigest()


def text(b):
    return b.decode('utf-16' if b.startswith((b'\xff\xfe', b'\xfe\xff')) else 'utf-8-sig')


def utf16(s):
    return b'\xff\xfe' + s.encode('utf-16-le')


def run(args, name, cwd=None):
    env = dict(os.environ, JAVA_HOME=str(ENV/'jdk/jdk-21.0.13+9'),
               GRADLE_USER_HOME=str(ENV/'gradle-cache'))
    result = subprocess.run(list(map(str, args)), cwd=cwd, env=env,
                            capture_output=True)
    (OUT / (name+'.log')).write_bytes(result.stdout + result.stderr)
    if result.returncode:
        raise RuntimeError(name + ': ' + (result.stdout+result.stderr).decode('utf8', errors='replace')[-3000:])
    return result.stdout.decode('utf8', errors='replace')


def prepare_shell():
    linked = SHELL/'app/build/intermediates/linked_resources_binary_format/debug/processDebugResources/linked-resources-binary-format-debug.ap_'
    if linked.exists():
        return linked
    template = ROOT/'.local/r022s28c-project'
    SHELL.mkdir(parents=True, exist_ok=True)
    (SHELL/'controlled-marker.json').write_text(json.dumps({'task':'R042-credit-sysvoice-merge', 'purpose':'manifest-version-only'}))
    for name in ['gradlew', 'gradlew.bat', 'settings.gradle', 'gradle.properties', 'local.properties']:
        shutil.copy2(template/name, SHELL/name)
    shutil.copytree(template/'gradle', SHELL/'gradle', dirs_exist_ok=True)
    main = SHELL/'app/src/main'
    main.mkdir(parents=True, exist_ok=True)
    shutil.copytree(template/'app/src/main/res', main/'res', dirs_exist_ok=True)
    shutil.copy2(template/'app/src/main/AndroidManifest.xml', main/'AndroidManifest.xml')
    build = (template/'app/build.gradle').read_text('utf-8-sig')
    build = build.replace('versionCode 38', f'versionCode {CODE}').replace("versionName '0.3.6-r022-s28d'", f"versionName '{VERSION}'")
    (SHELL/'app/build.gradle').write_text(build, 'utf8')
    run([SHELL/'gradlew.bat', ':app:processDebugResources', '--offline', '--no-daemon', '--no-watch-fs'], 'manifest-build', SHELL)
    return linked


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT/'controlled-marker.json').write_text(json.dumps({'task':'R042-credit-sysvoice-merge'}))
    assert sha(BASE.read_bytes()) == BASE_SHA
    # Ensure the selected extracted handoff is the user's ZIP, byte for byte.
    with zipfile.ZipFile(DELIVERY.with_suffix('.zip')) as z:
        for item in z.infolist():
            if not item.is_dir():
                assert (DELIVERY/item.filename).read_bytes() == z.read(item), item.filename
    linked = prepare_shell()
    with zipfile.ZipFile(BASE) as z, zipfile.ZipFile(linked) as resource:
        # New manifest uses exactly the same resource IDs as the accepted DEX.
        assert resource.read('resources.arsc') == z.read('resources.arsc')
        old = XP3Reader(z.read('assets/tsuki/part00.bin'))
        files = {n: old.read(n) for n in old.files}
        cfg = (DELIVERY/'patches/source_config.with_both.ks').read_text('utf-8-sig')
        for n in ['system/config.ks', 'system/source_config.ks']:
            files[n] = utf16(cfg)
        for p in (DELIVERY/'files').rglob('*'):
            if p.is_file():
                n = p.relative_to(DELIVERY/'files').as_posix()
                files[n] = utf16(text(p.read_bytes())) if p.suffix in ('.ks', '.tjs') else p.read_bytes()
        first = text(files['scenario/first.ks'])
        call = '[call storage="system/qlie_sysvoice.ks"]'
        assert first.count(call) == 1
        assert first.index(call) > first.index('[call storage="system/qlie_runtime_config.ks"]')
        # Maintain current application identity in the existing diagnostics table.
        accept = text(files['system/tsuki_accept_config.tjs'])
        accept = re.sub(r'"version_name"\s*=>\s*"[^"]+"', f'"version_name" => "{VERSION}"', accept, count=1)
        accept = re.sub(r'"version_code"\s*=>\s*\d+', f'"version_code" => {CODE}', accept, count=1)
        accept = re.sub(r'"build_id"\s*=>\s*"[^"]+"', f'"build_id" => "R042-merged-{CODE}"', accept, count=1)
        files['system/tsuki_accept_config.tjs'] = utf16(accept)
        files.update(SCRIPT_OVERLAYS)
        patch = OUT/'patch.xp3'
        write_compact(patch, files, compress_scripts=True)
        raw = patch.read_bytes()
        manifest = json.loads(z.read('assets/tsuki/manifest.json'))
        manifest['version'] = VERSION
        manifest['archives'][1].update(bytes=len(raw), sha256=sha(raw))
        build = json.loads(z.read('assets/build-info.json'))
        build.update(version=VERSION, version_code=CODE, candidate='R042-credit-sysvoice-on-S28D',
                     patch=manifest['archives'][1], title_gpu_default=False,
                     merge_source_zip_sha256=sha(DELIVERY.with_suffix('.zip').read_bytes()),
                     base_apk_sha256=BASE_SHA)
        build.pop('r018_patch_receipt', None)
        build.pop('r018_patch_receipt_sha256', None)
        overlays = {'AndroidManifest.xml':resource.read('AndroidManifest.xml'),
                    'assets/tsuki/part00.bin':raw,
                    'assets/tsuki/manifest.json':json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf8'),
                    'assets/build-info.json':json.dumps(build, ensure_ascii=False, indent=2).encode('utf8')}
        if NATIVE_OVERRIDE is not None:
            native = NATIVE_OVERRIDE.read_bytes()
            overlays['lib/arm64-v8a/libkrkrz.so'] = native
            if CANDIDATE:
                build.update(candidate=CANDIDATE)
            build.update(native_libkrkrz_sha256=sha(native))
            overlays['assets/build-info.json'] = json.dumps(build, ensure_ascii=False, indent=2).encode('utf8')
        unsigned = OUT/'unsigned.apk'
        with zipfile.ZipFile(unsigned, 'w', allowZip64=False) as out:
            for info in z.infolist():
                if info.filename.upper().startswith('META-INF/'):
                    continue
                out.writestr(info, overlays.get(info.filename, z.read(info)))
            # The old code38 thin shell omitted required engine bootstrap,
            # message tables and fonts. Restore the exact accepted v34 assets.
            restored = []
            with zipfile.ZipFile(V34) as v34:
                for info in v34.infolist():
                    n = info.filename
                    if n.startswith('assets/') and not n.startswith('assets/tsuki/') and n not in z.namelist() and n != 'assets/build-info.json':
                        out.writestr(info, v34.read(info))
                        restored.append(n)
    aligned = OUT/'aligned.apk'
    apk = OUT/f'TsukiOtome-Android-{VERSION}-Upgrade.apk'
    run([TOOLS/'zipalign.exe', '-P', '16', '-f', '4', unsigned, aligned], 'align')
    run([ENV/'jdk/jdk-21.0.13+9/bin/java.exe', '-jar', TOOLS/'lib/apksigner.jar',
         'sign', '--ks', 'C:/Users/27828/.android/debug.keystore', '--ks-key-alias', 'androiddebugkey',
         '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true',
         '--v4-signing-enabled', 'false', '--out', apk, aligned], 'sign')
    signature = run([TOOLS/'apksigner.bat', 'verify', '--verbose', '--print-certs', apk], 'signature')
    assert CERT in signature
    badging = run([TOOLS/'aapt2.exe', 'dump', 'badging', apk], 'badging')
    assert f"versionCode='{CODE}'" in badging and f"versionName='{VERSION}'" in badging
    run([TOOLS/'zipalign.exe', '-c', '-P', '16', '4', apk], 'alignment-check')
    with zipfile.ZipFile(apk) as z, zipfile.ZipFile(BASE) as base:
        assert len(z.namelist()) == len(set(z.namelist()))
        assert z.read('assets/tsuki/part00.bin') == raw
        readback = XP3Reader(raw)
        assert set(readback.files) == set(files)
        for n, expected in files.items():
            assert readback.read(n) == expected, n
        untouched = [n for n in base.namelist() if n not in overlays and not n.upper().startswith('META-INF/')]
        assert all(z.read(n) == base.read(n) for n in untouched)
        assert all(n in z.namelist() for n in ['assets/SysInitScript.tjs','assets/config.cf','assets/messages.json'])
        changed = sorted(n for n in files if n not in old.files or files[n] != old.read(n))
        allowed = {'system/config.ks','system/source_config.ks','system/qlie_sysvoice.ks',
                   'system/qlie_sysvoice_data.tjs','system/tsuki_accept_config.tjs'}
        allowed.update(SCRIPT_OVERLAYS)
        assert set(changed) <= allowed, changed
        for n in ['system/qlie_abmp.ks','system/qlie_title.ks']:
            if n not in SCRIPT_OVERLAYS:
                assert files[n] == old.read(n)
        assert all(files[n].startswith(b'\xff\xfe') for n in allowed)
        result = dict(apk=str(apk), sha256=sha(apk.read_bytes()), bytes=apk.stat().st_size,
                      version_code=CODE, version_name=VERSION,
                      base_apk=str(BASE), base_sha256=BASE_SHA,
                      source_zip=str(DELIVERY.with_suffix('.zip')), source_zip_sha256=build['merge_source_zip_sha256'],
                      changed_patch_entries=changed, unchanged_patch_entries=len(files)-len(changed),
                      patch_sha256=sha(raw), patch_bytes=len(raw), patch_entries=len(files),
                      voices=24, credit='移植：kdktheworld1',
                      dex_android_resources_identical_to_code38=True,
                      native_identical_to_code38=NATIVE_OVERRIDE is None,
                      native_sha256=sha(z.read('lib/arm64-v8a/libkrkrz.so')),
                      restored_engine_assets_from_v34=restored,
                      first_ks_existing_sysvoice_call_reused=True,
                      all_packaged_entries_readback=True, signature_verified=True,
                      signing_cert_sha256=CERT, alignment_16kb_verified=True,
                      android_verified=False, host_smoke='pending',
                      requires_existing_v34_media=True, standalone_complete_apk=False,
                      gpu_default=False, gpu_cpu_skip_implemented=CPU_SKIP_IMPLEMENTED,
                      encoding_note='Delivery data table is UTF-8 despite README; both scripts normalized to UTF-16LE BOM.')
    (OUT/'merge-result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', 'utf8')
    (OUT/'SHA256.txt').write_text(result['sha256']+'  '+apk.name+'\n', 'ascii')
    unsigned.unlink()
    aligned.unlink()
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()
