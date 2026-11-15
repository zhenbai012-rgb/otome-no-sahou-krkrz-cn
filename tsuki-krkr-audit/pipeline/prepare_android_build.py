"""Prepare the isolated, pinned Android build without changing the PC runtime."""
import json
import hashlib
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
ENV = Path(r"D:\Dev\TsukiAndroid")
UPSTREAM = ENV / "krkrz_android"
PROJECT = ENV / "probe"


def replace_once(path, old, new):
    text = path.read_text(encoding="utf-8")
    if new in text:
        return
    if text.count(old) != 1:
        raise RuntimeError(f"Upstream changed: expected exactly one match in {path}")
    path.write_text(text.replace(old, new), encoding="utf-8")


def main():
    from patch_qlie_transition import patch
    patch()
    from patch_bmp_storage import patch as patch_bmp
    patch_bmp()
    PROJECT.mkdir(exist_ok=True)
    shutil.copy2(ROOT / "android/probe/app-config.json", PROJECT / "app-config.json")
    shutil.copytree(ROOT / "android/probe/android-res", PROJECT / "android-res", dirs_exist_ok=True)
    for folder in ("resource", "archive"):
        (PROJECT / folder).mkdir(exist_ok=True)
    (UPSTREAM / "local.properties").write_text("sdk.dir=D:/Dev/TsukiAndroid/sdk\n", encoding="ascii")
    # The template's IDE-generated criteria fetch a separate JetBrains JDK.
    # Use the already verified Java 21 installation for the Gradle daemon.
    (UPSTREAM / "gradle/gradle-daemon-jvm.properties").write_text("toolchainVersion=21\n", encoding="ascii")
    replace_once(UPSTREAM / "gradle/wrapper/gradle-wrapper.properties",
                 'distributionUrl=https\\://services.gradle.org/distributions/gradle-9.3.1-bin.zip',
                 'distributionUrl=file\\:///D:/Dev/TsukiAndroid/downloads/gradle-9.3.1-bin.zip')
    wrapper = UPSTREAM / "gradle/wrapper/gradle-wrapper.properties"
    if "distributionSha256Sum=" not in wrapper.read_text(encoding="utf-8"):
        with wrapper.open("a", encoding="utf-8") as f:
            f.write('\ndistributionSha256Sum=b266d5ff6b90eada6dc3b20cb090e3731302e553a27c5d3e4df1f0d76beaff06\n')
    # One ABI for the first two ARM64 devices. Keep the upstream emulator ABI out
    # of this initial build; it can be enabled separately for emulator testing.
    replace_once(UPSTREAM / "app/build.gradle", "abiFilters 'arm64-v8a', 'x86_64'",
                 "abiFilters 'arm64-v8a' // Tsuki ARM64 probe")
    replace_once(UPSTREAM / "app/build.gradle", '    defaultConfig {',
                 '    defaultConfig {\n        ndk { abiFilters "arm64-v8a" }')
    replace_once(UPSTREAM / "app/build.gradle",
                 "'-DANDROID_STL=c++_shared',",
                 "'-DANDROID_STL=c++_shared',\n                          '-DVCPKG_HOST_TRIPLET=x86-mingw-static',")
    # Native engine settings dialogs are not used by this game's custom KAG UI.
    # This removes only the engine's optional desktop-style dialog toolkit.
    replace_once(UPSTREAM / "app/src/main/cpp/CMakeLists.txt",
                 'option(KRKRZ_USE_ELEMENTS "embed Elements dialog UI" ON)',
                 'option(KRKRZ_USE_ELEMENTS "embed Elements dialog UI" OFF)')
    replace_once(UPSTREAM / "app/src/main/cpp/CMakeLists.txt",
                 'project(krkrz_android)',
                 'project(krkrz_android)\nadd_compile_options(-Wno-compound-token-split-by-macro)')
    cmake=UPSTREAM/'app/src/main/cpp/CMakeLists.txt'
    if '# Tsuki optimized native runtime' not in cmake.read_text(encoding='utf-8'):
        with cmake.open('a',encoding='utf-8') as f:
            f.write('\n# Tsuki optimized native runtime; retain debug APK signing and logs.\n'
                    'target_compile_options(krkrz PRIVATE $<$<CONFIG:Debug>:-O2>)\n')
    # The template manifest also lists desktop video dependencies. The pinned
    # core's Android movie backend uses MediaCodec and vendored libyuv instead;
    # use the core manifest so we build its real dependencies, not unused codecs.
    shutil.copy2(ENV / "krkrz_dev/src/core/vcpkg.json", UPSTREAM / "app/src/main/cpp/vcpkg.json")
    # CMake 3.22 shallow-clones every HarfBuzz branch. Its official release
    # archive is the same pinned version and avoids that large, slow clone.
    common = ENV / "krkrz_dev/cmake/CommonExternals.cmake"
    if 'URL "file:///D:/Dev/TsukiAndroid/downloads/harfbuzz-13.1.1.tar.xz"' in common.read_text(encoding="utf-8"):
        replace_once(common, 'URL "file:///D:/Dev/TsukiAndroid/downloads/harfbuzz-13.1.1.tar.xz"',
                     'URL "D:/Dev/TsukiAndroid/downloads/harfbuzz-13.1.1.tar.xz"')
    replace_once(common,
                 'GIT_REPOSITORY https://github.com/harfbuzz/harfbuzz.git\n'
                 '        GIT_TAG ${HB_VERSION}\n        GIT_SHALLOW TRUE',
                 'URL "D:/Dev/TsukiAndroid/downloads/harfbuzz-13.1.1.tar.xz"\n'
                 '        URL_HASH SHA256=e7f3b8bac3fdcc529985be8e84fbd65c675ac47ee58512b15a5dd620c79ffe2a')
    shutil.copytree(ROOT / "android/java", UPSTREAM / "app/src/main/java", dirs_exist_ok=True)
    notices=PROJECT/'resource/licenses'
    notices.mkdir(parents=True,exist_ok=True)
    shutil.copy2(ROOT/'licenses/CrySirror-MPL-2.0.txt',notices/'CrySirror-MPL-2.0.txt')
    (notices/'Tsuki-Source-Formats.txt').write_text(
        'ABLayer18 compact-field parser adapted from xmoezzz/CrySirror, MPL-2.0.\n'
        'Pinned commit: 8ad2b021eb781beeae0721e7b6af035a3ae9d7f7\n'
        'Source: https://github.com/xmoezzz/CrySirror/tree/8ad2b021eb781beeae0721e7b6af035a3ae9d7f7/crates/crysirror-qlie/src/adapter/animation\n'
        'Covered build-time source is supplied in the accompanying Migration-Source ZIP (pipeline/qlie_animation.py).\n'
        'The game runtime uses numeric keyframes generated from the original local game files.\n',encoding='utf-8')
    replace_once(UPSTREAM / "app/src/main/java/jp/wamsoft/krkrz/BootstrapActivity.java",
                 'Intent intent = new Intent(this, KrkrzActivity.class);',
                 'Intent intent = new Intent(this, KrkrzActivity.class);\n'
                 '        intent.putExtra("tsukiChecks", getIntent().getBooleanExtra("tsukiChecks", false));')
    replace_once(UPSTREAM / "app/src/main/java/jp/wamsoft/krkrz/KrkrzActivity.java",
                 'public class KrkrzActivity extends SDLActivity {',
                 'public class KrkrzActivity extends SDLActivity {\n'
                 '    @Override protected String[] getArguments() {\n'
                 '        return getIntent().getBooleanExtra("tsukiChecks", false)\n'
                 '            ? new String[] {"-tsuki-checks=1"} : new String[0];\n    }')
    replace_once(UPSTREAM / "app/src/main/AndroidManifest.xml",
                 'android:name="jp.wamsoft.krkrz.BootstrapActivity"',
                 'android:name="jp.wamsoft.krkrz.TsukiLauncherActivity"')
    replace_once(UPSTREAM / "app/src/main/AndroidManifest.xml",
                 'android:allowBackup="true"',
                 'android:appCategory="game"\n    android:allowBackup="true"')
    replace_once(UPSTREAM / "app/src/main/AndroidManifest.xml",
                 'android:name="jp.wamsoft.krkrz.KrkrzActivity"\n        android:exported="false"',
                 'android:name="jp.wamsoft.krkrz.KrkrzActivity"\n'
                 '        android:screenOrientation="sensorLandscape"\n        android:exported="false"')
    replace_once(UPSTREAM / "app/src/main/AndroidManifest.xml",
                 '    <activity\n        android:name="jp.wamsoft.krkrz.KrkrzActivity"',
                 '    <activity android:name="jp.wamsoft.krkrz.BootstrapActivity" android:exported="false" />\n'
                 '    <activity\n        android:name="jp.wamsoft.krkrz.KrkrzActivity"')
    repos = {}
    for name, folder in (("android", UPSTREAM), ("umbrella", ENV / "krkrz_dev"),
                         ("core", ENV / "krkrz_dev/src/core"), ("vcpkg", ENV / "vcpkg")):
        repos[name] = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=folder,
                                             text=True).strip()
    manifest = {"repositories": repos, "abi": "arm64-v8a", "target_sdk": 36,
                "minimum_sdk": 29, "ndk": "28.2.13676358", "sdl": "3.4.4",
                "upstream_changes": ["ARM64-only initial build", "optional engine Elements dialogs disabled",
                                     "test launcher with resource import and diagnostic export",
                                     "Java 21 daemon; verified local Gradle distribution",
                                     "Android wrapper uses the pinned core dependency manifest"],
                "optional_a11y_plugin": "disabled: its Android bridge requires APIs absent from the public 2.6.5 core",
                "standard": "PC Chinese version, 1:1; this is only a compatibility probe"}
    source_inputs=[ROOT/'android/native/qlie_rule_blend.h',ROOT/'pipeline/patch_qlie_transition.py',
                   ROOT/'pipeline/patch_bmp_storage.py',ROOT/'pipeline/verify_bmp_storage.py',
                   ROOT/'pipeline/save_contract.py',ROOT/'pipeline/verify_save_operations.py',
                   ROOT/'pipeline/verify_read_resume.py',ROOT/'android/probe/read_resume_fixture.tjs',
                   ROOT/'krkr/system/qlie_save_state.ks',
                   ENV/'krkrz_dev/src/plugins/KAGParserEx/KAGParser.cpp',
                   ROOT/'pipeline/audit_include_aliases.py',ROOT/'build/fidelity/include-alias-audit.json',
                   ROOT/'build/fidelity/save-operation-source.json',
                   ENV/'krkrz_dev/src/core/common/base/StorageIntf.cpp',
                   ENV/'krkrz_dev/src/core/common/visual/GraphicsLoaderIntf.cpp',
                   ENV/'krkrz_dev/src/core/common/visual/GraphicsLoaderIntf.h',
                   ENV/'probe/bmp-storage-validation.json',
                   ROOT/'pipeline/qlie_animation.py',ROOT/'krkr/system/qlie_effects.ks',
                   ROOT/'krkr/system/source_config.ks',
                   ROOT/'krkr/system/qlie_images.ks',ROOT/'pipeline/qlie_templates.py',
                   ROOT/'krkr/system/qlie_actors.ks',ROOT/'pipeline/actor_contract.py',ROOT/'build/actor-contract.json',
                   ROOT/'pipeline/scene_contract.py',ROOT/'pipeline/qlie_abdata.py',ROOT/'build/scene-contract.json',ROOT/'pipeline/build_ui_assets.py',
                   ROOT/'krkr/system/qlie_reader.ks',ROOT/'pipeline/build_reader_runtime.py',ROOT/'pipeline/source_ui_assets.py',ROOT/'build/reader-contract.json',
                   ROOT/'krkr/system/qlie_choice.ks',ROOT/'krkr/system/qlie_scene_menu.ks',
                   ROOT/'pipeline/portable_scripts.py',ROOT/'android/probe/reader_diagnostics.ks',
                   ROOT/'pipeline/build_android_probe.ps1',ROOT/'pipeline/verify_packaged_runtime.py',ROOT/'pipeline/xp3_reader.py',
                   PROJECT/'host-verified-inputs.json',PROJECT/'probe-content-manifest.json',
                   ROOT/'pipeline/build_source_config_runtime.py',ROOT/'build/source-config/runtime-report.json',
                   ROOT/'pipeline/stage_android_probe.py',ROOT/'android/probe/app-config.json',ROOT/'android/probe/content-scope.json',
                   ROOT/'pipeline/prepare_android_build.py',ROOT/'android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java',
                   ROOT/'runtime/run/data/system/source_config_data.tjs',ROOT/'runtime/run/data/system/qlie_reader_data.tjs',
                   ENV/'probe/native-optimization-validation.json',
                   ROOT/'pipeline/convert_s3.py',
                   ROOT/'build/prologue-events/events.json',
                   ENV/'krkrz_dev/src/core/common/visual/TransIntf.cpp',
                   PROJECT/'archive/data.xp3']
    original_save=json.loads((ROOT/'build/fidelity/save-operation-source.json').read_text(encoding='utf-8'))
    source_inputs.extend([ROOT/'pipeline/transition_contract.py',ROOT/'pipeline/staged_payload.py',ROOT/'pipeline/host_process.py',
        ROOT/'pipeline/verify_ui_transitions.py',ROOT/'android/probe/ui_transition_fixture.tjs',
        ROOT/'krkr/system/qlie_transitions.ks',ROOT/'runtime/run/data/system/qlie_transition_data.tjs',
        ROOT/'build/fidelity/ui-transition-source.json'])
    transition_sources=json.loads((ROOT/'build/fidelity/ui-transition-source.json').read_text(encoding='utf-8'))
    source_inputs.extend(ROOT/p for p in transition_sources['source_inputs'])
    source_inputs.extend(ROOT/p for p in original_save['source_inputs'])
    manifest['source_inputs']={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in source_inputs}
    manifest['upstream_changes'].append('Opt-in qlie_power universal transition: original mask formula, default KAG path preserved')
    manifest['upstream_changes'].append('Native krkrz Debug target uses -O2; original mask alpha table computed 256 times per frame rather than per pixel')
    manifest['native_draw_threads']=4
    manifest['upstream_changes'].append('BMP serialized header uses fixed 14/40 bytes on Android; exact legacy 160x90 sidecars retain their original pixels')
    manifest['script_storage_encoding']='UTF-16LE with BOM; generated KS/TJS Unicode preserved'
    (PROJECT / "build-inputs.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2),
                                              encoding="utf-8")
    (PROJECT / "resource/build-info.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2),
                                                     encoding="utf-8")
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
