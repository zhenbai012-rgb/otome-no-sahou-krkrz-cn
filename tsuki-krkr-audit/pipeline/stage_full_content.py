"""Produce one external all-story resource archive and a small APK bootstrap."""
import argparse,hashlib,json,zipfile
from pathlib import Path
from full_payload import collect,write_archive,verify_archive,script_fingerprint,shared_assets,ROOT
from portable_scripts import encode_unicode_scripts
PROJECT=Path('D:/Dev/TsukiAndroid/probe')
DEST=Path('D:/Game/TsukiOtome_Android_Full/0.2.0-full-content')

def main(require_host_checks=False):
    config=json.loads((ROOT/'android/probe/app-config.json').read_text(encoding='utf8'));files=collect(android=True)
    if require_host_checks:
        receipt=json.loads((ROOT/'build/full-content/verified-inputs.json').read_text(encoding='utf8'))
        assert receipt['ok'] and receipt['android_script_fingerprint']==script_fingerprint(files),'All-content verified scripts are stale'
    manifest=dict(schema=1,game_id='tsukiotome-cn',version=config['versionName'],versionCode=config['versionCode'],kind='full-content-candidate',chapters=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))['chapters'],reading_units=41882,android_device_verified=False,complete_visual_fidelity_verified=False)
    assets,asset_files=shared_assets(files)
    files={n:v for n,v in files.items() if n.endswith(('.ks','.tjs'))}
    files['tsuki-content.json']=json.dumps(manifest,ensure_ascii=False,indent=2).encode('utf8')
    folder=PROJECT/'full-content';folder.mkdir(parents=True,exist_ok=True);archive=folder/'patch.xp3'
    payload=write_archive(archive,files);verify_archive(archive,payload);verify_archive(assets,asset_files)
    archive_hash=hashlib.file_digest(archive.open('rb'),'sha256').hexdigest()
    package=dict(schema=1,game_id='tsukiotome-cn',version=config['versionName'],minimum_apk_version=config['versionCode'],files={'patch.xp3':dict(bytes=archive.stat().st_size,sha256=archive_hash),'data.xp3':dict(bytes=assets.stat().st_size,sha256=hashlib.file_digest(assets.open('rb'),'sha256').hexdigest())})
    DEST.mkdir(parents=True,exist_ok=True);bundle=DEST/'TsukiOtome-Resources-0.2.0.zip'
    with zipfile.ZipFile(bundle,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=1,allowZip64=True) as z:
        z.writestr('tsuki-package.json',json.dumps(package,ensure_ascii=False,indent=2).encode('utf8'));z.write(archive,'patch.xp3');z.write(assets,'data.xp3')
    # The Android shell always enters through import/start. Keep a bounded
    # fallback so an accidental Bootstrap invocation explains the next action.
    bootstrap={'startup.tjs':'System.inform("请先在启动页面导入配套资源包，再点击开始游戏。");System.exit();\n'.encode('utf8')}
    encode_unicode_scripts(bootstrap);bootstrap['android-probe-manifest.json']=json.dumps(manifest,ensure_ascii=False).encode('utf8')
    write_archive(PROJECT/'archive/data.xp3',bootstrap)
    (PROJECT/'probe-content-manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2),encoding='utf8')
    report=dict(ok=True,version=config['versionName'],resource_archive=str(archive),resource_bytes=archive.stat().st_size,resource_sha256=archive_hash,assets_archive=str(assets),assets=package['files']['data.xp3'],bundle=str(bundle),bundle_bytes=bundle.stat().st_size,bundle_sha256=hashlib.file_digest(bundle.open('rb'),'sha256').hexdigest(),file_count=len(payload)+len(asset_files),all_archived_files_verified=True,android_device_verified=False)
    (ROOT/'build/full-content/payload-manifest.json').write_text(json.dumps(payload,ensure_ascii=False,indent=2),encoding='utf8');(ROOT/'build/full-content/package.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8');(PROJECT/'probe-assets.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8');print(json.dumps(report,ensure_ascii=False,indent=2))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--require-host-checks',action='store_true');main(p.parse_args().require_host_checks)
