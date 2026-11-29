"""R045: cache static ABMP sources by content version instead of the tick count.

Same native library and same overlays as code61; the only behavioural change is
the root strip CPU composite writes are skipped when the ledger already
recorded the exact segment, so a GPU frame no longer draws the same pixels
twice.
"""
from pathlib import Path
import shutil
import subprocess
import build_r042_merged_apk as B

B.CODE = 62
B.VERSION = '0.3.30-r045-gpu-only'
B.CANDIDATE = 'R045-gpu-only-composite-skip'
B.OUT = B.A/'deliver/r045-cpu'
B.SHELL = B.ROOT/'.local/r045-cpu-shell'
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