"""Independent real APK, bootstrap and raw startup-log review; no engine runs."""
import hashlib
import json
import mmap
import subprocess
import sys
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT/'pipeline'))
from xp3_reader import XP3Reader
import r013_accept as R13
import r014_accept as R14

APK = Path('E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk')
OLD = Path('E:/tsuki-r013-20261126-2/TsukiOtome-Android-0.3.1-r013-Full.apk')
WORK = ROOT/'build/integrated-acceptance'
OUT = WORK/'r014-review'
OUT.mkdir(exist_ok=True)
sha = lambda b: hashlib.sha256(b).hexdigest()
def file_sha(p):
    with p.open('rb') as f:
        return hashlib.file_digest(f,'sha256').hexdigest()
def patch(z):
    m=json.loads(z.read('assets/tsuki/manifest.json'))
    a=next(a for a in m['archives'] if a['name']=='patch.xp3')
    return XP3Reader(b''.join(z.read('assets/tsuki/'+n) for n in a['parts']))

receipt=json.loads((WORK/'R014-targeted-receipt.json').read_text(encoding='utf8'))
startup_check=json.loads((WORK/'R014-startup-check.json').read_text(encoding='utf8'))
prefix=R14.startup_prefix_text()
out=dict(engine_launches=0,android_device_verified=False,source_commit='08a2fd8',raw_startup_cases={})
for name in ('fixed_missing','fixed_false','fixed_true','old_missing'):
    p=Path('D:/Dev/TsukiAndroid/r014-startup-host')/('stdout-'+name+'.txt')
    text=p.read_bytes().decode('cp932','replace')
    reached='TSR_CFG ' in text
    calls=text.count('TSR_LOG_TO_FILE_CALLED')
    vm_member_read=('*13 = (string)"TsukiLogToFile"' in text or
                    'TsukiLogToFile' in text and 'gpd ' in text)
    expected_old=name=='old_missing'
    assert reached != expected_old
    assert calls==(1 if name=='fixed_true' else 0)
    assert not expected_old or vm_member_read
    errors=[l for l in text.splitlines() if 'exception occured at' in l]
    out['raw_startup_cases'][name]=dict(log_sha256=file_sha(p),reached_runtime_config=reached,
        log_api_calls=calls,exception_headers=errors,exit_code=startup_check['cases'][name]['exit_code'],
        scope='optional-global startup semantics only; title rendering not accepted')

with zipfile.ZipFile(APK) as z,zipfile.ZipFile(OLD) as previous:
    reader=patch(z);old=patch(previous)
    fp={n:sha(reader.read(n)) for n in reader.files}
    old_fp={n:sha(old.read(n)) for n in old.files}
    changed=sorted(n for n in fp if fp[n]!=old_fp.get(n))
    assert fp==receipt['new']['fingerprint'] and len(fp)==849
    assert set(fp)==set(old_fp) and changed==['startup.tjs','system/tsuki_accept_config.tjs']
    actual=reader.read('startup.tjs')
    text=actual.decode('utf-16');before=old.read('startup.tjs').decode('utf-16')
    assert text==before.replace(R14.OLD_PREFIX,prefix,1)
    assert sha(actual)==startup_check['actual_android_startup']['sha256']
    assert prefix in text
    assert fp['system/qlie_abmp.ks']==old_fp['system/qlie_abmp.ks']
    assert R14.config_script(R14.build_config())==reader.read('system/tsuki_accept_config.tjs')
    cfg_a=R13.build_config();cfg_b=R14.build_config()
    assert sorted(k for k in cfg_a if cfg_a[k]!=cfg_b[k])==['build_id','version_code','version_name']
    natives={}
    for name in ('libkrkrz.so','libSDL3.so','libc++_shared.so'):
        path='lib/arm64-v8a/'+name
        raw=z.read(path);assert raw==previous.read(path);natives[name]=sha(raw)
    manifest=json.loads(z.read('assets/tsuki/manifest.json'))
    archives=[]
    for a in manifest['archives']:
        h=hashlib.sha256();size=0
        for n in a['parts']:
            with z.open('assets/tsuki/'+n) as f:
                while b:=f.read(4*1024*1024):h.update(b);size+=len(b)
        assert h.hexdigest()==a['sha256'] and size==a['bytes']
        archives.append(dict(name=a['name'],bytes=size,sha256=h.hexdigest()))
    assert next(a['sha256'] for a in archives if a['name']=='data.xp3')=='b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56'
    dex=OUT/'classes3.dex';dex.write_bytes(z.read('classes3.dex'))
    dump=subprocess.check_output(['D:/Dev/TsukiAndroid/sdk/build-tools/36.0.0/dexdump.exe','-d',str(dex)]).decode('utf8','replace')
    at=dump.index("Class descriptor  : 'Ljp/wamsoft/krkrz/ShutterAcceptEngineActivity;'")
    end=dump.find('\nClass #',at)
    cls=dump[at:end if end!=-1 else len(dump)]
    assert all(s in cls for s in ('onDestroy','Landroid/os/Process;.myPid','Landroid/os/Process;.killProcess'))
    (OUT/'accept-engine-dex.txt').write_text(cls,encoding='utf8')
out['actual_apk']=dict(path=str(APK),bytes=APK.stat().st_size,sha256=file_sha(APK),
    startup_sha256=sha(actual),source_prefix_inlined=True,scripts=849,changed_scripts=changed,
    native_sha256=natives,archives=archives,own_process_teardown_in_dex=True)
assert out['actual_apk']['sha256']=='020e4f9bebb3d25898bd8081ab551a017e87cac82d0ac34bd5199f8f1b64434c'
with Path('D:/Dev/TsukiAndroid/r014-stage/data.xp3').open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as mm:
    media=XP3Reader(mm);key='image/qabmp/movie_db62bf21bc745254/00001.png'
    assert key in media.files
    out['host_fixture_missing_title_asset']=dict(key=key,present_in_complete_media=True,bytes=len(media.read(key)))
out['verdict']='ACCEPT_STARTUP_REPAIR_FOR_DEVICE_RETEST_NOT_ANDROID_PASS'
(HERE/'R014-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(out,ensure_ascii=False,indent=2))
