"""Validate the shipped two-XP3 resource ZIP against current source, not a draft."""
import hashlib,json,mmap,zipfile
from pathlib import Path
from full_payload import ROOT,BOOTSTRAP,collect,script_fingerprint,verify_archive
from xp3_reader import XP3Reader

def digest(path):
    with Path(path).open('rb') as stream:return hashlib.file_digest(stream,'sha256').hexdigest()

def verify_resources():
    package=json.loads((ROOT/'build/full-content/package.json').read_text(encoding='utf8'))
    inputs=json.loads((ROOT/'build/full-content/verified-inputs.json').read_text(encoding='utf8'))
    files=collect(android=True);expected_scripts=script_fingerprint(files)
    assert inputs['ok'] and inputs['android_script_fingerprint']==expected_scripts,'Stale verified runtime'
    patch=Path(package['resource_archive']);assets=Path(package['assets_archive'])
    payload=json.loads((ROOT/'build/full-content/payload-manifest.json').read_text(encoding='utf8'))
    asset_manifest=json.loads((assets.parent/'assets-manifest.json').read_text(encoding='utf8'))['files']
    verify_archive(patch,payload);verify_archive(assets,asset_manifest)
    reader=XP3Reader(patch.read_bytes())
    actual_scripts={n:hashlib.sha256(reader.read(n)).hexdigest() for n in reader.files if n.endswith(('.ks','.tjs'))}
    assert actual_scripts==expected_scripts,'Actual patch differs from verified scripts'
    for n in actual_scripts:
        raw=reader.read(n);assert raw.startswith(b'\xff\xfe'),n
        text=raw.decode('utf16');assert 'TsukiHostMuted=true' not in text and 'FULL_CHECK' not in text,n
    metadata=json.loads(reader.read('tsuki-content.json'))
    scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
    assert metadata['chapters']==scope['chapters'] and metadata['reading_units']==41882
    assert len(metadata['chapters'])==280
    assert not metadata['android_device_verified'] and not metadata['complete_visual_fidelity_verified']
    with assets.open('rb') as stream,mmap.mmap(stream.fileno(),0,access=mmap.ACCESS_READ) as mapped:
        media=XP3Reader(mapped);assert media.read('startup.tjs')==BOOTSTRAP
        assert set(files)-set(expected_scripts)==set(media.files)-{'startup.tjs'}
        for n,v in files.items():
            if n in expected_scripts:continue
            sha=digest(v) if isinstance(v,Path) else hashlib.sha256(v).hexdigest()
            assert asset_manifest[n]['sha256']==sha,('Actual media differs from source',n)
    bundle=Path(package['bundle'])
    assert digest(bundle)==package['bundle_sha256']
    with zipfile.ZipFile(bundle) as archive:
        assert set(archive.namelist())=={'tsuki-package.json','data.xp3','patch.xp3'}
        manifest=json.loads(archive.read('tsuki-package.json'))
        assert manifest['game_id']=='tsukiotome-cn' and manifest['minimum_apk_version'] in (31,32)
        for name,path in (('data.xp3',assets),('patch.xp3',patch)):
            expected=manifest['files'][name];entry=archive.getinfo(name)
            assert entry.file_size==path.stat().st_size==expected['bytes']
            with archive.open(name) as stream:sha=hashlib.file_digest(stream,'sha256').hexdigest()
            assert sha==digest(path)==expected['sha256'],name
    checks=dict(actual_external_zip_crc_and_hash=True,actual_two_archives_match_source=True,
                all_unicode_scripts_have_bom=True,verified_runtime_fingerprint=True,
                no_host_muting_in_production=True,all_280_scenarios=True,
                primary_bootstrap_and_patch_resolution=True)
    result=dict(ok=True,checks=checks,version=package['version'],bundle=str(bundle),
                bundle_sha256=package['bundle_sha256'],script_count=len(expected_scripts),
                asset_count=len(asset_manifest),reading_units=41882,
                android_device_verified=False,complete_visual_fidelity_verified=False)
    (ROOT/'build/full-content/resource-validation.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    return result

if __name__=='__main__':print(json.dumps(verify_resources(),ensure_ascii=False,indent=2))
