"""R044 owned destination and deferred CPU raster candidate; R042 merge included."""
from pathlib import Path
import shutil
import subprocess
import build_r042_merged_apk as B

B.CODE = 61
B.VERSION = '0.3.29-r044-gpu'
B.CANDIDATE = 'R044-deferred-projected-CPU'
B.OUT = B.A/'deliver/r044-gpu'
B.SHELL = B.ROOT/'.local/r044-gpu-shell'
B.CPU_SKIP_IMPLEMENTED = True
B.OUT.mkdir(parents=True, exist_ok=True)
native = B.OUT/'libkrkrz.so'
shutil.copy2(B.ENV/'probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so', native)
subprocess.run([str(B.ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe'),
                '--strip-unneeded', str(native)], check=True)
B.NATIVE_OVERRIDE = native
for n in ['qlie_abmp.ks','qlie_title.ks','qlie_runtime_config.ks']:
    B.SCRIPT_OVERLAYS['system/'+n] = B.utf16((B.A/'krkr/system'/n).read_text('utf-8-sig'))
B.main()
