"""Independent static verification of the direct single APK."""
import hashlib, json, struct, subprocess, sys, zipfile
from pathlib import Path

APK = Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct\TsukiOtome-Android-0.3.38-r057-Direct-v2.apk')
PATCH = Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct\_work\patch-r057.xp3')
TOOLS = Path(r'D:\Dev\TsukiAndroid\sdk\build-tools\36.0.0')
JAVA = Path(r'D:\Dev\TsukiAndroid\jdk\jdk-21.0.13+9\bin\java.exe')
EXPECT_DATA_SHA = 'b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56'
LIMIT = 1 << 32

out = {}
size = APK.stat().st_size
out['bytes'] = size
out['gib'] = round(size / LIMIT, 4)
out['under_4gib'] = size < LIMIT
out['headroom_bytes'] = LIMIT - size

# ---- zip64 check: classic EOCD, no 0xFFFFFFFF sentinels, no zip64 EOCD record
raw = APK.open('rb')
raw.seek(max(0, size - (1 << 20)))
tail = raw.read()
eocd = tail.rfind(b'PK\x05\x06')
assert eocd >= 0
cd_size, cd_off = struct.unpack('<II', tail[eocd + 12:eocd + 20])
count = struct.unpack('<H', tail[eocd + 10:eocd + 12])[0]
out['eocd'] = {'central_dir_size': cd_size, 'central_dir_offset': cd_off,
               'entry_count': count, 'zip64_sentinels': cd_size == 0xFFFFFFFF or cd_off == 0xFFFFFFFF}
out['zip64'] = out['eocd']['zip64_sentinels'] or (b'PK\x06\x06' in tail[-4096:])
raw.close()

# ---- contents
with zipfile.ZipFile(APK) as z:
    names = z.namelist()
    out['entries'] = len(names)
    parts = [f'part0{i}.bin' for i in range(8)]
    assert all('assets/tsuki/' + p in names for p in parts)
    manifest = json.loads(z.read('assets/tsuki/manifest.json'))
    build = json.loads(z.read('assets/build-info.json'))
    out['manifest'] = manifest
    out['build_info_version'] = build['version']
    out['build_info_version_code'] = build['version_code']
    out['part_sizes'] = {n: z.getinfo('assets/tsuki/' + n).file_size for n in parts + ['part08.bin']}
    out['patch_entry_matches_source'] = z.read('assets/tsuki/part08.bin') == PATCH.read_bytes()
    out['lib_stored'] = {n: z.getinfo(n).compress_type for n in names if n.startswith('lib/')}
    out['stored_parts'] = all(z.getinfo('assets/tsuki/' + n).compress_type == 0
                              for n in parts + ['part08.bin'])
    out['manifest_version'] = manifest['version']

    # ---- recompute data.xp3 sha256 by concatenating the eight parts
    h = hashlib.sha256()
    total = 0
    for n in parts:
        with z.open('assets/tsuki/' + n) as f:
            for block in iter(lambda: f.read(16 << 20), b''):
                h.update(block)
                total += len(block)
    out['data_concat_bytes'] = total
    out['data_concat_sha256'] = h.hexdigest()
    out['data_sha_matches_known_v34'] = h.hexdigest() == EXPECT_DATA_SHA
    h2 = hashlib.sha256()
    with z.open('assets/tsuki/part08.bin') as f:
        for block in iter(lambda: f.read(16 << 20), b''):
            h2.update(block)
    out['patch_concat_sha256'] = h2.hexdigest()

def run_bytes(args):
    r = subprocess.run([str(a) for a in args], capture_output=True)
    return r.returncode, (r.stdout + r.stderr).decode('utf8', 'replace')


# ---- signature
sig_rc, sig_txt = run_bytes([JAVA, '-jar', TOOLS / 'lib/apksigner.jar', 'verify', '--print-certs', APK])
out['apksigner_verify_rc'] = sig_rc
out['apksigner_out'] = sig_txt.strip()
out['cert_ok'] = '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686' in out['apksigner_out']

# ---- alignment
al_rc, al_txt = run_bytes([TOOLS / 'zipalign.exe', '-c', '-P', '16', '4', APK])
out['zipalign_check_rc'] = al_rc
out['zipalign_out'] = al_txt.strip()

# ---- badging
bd_rc, bd_txt = run_bytes([TOOLS / 'aapt2.exe', 'dump', 'badging', APK])
lines = [l for l in bd_txt.splitlines() if l.startswith(('package:', 'launchable-activity', 'application-label:'))]
out['badging'] = lines
out['badging_rc'] = bd_rc

# ---- r057 additions: engine, dex and script payload
ENGINE_SHA = '5b730da0c5ee4cf64853b6abd8cf0607c129712c71395172976cfbc5f411a2e0'
with zipfile.ZipFile(APK) as z:
    eng = z.read('lib/arm64-v8a/libkrkrz.so')
    out['engine_size'] = len(eng)
    out['engine_sha256'] = hashlib.sha256(eng).hexdigest()
    out['engine_matches_r057_build'] = out['engine_sha256'] == ENGINE_SHA
    dex = z.read('classes3.dex')
    out['dex_toast_new'] = '正在从安装包加载资源'.encode('utf-8') in dex
    out['dex_toast_old'] = '未找到可用的游戏数据'.encode('utf-8') in dex
    part08 = z.read('assets/tsuki/part08.bin')
    out['patch_has_hard_fail'] = 'TSR_VIDEO_HARD_FAIL'.encode('utf-16-le') in part08
    out['patch_has_abmp_fallback_elseif'] = 'else if(q.noVideo){'.encode('utf-16-le') in part08

print(json.dumps(out, ensure_ascii=False, indent=2))
Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct\_work\verify-result-v2.json').write_text(
    json.dumps(out, ensure_ascii=False, indent=2) + '\n', 'utf8')
