import hashlib, json, subprocess
from pathlib import Path
PROJ = Path('D:/Projects/tsuki-otome/.local/r022s28c-project')
SRC = Path('D:/Dev/TsukiAndroid/probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so')
DST = PROJ / 'app/src/main/jniLibs/arm64-v8a/libkrkrz.so'
STRIP = Path('D:/Dev/TsukiAndroid/sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe')
subprocess.run([str(STRIP), '--strip-unneeded', str(SRC), '-o', str(DST)], check=True)
lib_sha = hashlib.sha256(DST.read_bytes()).hexdigest()
g = PROJ / 'app/build.gradle'
s = g.read_text(encoding='utf-8')
s = s.replace('versionCode 37', 'versionCode 38')
s = s.replace("versionName '0.3.5-r022-s28c'", "versionName '0.3.6-r022-s28d'")
g.write_text(s, encoding='utf-8')
p = PROJ / 'app/src/main/assets/build-info.json'
d = json.loads(p.read_text(encoding='utf-8'))
d['version'] = '0.3.6-r022-s28d'
d['version_code'] = 38
d['candidate'] = 'R022-S28D-title-gpu-affine-continuous'
d['native_libkrkrz_sha256'] = lib_sha
p.write_text(json.dumps(d, indent=2), encoding='utf-8')
print(json.dumps(dict(lib_bytes=DST.stat().st_size, lib_sha256=lib_sha), indent=1))