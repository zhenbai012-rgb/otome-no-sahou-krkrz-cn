"""R056 direct single-APK build.

Base  = RELEASE-r056/TsukiOtome-Android-0.3.38-r056.apk (r056 engine + launcher,
        APK versionName 0.3.38-r052 / versionCode 70 as built; kept untouched)
media = RELEASE-r056/TsukiOtome-游戏包-r056.zip -> TsukiOtome/data.xp3 (4,206,065,114 B)
        split into part00..part07 (512 MiB chunks; last chunk is the remainder)
patch = RELEASE-r056/patch.xp3 -> part08.bin
Result: assets/tsuki/{part00..08.bin, manifest.json} + assets/build-info.json,
aligned and signed with the debug cert 15cd30a7...b5686.

Python zipfile must NOT emit zip64 (Android zipalign cannot read it), so the
module-level ZIP64_LIMIT is lifted to 2^32-1 and the final size is asserted
< 4 GiB before zipalign runs.
"""
from __future__ import annotations

import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys
import time
import zipfile
from pathlib import Path

SRC = Path(r'C:\Users\27828\base_final.apk')
GAMEZIP = Path(r'D:\Projects\tsuki-otome\RELEASE-r056\TsukiOtome-游戏包-r056.zip')
PATCH = Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct\_work\patch-r057.xp3')
OUT = Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct')
SCRATCH = Path(r'E:\dsh-scratch\r056-direct-v2')
TOOLS = Path(r'D:\Dev\TsukiAndroid\sdk\build-tools\36.0.0')
JAVA = Path(r'D:\Dev\TsukiAndroid\jdk\jdk-21.0.13+9\bin\java.exe')
KEYSTORE = r'C:/Users/27828/.android/debug.keystore'

CERT = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686'
VERSION = '0.3.38-r057'
CHUNK = 512 * 1024 * 1024
DATA_BYTES = 4206065114
PART_NAMES = [f'part0{i}.bin' for i in range(8)]
PATCH_PART = 'part08.bin'
LIMIT_4G = 1 << 32          # 4 GiB
SAFE_LIMIT = LIMIT_4G - (1 << 20)   # keep >=1 MiB headroom for padding/signature

T0 = time.time()


def log(msg: str) -> None:
    print(f'[{time.time() - T0:7.1f}s] {msg}', flush=True)


def sha_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open('rb') as f:
        for block in iter(lambda: f.read(8 << 20), b''):
            h.update(block)
    return h.hexdigest()


def run(args, name: str, cwd: Path | None = None) -> str:
    log('run ' + name)
    res = subprocess.run([str(a) for a in args], capture_output=True, cwd=str(cwd) if cwd else None)
    (SCRATCH / f'{name}.log').write_bytes(res.stdout + res.stderr)
    if res.returncode:
        raise RuntimeError(f'{name}: ' + (res.stdout + res.stderr).decode('utf8', 'replace')[-4000:])
    return res.stdout.decode('utf8', 'replace')


def estimate_base_bytes(src: zipfile.ZipFile) -> int:
    """Exact-enough size of the rebuilt archive without the 9 big parts."""
    local = central = 0
    for info in src.infolist():
        if info.filename.upper().startswith('META-INF/'):
            continue
        name = info.filename.encode('utf8')
        local += 30 + len(name) + len(info.extra) + info.compress_size
        central += 46 + len(name) + len(info.extra)
    return local + central + 22 + 4 * 1024 * 1024   # EOCD + signature slack


def main() -> None:
    zipfile.ZIP64_LIMIT = (1 << 32) - 1          # global, honoured by _open_to_write
    SCRATCH.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)

    build_apk = OUT / 'TsukiOtome-Android-0.3.38-r057-Direct-v2.apk'
    unsigned = SCRATCH / 'unsigned.apk'
    aligned = SCRATCH / 'aligned.apk'
    for p in (unsigned, aligned):
        if p.exists():
            p.unlink()

    log('hashing patch.xp3')
    patch_sha = sha_file(PATCH)
    patch_bytes = PATCH.stat().st_size
    assert patch_bytes > 30_000_000, patch_bytes
    log(f'patch {patch_bytes} {patch_sha}')

    src = zipfile.ZipFile(SRC)          # kept open: base entries are copied below
    base_names = [i.filename for i in src.infolist()]
    assert 'assets/tsuki/manifest.json' not in base_names
    for i in src.infolist():
        if i.filename.startswith('lib/'):
            assert i.compress_type == zipfile.ZIP_STORED, i.filename
    base_estimate = estimate_base_bytes(src)
    log(f'base rebuilt bytes ~{base_estimate}')

    parts_total = DATA_BYTES + patch_bytes
    projected = base_estimate + parts_total + 64 * 1024
    log(f'projected apk {projected} bytes ({projected / LIMIT_4G:.4f} GiB)')
    if projected >= SAFE_LIMIT:
        raise SystemExit(f'ABORT: projected {projected} would exceed 4 GiB budget')

    # --- locate data.xp3 inside the delivered game zip (entry uses backslashes)
    with zipfile.ZipFile(GAMEZIP) as gz:
        cands = [i for i in gz.infolist() if i.filename.replace('\\', '/').endswith('TsukiOtome/data.xp3')]
        assert len(cands) == 1, [i.filename for i in cands]
        data_info = cands[0]
        assert data_info.file_size == DATA_BYTES, data_info.file_size
        log(f'data.xp3 source: {data_info.filename} ({data_info.file_size} B)')

        manifest = {
            'schema': 1,
            'game_id': 'tsukiotome-cn',
            'version': VERSION,
            'scenarios': 280,
            'reading_units': 41882,
            'requires_existing_media': False,
            'archives': [
                {'name': 'data.xp3', 'bytes': DATA_BYTES, 'sha256': 'PENDING',
                 'parts': PART_NAMES, 'requires_existing': False},
                {'name': 'patch.xp3', 'bytes': patch_bytes, 'sha256': patch_sha,
                 'parts': [PATCH_PART], 'requires_existing': False},
            ],
        }

        with zipfile.ZipFile(unsigned, 'w', allowZip64=True) as out:
            # 1) every base entry except the old signature block
            for info in src.infolist():
                if info.filename.upper().startswith('META-INF/'):
                    continue
                out.writestr(info, src.read(info))
            log(f'base entries written ({len(out.infolist())})')

            # 2) small metadata next, so no structural entry ever needs a >4 GiB offset
            def add_json(name: str, obj: dict) -> None:
                zi = zipfile.ZipInfo(name, date_time=(2026, 11, 30, 1, 0, 0))
                zi.compress_type = zipfile.ZIP_DEFLATED
                zi.external_attr = 0o644 << 16
                out.writestr(zi, json.dumps(obj, ensure_ascii=False, indent=2).encode('utf8'))

            # 3) patch part
            zi = zipfile.ZipInfo('assets/tsuki/' + PATCH_PART, date_time=(2026, 11, 30, 1, 0, 0))
            zi.compress_type = zipfile.ZIP_STORED
            zi.external_attr = 0o644 << 16
            out.writestr(zi, PATCH.read_bytes())
            log('part08.bin (patch) written')

            # 4) media parts, streamed from the game zip in 512 MiB chunks
            h = hashlib.sha256()
            written = 0
            remaining = DATA_BYTES
            with gz.open(data_info) as fh:
                for idx, name in enumerate(PART_NAMES):
                    want = min(CHUNK, remaining)
                    buf = bytearray()
                    while len(buf) < want:
                        block = fh.read(min(8 << 20, want - len(buf)))
                        if not block:
                            raise RuntimeError('short read from data.xp3')
                        buf += block
                    chunk = bytes(buf)
                    h.update(chunk)
                    written += len(chunk)
                    remaining -= len(chunk)
                    zi = zipfile.ZipInfo('assets/tsuki/' + name, date_time=(2026, 11, 30, 1, 0, 0))
                    zi.compress_type = zipfile.ZIP_STORED
                    zi.external_attr = 0o644 << 16
                    out.writestr(zi, chunk)
                    log(f'{name} {len(chunk)} (total {written})')
                    del buf, chunk
            assert written == DATA_BYTES, written
            assert remaining == 0
            data_sha = h.hexdigest()
            log(f'data.xp3 sha256 {data_sha}')

            manifest['archives'][0]['sha256'] = data_sha

            build = {
                'schema': 3,
                'version': VERSION,
                'version_code': 70,
                'version_name': '0.3.38-r052',
                'candidate': 'R057-direct-v2-single-apk',
                'single_apk': True,
                'requires_existing_media': False,
                'data_xp3': manifest['archives'][0],
                'patch': manifest['archives'][1],
                'media_source': GAMEZIP.name + '!TsukiOtome/data.xp3',
                'media_part_count': len(PART_NAMES),
                'media_chunk_bytes': CHUNK,
                'base_apk': SRC.name,
                'signing_cert_sha256': CERT,
                'title_gpu_default': False,
                'built_at': time.strftime('%Y-%m-%dT%H:%M:%S%z'),
                'base_kind': 'r056 base APK + r057 engine (movie color-space fix) + dex toast text',
                'changes': ['VideoTrackPlayer: map MediaCodec color-standard via conv_color_space (SIGABRT fix)',
                            'qlie_title.ks: title movie is mandatory, ABMP fallback removed',
                            'classes3.dex: clean-env toast text no longer says "no game data"'],
            }
            add_json('assets/build-info.json', build)
            add_json('assets/tsuki/manifest.json', manifest)
    src.close()

    size = unsigned.stat().st_size
    log(f'unsigned {size} bytes ({size / LIMIT_4G:.4f} GiB)')
    if size >= SAFE_LIMIT:
        raise SystemExit(f'ABORT: unsigned apk {size} too close to 4 GiB')

    # quick zip64 sanity: classic EOCD must be present and no zip64 EOCD record
    with unsigned.open('rb') as f:
        f.seek(-min(size, 1 << 20), os.SEEK_END)
        tail = f.read()
    eocd = tail.rfind(b'PK\x05\x06')
    assert eocd >= 0, 'no EOCD'
    cb, cdo = struct.unpack('<II', tail[eocd + 12:eocd + 20])
    assert cb != 0xFFFFFFFF and cdo != 0xFFFFFFFF, 'zip64 in EOCD'
    log(f'EOCD ok: central dir {cb} B at {cdo}')

    run([TOOLS / 'zipalign.exe', '-P', '16', '-f', '4', unsigned, aligned], 'zipalign')
    unsigned.unlink()
    log(f'aligned {aligned.stat().st_size}')

    run([JAVA, '-jar', TOOLS / 'lib/apksigner.jar', 'sign',
         '--ks', KEYSTORE, '--ks-key-alias', 'androiddebugkey',
         '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
         '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true',
         '--v3-signing-enabled', 'true', '--v4-signing-enabled', 'false',
         '--out', build_apk, aligned], 'apksigner')
    aligned.unlink()

    final_size = build_apk.stat().st_size
    log(f'final {final_size} bytes ({final_size / LIMIT_4G:.4f} GiB)')
    assert final_size < LIMIT_4G, final_size

    sig = run([JAVA, '-jar', TOOLS / 'lib/apksigner.jar', 'verify', '--print-certs', build_apk], 'verify-certs')
    assert CERT in sig, sig
    badging = run([TOOLS / 'aapt2.exe', 'dump', 'badging', build_apk], 'badging')
    assert "versionCode='70'" in badging and "versionName='0.3.38-r052'" in badging, badging[:600]
    assert "launchable-activity: name='jp.wamsoft.krkrz.TsukiLauncherActivity'" in badging, badging[:2000]
    run([TOOLS / 'zipalign.exe', '-c', '-P', '16', '4', build_apk], 'zipalign-check')

    with zipfile.ZipFile(build_apk) as z:
        names = z.namelist()
        for n in PART_NAMES + [PATCH_PART]:
            assert 'assets/tsuki/' + n in names, n
        assert 'assets/tsuki/manifest.json' in names
        assert 'assets/build-info.json' in names
        mz = json.loads(z.read('assets/tsuki/manifest.json'))
        bz = json.loads(z.read('assets/build-info.json'))
        assert mz['archives'][0]['parts'] == PART_NAMES
        assert mz['archives'][1]['parts'] == [PATCH_PART]
        assert mz['version'] == bz['version'] == VERSION
        assert z.read('assets/tsuki/' + PATCH_PART) == PATCH.read_bytes()
        assert z.getinfo('lib/arm64-v8a/libkrkrz.so').compress_type == zipfile.ZIP_STORED
        total_parts = sum(z.getinfo('assets/tsuki/' + n).file_size for n in PART_NAMES)
        assert total_parts == DATA_BYTES, total_parts
        log(f'zip contents ok, {len(names)} entries, parts sum {total_parts}')

    apk_sha = sha_file(build_apk)
    result = {
        'apk': str(build_apk),
        'name': build_apk.name,
        'bytes': final_size,
        'gib': round(final_size / LIMIT_4G, 4),
        'sha256': apk_sha,
        'version_code': 70,
        'version_name': '0.3.38-r052',
        'asset_manifest_version': VERSION,
        'base_apk': str(SRC),
        'base_apk_sha256': sha_file(SRC),
        'data_xp3': manifest['archives'][0],
        'patch_xp3': manifest['archives'][1],
        'parts': {n: DATA_BYTES if n == 'part07.bin' else CHUNK for n in PART_NAMES} | {PATCH_PART: patch_bytes},
        'signature_verified': True,
        'signing_cert_sha256': CERT,
        'alignment_16kb_verified': True,
        'zip64': False,
        'launchable_activity': 'jp.wamsoft.krkrz.TsukiLauncherActivity',
    }
    (OUT / '_work').mkdir(exist_ok=True)
    (OUT / '_work' / 'build-result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', 'utf8')
    log('DONE ' + apk_sha)
    print(json.dumps({k: result[k] for k in ('name', 'bytes', 'gib', 'sha256', 'version_code', 'version_name')},
                     ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()