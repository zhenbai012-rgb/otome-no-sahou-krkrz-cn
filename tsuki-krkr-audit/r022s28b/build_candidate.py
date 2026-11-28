import hashlib, json, os, shutil, subprocess, zipfile
from pathlib import Path

BASE = Path(r'E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk')
LIB = Path(r'D:/Dev/TsukiAndroid/probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so')
STRIP = Path(r'D:/Dev/TsukiAndroid/sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe')
ALIGN = Path(r'D:/Dev/TsukiAndroid/sdk/build-tools/36.0.0/zipalign.exe')
SIGNER = Path(r'D:/Dev/TsukiAndroid/sdk/build-tools/36.0.0/lib/apksigner.jar')
JAVA = Path(r'D:/Dev/TsukiAndroid/jdk/jdk-21.0.13+9/bin/java.exe')
KS = Path(r'C:/Users/27828/.android/debug.keystore')
OUT = Path(r'E:/tsuki-r022-s28b-1')
WORK = Path(r'D:/Projects/tsuki-otome/.local/r022s28b')

def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()

OUT.mkdir(parents=True, exist_ok=True)
WORK.mkdir(parents=True, exist_ok=True)
stripped = WORK / 'libkrkrz.so'
shutil.copy2(LIB, stripped)
subprocess.run([str(STRIP), '--strip-unneeded', str(stripped)], check=True)
unsigned = WORK / 'candidate-unsigned.apk'
with zipfile.ZipFile(BASE) as src, zipfile.ZipFile(unsigned, 'w', allowZip64=False) as out:
    for info in src.infolist():
        if info.filename.upper().startswith('META-INF/'):
            continue
        data = src.read(info)
        if info.filename == 'lib/arm64-v8a/libkrkrz.so':
            data = stripped.read_bytes()
        elif info.filename == 'assets/build-info.json':
            bi = json.loads(data)
            bi['version'] = '0.3.5-r022-s28b'
            bi['version_code'] = 37
            bi['candidate'] = 'R022-S28B-title-gpu-upgrade'
            bi['title_gpu_default'] = False
            bi['native_libkrkrz_sha256'] = sha(stripped)
            data = json.dumps(bi, ensure_ascii=False).encode()
        out.writestr(info, data)
    

aligned = WORK / 'candidate-aligned.apk'
subprocess.run([str(ALIGN), '-P', '16', '-f', '4', str(unsigned), str(aligned)], check=True)
signed = OUT / 'TsukiOtome-Android-0.3.5-r022-s28b-Upgrade.apk'
subprocess.run([str(JAVA), '-Xmx1024m', '-jar', str(SIGNER), 'sign',
    '--ks', str(KS), '--ks-key-alias', 'androiddebugkey',
    '--ks-pass', 'pass:android', '--key-pass', 'pass:android',
    '--v1-signing-enabled', 'true', '--v2-signing-enabled', 'true',
    '--v3-signing-enabled', 'true', '--v4-signing-enabled', 'false',
    '--out', str(signed), str(aligned)], check=True)
aligned.unlink(missing_ok=True)
unsigned.unlink(missing_ok=True)
print(json.dumps(dict(apk=str(signed), bytes=signed.stat().st_size, sha256=sha(signed),
                      lib_bytes=stripped.stat().st_size, lib_sha256=sha(stripped),
                      base=str(BASE), base_sha256=sha(BASE)), indent=1))