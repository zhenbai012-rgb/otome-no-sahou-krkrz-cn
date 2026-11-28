"""Independent APK identity, exact source overlays, unchanged entry and resources."""
from pathlib import Path
import sys,json,zipfile,hashlib,subprocess,os,shutil
A=Path(__file__).resolve().parents[2];R=A.parent;C=A/'docs/t3-collab'
sys.path.insert(0,str(A/'pipeline'))
from xp3_reader import XP3Reader
sha=lambda b:hashlib.sha256(b).hexdigest()
P=Path('E:/tsuki-r022-s28d-1/TsukiOtome-Android-0.3.6-r022-s28d-Upgrade.apk')
original=P.with_name(P.stem+'-DSH-original.apk')
if not original.exists():shutil.copy2(P,original)
shutil.copy2(R/'.local/r022s28c-project/app/build/outputs/apk/debug/app-debug.apk',P)
BASE=Path('E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk')
with zipfile.ZipFile(BASE)as b,zipfile.ZipFile(P)as z:
 old=XP3Reader(b.read('assets/tsuki/part00.bin'));raw=z.read('assets/tsuki/part00.bin');new=XP3Reader(raw)
 assert set(old.files)==set(new.files),'entry set changed'
 changed=[n for n in old.files if old.read(n)!=new.read(n)]
 expected=['system/qlie_abmp.ks','system/qlie_title.ks','system/qlie_runtime_config.ks']
 assert set(changed)==set(expected),(changed,expected)
 for n in expected:
  text=(A/'krkr'/n).read_text('utf-8-sig');assert new.read(n)==b'\xff\xfe'+text.encode('utf-16-le'),n
 assert old.read('scenario/first.ks')==new.read('scenario/first.ks')
 m=json.loads(z.read('assets/tsuki/manifest.json'));bi=json.loads(z.read('assets/build-info.json'))
 assert m['version']==bi['version']=='0.3.6-r022-s28d'
 patch=m['archives'][1];assert patch['sha256']==sha(raw) and patch['bytes']==len(raw)
 assert m['archives'][0]['sha256']=='b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56'
 assert m['archives'][0]['parts']==[] and m['requires_existing_media']
 lib=z.read('lib/arm64-v8a/libkrkrz.so');assert sha(lib)=='0450a0fdbc9f22185510d3d82a77bc1278824352a3d6a0ace7b0c844092757a1'
 for n in ['lib/arm64-v8a/libSDL3.so','lib/arm64-v8a/libc++_shared.so']:assert z.read(n)==b.read(n)
 assert any(b'title_gpu' in z.read(n) and b'titleGpu' in z.read(n) for n in z.namelist() if n.endswith('.dex'))
 env=dict(os.environ,JAVA_HOME='D:/Dev/TsukiAndroid/jdk/jdk-21.0.13+9')
 tools=Path('D:/Dev/TsukiAndroid/sdk/build-tools/36.0.0')
 checks={}
 for name,args in [('badging',['aapt2.exe','dump','badging',str(P)]),('signature',['apksigner.bat','verify','--print-certs',str(P)]),('alignment',['zipalign.exe','-c','-P','16','4',str(P)])]:
  r=subprocess.run([str(tools/args[0])]+args[1:],capture_output=True,env=env);assert r.returncode==0,(name,r.stderr)
  out=r.stdout.decode('utf-8',errors='replace');checks[name]={'exit_code':r.returncode,'output':out.splitlines()[:5]};(C/f'R022-S28D-reviewed-{name}.txt').write_bytes(r.stdout+r.stderr)
 assert "versionCode='38'" in checks['badging']['output'][0]
 assert '15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686' in '\n'.join(checks['signature']['output']).lower()
 e={'verdict':'ACCEPT_HYBRID_CONTROL_AND_PACKAGE_AFTER_PARENT_FIXES_ANDROID_PENDING','apk':str(P),'sha256':sha(P.read_bytes()),'bytes':P.stat().st_size,'original_dsh_apk':str(original),'patch_sha256':sha(raw),'patch_bytes':len(raw),'entries':len(new.files),'changed_entries':changed,'unchanged_entries':len(new.files)-len(changed),'scenario_first_unchanged':True,'native_sha256':sha(lib),'checks':checks,'control_test':'R022-S28D-review-control.json','status_test':'R022-S28D-status-review.json','android_verified':False,'gpu_runtime_verified':False,'cpu_skip_implemented':False,'performance_accepted':False,'requires_existing_media':True}
(C/'R022-S28D-reviewed-artifacts.json').write_text(json.dumps(e,ensure_ascii=False,indent=2)+'\n','utf-8');print(json.dumps(e,ensure_ascii=False))
