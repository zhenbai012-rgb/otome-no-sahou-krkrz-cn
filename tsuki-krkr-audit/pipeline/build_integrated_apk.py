"""Embed the verified payload, align, sign, and independently verify one APK.

No ZIP64 EOCD: Android's APK verifier rejects it. Python's conservative 2 GiB
ZIP64 threshold is raised to ZIP's actual uint32 boundary; all entries <512 MiB.
"""
import argparse,hashlib,io,json,mmap,os,shutil,struct,subprocess,zipfile
from pathlib import Path
from full_payload import ROOT,collect,script_fingerprint
from xp3_reader import XP3Reader

WORK=ROOT/'build/integrated-acceptance'
STAGE=Path('D:/Dev/TsukiAndroid/probe/integrated')
ENV=Path('D:/Dev/TsukiAndroid')
JAVA=ENV/'jdk/jdk-21.0.13+9/bin/java.exe'
SIGNER=ENV/'sdk/build-tools/36.0.0/lib/apksigner.jar'
ALIGN=ENV/'sdk/build-tools/36.0.0/zipalign.exe'
AAPT=ENV/'sdk/build-tools/36.0.0/aapt2.exe'
DEST=Path('D:/Game/TsukiOtome_Android_Full/0.3.0-integrated')
PART=512*1024*1024

def sha(path):
    with path.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def run(args,log):
    with (WORK/log).open('wb') as out:subprocess.run([str(a) for a in args],stdout=out,stderr=subprocess.STDOUT,check=True)
def zip32(path):
    with path.open('rb') as f:
        f.seek(-min(65557,path.stat().st_size),2);tail=f.read()
    at=tail.rfind(b'PK\x05\x06');assert at>=0,'No ZIP EOCD'
    assert at<20 or tail[at-20:at-16]!=b'PK\x06\x07','ZIP64 APK is unsupported'
    disk,centraldisk,countdisk,count,size,offset,comment=struct.unpack_from('<4H2IH',tail,at+4)
    assert disk==centraldisk==0 and count==countdisk and offset!=0xffffffff and size!=0xffffffff
    assert path.stat().st_size<0xffffffff

def verify(apk,receipt):
    zip32(apk);manifest_script={};manifest_asset={}
    with zipfile.ZipFile(apk) as z:
        names=z.namelist();assert len(names)==len(set(names))
        m=json.loads(z.read('assets/tsuki/manifest.json'));assert m['schema']==1
        for arc in m['archives']:
            h=hashlib.sha256();size=0;script=bytearray() if arc['name']=='patch.xp3' else None
            for part in arc['parts']:
                info=z.getinfo('assets/tsuki/'+part);assert info.compress_type==zipfile.ZIP_STORED and info.file_size<=PART
                with z.open(info) as f:
                    while b:=f.read(4*1024*1024):
                        h.update(b);size+=len(b)
                        if script is not None:script.extend(b)
            assert size==arc['bytes'] and h.hexdigest()==arc['sha256'],arc['name']
            assert {k:arc[k] for k in ('bytes','sha256')}==receipt['archives'][arc['name']]
            if script is not None:
                r=XP3Reader(script);manifest_script={n:hashlib.sha256(r.read(n)).hexdigest() for n in r.files}
                assert all(r.read(n).startswith(b'\xff\xfe') for n in r.files),'Missing Unicode script BOM'
        assert manifest_script==script_fingerprint(collect(android=True)),'Actual APK scripts differ from accepted source'
        libs={}
        for n in names:
            if n.startswith('lib/') and n.endswith('.so'):
                assert n.startswith('lib/arm64-v8a/'),n
                raw=z.read(n);assert raw[:5]==b'\x7fELF\x02'
                phoff=struct.unpack_from('<Q',raw,32)[0];phsize,count=struct.unpack_from('<HH',raw,54)
                aligns=[struct.unpack_from('<Q',raw,phoff+i*phsize+48)[0] for i in range(count) if struct.unpack_from('<I',raw,phoff+i*phsize)[0]==1]
                assert aligns and min(aligns)>=16384,(n,aligns)
                libs[n]=dict(bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest(),load_alignment=aligns)
        assert 'lib/arm64-v8a/libkrkrz.so' in libs
        assert b'TSKIMG1' in z.read('lib/arm64-v8a/libkrkrz.so'),'Native packed image decoder absent'
    run([ALIGN,'-c','-P','16','4',apk],'apk-alignment.log')
    run([JAVA,'-Xmx1024m','-jar',SIGNER,'verify','--verbose','--print-certs',apk],'apk-signature.log')
    sig=(WORK/'apk-signature.log').read_text(encoding='utf8')
    # With minSdk=29, apksigner verifies v3 and reports lower, unused schemes as
    # false. A successful v3 verification covers every supported API (29–36).
    assert sig.startswith('Verifies') and 'Verified using v3 scheme (APK Signature Scheme v3): true' in sig
    run([AAPT,'dump','badging',apk],'apk-badging.log')
    badging=(WORK/'apk-badging.log').read_text(encoding='utf8')
    assert "name='local.tsukiotome.probe'" in badging and "versionCode='32'" in badging and "targetSdkVersion:'36'" in badging
    report=dict(ok=True,apk=str(apk),bytes=apk.stat().st_size,sha256=sha(apk),
        single_self_contained_apk=True,zip64_eocd=False,archives=m['archives'],
        scripts=len(manifest_script),script_fingerprint_matches_accepted_source=True,
        all_embedded_archive_hashes_verified=True,native_libraries=libs,
        signature_verified=True,alignment_16kb_verified=True,android_device_verified=False,
        lossless_image_native_test=(WORK/'native-images.log').read_text(encoding='utf8').strip())
    (WORK/'apk-validation.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8')
    print('VERIFIED',str(apk),report['bytes'],report['sha256'],flush=True)
    return report

def main():
    p=argparse.ArgumentParser();p.add_argument('--verify',type=Path);a=p.parse_args()
    receipt=json.loads((WORK/'integrated-payload.json').read_text(encoding='utf8'))
    assert receipt['ok'] and receipt['android_script_fingerprint']==script_fingerprint(collect(android=True))
    assert 'NATIVE_PACKED_IMAGE_PASS' in (WORK/'native-images.log').read_text()
    if a.verify:verify(a.verify,receipt);return
    base=ENV/'probe/build/android/app/outputs/apk/debug/TsukiOtome-Android-Probe-0.3.0-integrated-debug.apk'
    assert base.is_file();DEST.mkdir(parents=True,exist_ok=True)
    unsigned=STAGE/'unsigned.apk';aligned=STAGE/'aligned.apk';final=DEST/'TsukiOtome-Android-0.3.0-Full.apk'
    assert receipt['payload_bytes']+base.stat().st_size+2*1024*1024<0xffffffff,'Payload exceeds standard APK capacity'
    manifest=dict(schema=1,game_id='tsukiotome-cn',version='0.3.0-integrated',scenarios=280,reading_units=41882,archives=[])
    for n,r in receipt['archives'].items():assert sha(STAGE/n)==r['sha256'],n
    old_limit=zipfile.ZIP64_LIMIT;zipfile.ZIP64_LIMIT=0xffffffff
    try:
        with zipfile.ZipFile(base) as src,zipfile.ZipFile(unsigned,'w',allowZip64=False) as out:
            for info in src.infolist():
                if info.filename.upper().startswith('META-INF/') or info.filename=='assets/data.xp3':continue
                raw=src.read(info)
                if info.filename=='assets/build-info.json':
                    v=dict(schema=2,version='0.3.0-integrated',native_engine_build_info=json.loads(raw),
                           integrated_payload=receipt,final_runtime_scripts_sha256=receipt['android_script_fingerprint'])
                    raw=json.dumps(v,ensure_ascii=False).encode('utf8')
                out.writestr(info,raw)
            covered=io.BytesIO()
            with zipfile.ZipFile(covered,'w',compression=zipfile.ZIP_DEFLATED) as source:
                for name in ('pipeline/qlie_animation.py','licenses/CrySirror-MPL-2.0.txt'):
                    source.writestr(name,(ROOT/name).read_bytes())
            out.writestr('assets/licenses/Migration-Source.zip',covered.getvalue())
            number=0
            for n,r in receipt['archives'].items():
                arc=dict(name=n,**r,parts=[])
                with (STAGE/n).open('rb') as f:
                    left=r['bytes']
                    while left:
                        name=f'part{number:02d}.bin';number+=1;amount=min(left,PART);info=zipfile.ZipInfo('assets/tsuki/'+name,(2026,11,25,0,0,0));info.file_size=amount;info.compress_type=zipfile.ZIP_STORED
                        print('Embedding',name,amount,flush=True)
                        with out.open(info,'w') as target:
                            remaining=amount
                            while remaining:
                                b=f.read(min(4*1024*1024,remaining));assert b;target.write(b);remaining-=len(b)
                        arc['parts'].append(name);left-=amount
                manifest['archives'].append(arc)
            out.writestr('assets/tsuki/manifest.json',json.dumps(manifest,ensure_ascii=False,indent=2).encode('utf8'))
    finally:zipfile.ZIP64_LIMIT=old_limit
    zip32(unsigned)
    print('Aligning',flush=True);run([ALIGN,'-P','16','-f','4',unsigned,aligned],'apk-align-build.log');zip32(aligned)
    print('Signing',flush=True)
    run([JAVA,'-Xmx1024m','-jar',SIGNER,'sign','--ks',Path('C:/Users/27828/.android/debug.keystore'),
        '--ks-key-alias','androiddebugkey','--ks-pass','pass:android','--key-pass','pass:android',
        '--v1-signing-enabled','true','--v2-signing-enabled','true','--v3-signing-enabled','true','--v4-signing-enabled','false',
        '--out',final,aligned],'apk-sign-build.log')
    report=verify(final,receipt)
    (DEST/'SHA256.txt').write_text(report['sha256']+'  '+final.name+'\n',encoding='ascii')
    shutil.copy2(WORK/'apk-validation.json',DEST/'包校验记录.json')
    unsigned.unlink();aligned.unlink()
if __name__=='__main__':main()
