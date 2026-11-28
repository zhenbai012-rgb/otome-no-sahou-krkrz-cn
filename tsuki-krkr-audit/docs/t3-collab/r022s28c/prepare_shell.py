"""Review repair: reproducible Java/resource shell, no CMake or media copying.
This stages the accepted OLD assets only; implementation must replace patch and
wire the real title GPU setting before declaring a candidate.
"""
from pathlib import Path
import shutil,re,zipfile,json,subprocess
ROOT=Path(__file__).resolve().parents[4];AUDIT=ROOT/'tsuki-krkr-audit'
P=ROOT/'.local/r022s28c-project';T=ROOT/'r008-android-build-1/project'
OLD=Path('D:/Dev/TsukiAndroid/r013-android');ENV=Path('D:/Dev/TsukiAndroid')
BASE=Path('E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk')
P.mkdir(parents=True,exist_ok=True);(P/'controlled-marker.json').write_text(json.dumps({'task':'R022-S28C','kind':'thin-java-shell'}),'utf-8')
for name in ['gradlew','gradlew.bat','settings.gradle','gradle.properties']:
 shutil.copy2(T/name,P/name)
(P/'gradle.properties').write_text((P/'gradle.properties').read_text('utf-8-sig')+'\nandroid.builtInKotlin=false\nandroid.newDsl=false\n','utf-8')
shutil.copytree(T/'gradle',P/'gradle',dirs_exist_ok=True)
shutil.copytree(OLD/'gradle/wrapper',P/'gradle/wrapper',dirs_exist_ok=True)
(P/'local.properties').write_text('sdk.dir=D:/Dev/TsukiAndroid/sdk\n','utf-8')
def overlay(src,dst):
 for f in src.rglob('*'):
  if f.is_file():
   q=dst/f.relative_to(src);q.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(f,q)
M=P/'app/src/main';M.mkdir(parents=True,exist_ok=True)
for s in [OLD/'app/src/main/java',OLD/'app/src/nogames/java',AUDIT/'android/java']:overlay(s,M/'java')
overlay(OLD/'app/src/main/res',M/'res')
shutil.copy2(T/'app/src/main/res/values/pad_packs.xml',M/'res/values/pad_packs.xml')
xml=(OLD/'app/src/main/AndroidManifest.xml').read_text('utf-8-sig')
xml=re.sub(r'<!-- PLAYGAMES:BEGIN.*?<!-- PLAYGAMES:END -->','',xml,flags=re.S)
(M/'AndroidManifest.xml').write_text(xml,'utf-8')
build=(T/'app/build.gradle').read_text('utf-8-sig')
build=build.replace("applicationId 'org.tsukiotome.shutterdiag'","applicationId 'local.tsukiotome.probe'")
build=build.replace('versionCode 5005','versionCode 37').replace("versionName 'R008-0.1'","versionName '0.3.5-r022-s28c'")
a=build.index('    sourceSets {');b=build.index('    signingConfigs {',a)
build=build[:a]+'''    sourceSets { main {
        java.srcDirs = ['src/main/java']
        res.srcDirs = ['src/main/res']
        manifest.srcFile 'src/main/AndroidManifest.xml'
        jniLibs.srcDirs = ['src/main/jniLibs']
        assets.srcDirs = ['src/main/assets']
    } }
'''+build[b:]
build=build.replace("storeFile file('../diag-debug.jks')","storeFile file('C:/Users/27828/.android/debug.keystore')").replace("storePassword 'shutterdiag'","storePassword 'android'").replace("keyAlias 'shutterdiag'","keyAlias 'androiddebugkey'").replace("keyPassword 'shutterdiag'","keyPassword 'android'")
build+='''
// Use compatible versions already present in this host's offline cache.
configurations.configureEach { resolutionStrategy.force(
    'androidx.core:core-ktx:1.9.0','androidx.arch.core:core-runtime:2.2.0',
    'org.jetbrains.kotlin:kotlin-stdlib:1.8.22',
    'org.jetbrains.kotlin:kotlin-stdlib-common:1.8.22',
    'org.jetbrains.kotlin:kotlin-stdlib-jdk7:1.8.22',
    'org.jetbrains.kotlin:kotlin-stdlib-jdk8:1.8.22') }
'''
(P/'app/build.gradle').write_text(build,'utf-8')
with zipfile.ZipFile(BASE)as z:
 for n in z.namelist():
  if n.startswith('assets/')or n.startswith('lib/arm64-v8a/'):
   q=M/n.replace('lib/arm64-v8a/','jniLibs/arm64-v8a/',1);q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(z.read(n))
lib=M/'jniLibs/arm64-v8a/libkrkrz.so'
shutil.copy2(ENV/'probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so',lib)
subprocess.run([str(ENV/'sdk/ndk/28.2.13676358/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-strip.exe'),'--strip-unneeded',str(lib)],check=True)
print(P)
