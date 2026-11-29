"""Build the launcher-entry variant (works on any device without adb / symlink).

The direct-entry build (game activity as front door) needs a device-side resource
root pointer; MIUI blocks `run-as`, so that variant cannot be set up there.  This
variant keeps TsukiLauncherActivity as the front door, which stages the patch and
passes assetRoot itself.
"""
from pathlib import Path
import shutil
import subprocess
import build_r042_merged_apk as B

TPL = B.ROOT / '.local/r022s28c-project/app/src/main/AndroidManifest.xml'
DIRECT = TPL.read_text(encoding='utf-8')
LAUNCHER_BLOCK_OLD = '''    <!-- Direct-entry build: the game activity is the front door so the app goes
         straight into the game with no intermediate screen.  The old launcher is
         kept (not a launcher intent) for adb / the acceptance runner. -->
    <activity
        android:name="jp.wamsoft.krkrz.TsukiLauncherActivity"
        android:exported="true"
        android:theme="@style/Theme.Krkrz" />

    <activity android:name="jp.wamsoft.krkrz.BootstrapActivity" android:exported="false" />
    <activity
        android:name="jp.wamsoft.krkrz.KrkrzActivity"
        android:screenOrientation="sensorLandscape"
        android:exported="true"
        android:launchMode="singleTask"
        android:configChanges="layoutDirection|locale|orientation|uiMode|screenLayout|screenSize|smallestScreenSize|keyboard|keyboardHidden|navigation"
        android:preferMinimalPostProcessing="true">
        <intent-filter>
            <action android:name="android.intent.action.MAIN" />

            <category android:name="android.intent.category.LAUNCHER" />
        </intent-filter>
        <intent-filter>
            <action android:name="android.hardware.usb.action.USB_DEVICE_ATTACHED" />
        </intent-filter>
    </activity>
'''
LAUNCHER_BLOCK_NEW = '''    <activity
        android:name="jp.wamsoft.krkrz.TsukiLauncherActivity"
        android:exported="true"
        android:theme="@style/Theme.Krkrz">
        <intent-filter>
            <action android:name="android.intent.action.MAIN" />

            <category android:name="android.intent.category.LAUNCHER" />
        </intent-filter>
        <intent-filter>
            <action android:name="android.hardware.usb.action.USB_DEVICE_ATTACHED" />
        </intent-filter>
    </activity>

    <activity android:name="jp.wamsoft.krkrz.BootstrapActivity" android:exported="false" />
    <activity
        android:name="jp.wamsoft.krkrz.KrkrzActivity"
        android:screenOrientation="sensorLandscape"
        android:exported="true"
        android:launchMode="singleTask"
        android:configChanges="layoutDirection|locale|orientation|uiMode|screenLayout|screenSize|smallestScreenSize|keyboard|keyboardHidden|navigation"
        android:preferMinimalPostProcessing="true" />
'''

assert LAUNCHER_BLOCK_OLD in DIRECT, 'direct-entry manifest block not found'
TPL.write_text(DIRECT.replace(LAUNCHER_BLOCK_OLD, LAUNCHER_BLOCK_NEW, 1), encoding='utf-8')
print('template switched to launcher-entry')

try:
    B.CODE = 63
    B.VERSION = '0.3.31-r046-launcher'
    B.CANDIDATE = 'R046-launcher-entry'
    B.OUT = B.A/'deliver/r046-launcher'
    B.SHELL = B.ROOT/'.local/r046-launcher-shell'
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