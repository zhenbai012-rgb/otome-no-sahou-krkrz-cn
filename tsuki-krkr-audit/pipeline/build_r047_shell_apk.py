"""R047 shell: launcher-entry build at code 64 (the base for the single full APK)."""
from pathlib import Path
import shutil
import subprocess
import build_r042_merged_apk as B
import build_r046_launcher_apk as L

TPL = B.ROOT / '.local/r022s28c-project/app/src/main/AndroidManifest.xml'
DIRECT = TPL.read_text(encoding='utf-8')
TMPL_TEXT = L.LAUNCHER_BLOCK_OLD
NEW_TEXT = L.LAUNCHER_BLOCK_NEW
assert TMPL_TEXT in DIRECT, 'template is not in direct-entry state'
TPL.write_text(DIRECT.replace(TMPL_TEXT, NEW_TEXT, 1), encoding='utf-8')
print('template switched to launcher-entry')
try:
    B.CODE = 64
    B.VERSION = '0.3.32-r047-full'
    B.CANDIDATE = 'R047-full-shell'
    B.OUT = B.A/'deliver/r047-shell'
    B.SHELL = B.ROOT/'.local/r047-full-shell'
    B.CPU_SKIP_IMPLEMENTED = True
    B.OUT.mkdir(parents=True, exist_ok=True)
    native = B.OUT/'libkrkrz.so'
    shutil.copy2(B.ENV/'probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so', native)
    subprocess.run([str(B.ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe'),
                    '--strip-unneeded', str(native)], check=True)
    B.NATIVE_OVERRIDE = native
    for n in ['qlie_abmp.ks', 'qlie_title.ks', 'qlie_runtime_config.ks']:
        B.SCRIPT_OVERLAYS['system/'+n] = B.utf16((B.A/'krkr/system'/n).read_text('utf-8-sig'))
    B.main()
finally:
    TPL.write_text(DIRECT, encoding='utf-8')
    print('template restored to direct-entry')