"""Stage all accepted content in a compact, lossless, self-contained APK payload."""
import argparse,hashlib,json,os,struct,zlib
from pathlib import Path
from full_payload import ROOT,collect,script_fingerprint,chunks,BOOTSTRAP,verify_archive
from stage_android_probe import block

WORK=ROOT/'build/integrated-acceptance'
STAGE=Path('D:/Dev/TsukiAndroid/probe/integrated')

def write_compact(dest,files,known=None,compress_scripts=False):
    known=known or {};entries=[];manifest={};shared={};saved=0
    with dest.open('wb') as out:
        out.write(b'XP3\r\n \n\x1a\x8bg\x01'+b'\0'*8)
        for name,value in sorted(files.items()):
            if compress_scripts or name.startswith('fonts/'):
                raw=value if isinstance(value,bytes) else value.read_bytes()
                sha=hashlib.sha256(raw).hexdigest();adler=zlib.adler32(raw);length=len(raw)
                zipped=zlib.compress(raw,9);data=zipped if len(zipped)<length else raw;flag=int(len(zipped)<length)
                offset=out.tell();out.write(data);archived=len(data)
            else:
                hint=known.get(name,{}).get('sha256')
                if hint in shared:
                    offset,length,archived,adler,flag=shared[hint];sha=hint;saved+=length
                else:
                    offset=out.tell();digest=hashlib.sha256();adler=1;length=0
                    for raw in chunks(value):out.write(raw);digest.update(raw);adler=zlib.adler32(raw,adler);length+=len(raw)
                    sha=digest.hexdigest();archived=length;flag=0
                    if hint:assert sha==hint,(name,'asset source changed')
                    shared[sha]=(offset,length,archived,adler,flag)
            encoded=name.encode('utf-16-le');info=struct.pack('<IQQH',0,length,archived,len(encoded)//2)+encoded
            entries.append(block(b'File',block(b'info',info)+block(b'segm',struct.pack('<IQQQ',flag,offset,length,archived))+block(b'adlr',struct.pack('<I',adler&0xffffffff))))
            manifest[name]=dict(bytes=length,sha256=sha)
        position=out.tell();plain=b''.join(entries);packed=zlib.compress(plain,9)
        out.write(struct.pack('<BQQ',1,len(packed),len(plain))+packed);out.seek(11);out.write(struct.pack('<Q',position))
    return manifest,saved

def main():
    p=argparse.ArgumentParser();p.add_argument('--scripts-only',action='store_true');args=p.parse_args()
    receipt=json.loads((ROOT/'build/full-content/verified-inputs.json').read_text(encoding='utf8'))
    files=collect(android=True);fingerprint=script_fingerprint(files)
    assert receipt['ok'] and receipt['android_script_fingerprint']==fingerprint,'Runtime must match acceptance checks'
    if args.scripts_only:
        result=json.loads((WORK/'integrated-payload.json').read_text(encoding='utf8'))
        assert result['ok']
        old=result['android_script_fingerprint'];changed=[n for n in fingerprint if old.get(n)!=fingerprint[n]]
        assert all(n.startswith('system/') or n=='startup.tjs' for n in changed),changed
        regression=json.loads((WORK/'capture-regression.json').read_text());assert len(regression)==6 and all(v['exit_code']==0 for v in regression.values())
        data=STAGE/'data.xp3';assert data.stat().st_size==result['archives']['data.xp3']['bytes']
        scripts={n:v for n,v in files.items() if n.endswith(('.ks','.tjs'))};dest=STAGE/'patch.xp3'
        manifest,_=write_compact(dest,scripts,compress_scripts=True);verify_archive(dest,manifest)
        (STAGE/'patch.xp3.files.json').write_text(json.dumps(manifest,ensure_ascii=False),encoding='utf8')
        result['archives']['patch.xp3']=dict(bytes=dest.stat().st_size,sha256=hashlib.file_digest(dest.open('rb'),'sha256').hexdigest())
        result['android_script_fingerprint']=fingerprint;result['payload_bytes']=sum(v['bytes'] for v in result['archives'].values())
        result['targeted_capture_regression']=regression
        (WORK/'integrated-payload.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8');print('Verified script-only refresh',changed);return
    images=json.loads((WORK/'lossless-images.json').read_text(encoding='utf8'));assert images['ok'] and images['all_rgba_verified']
    old=json.loads(Path('D:/Dev/TsukiAndroid/probe/full-content/assets-manifest.json').read_text(encoding='utf8'))
    scripts={n:v for n,v in files.items() if n.endswith(('.ks','.tjs'))}
    media={n:v for n,v in files.items() if n not in scripts};media['startup.tjs']=BOOTSTRAP;known=dict(old['files'])
    # The PC OGV and Android lossless WebM contain the same 3531 decoded frames
    # and original audio packets. Only the latter is opened by Android scripts.
    assert all('movie/op1.ogv' not in v.decode('utf16') for n,v in scripts.items() if n.endswith('.ks'))
    assert not any('QMediaData.movie' in v.decode('utf16') and 'QMediaData.movieVolume' not in v.decode('utf16') for v in scripts.values())
    media.pop('movie/op1.ogv')
    for n,r in images['files'].items():
        assert n in media
        p=media[n];assert hashlib.file_digest(p.open('rb'),'sha256').hexdigest()==r['source_sha256'],n
        media[n]=Path(r['path']);known[n]=r
        if r['reference']:
            base=images['files'][r['reference']];assert base['encoding']=='full' and not base['reference']
            assert base['rgba_sha256']==r['base_rgba_sha256']
    STAGE.mkdir(exist_ok=True)
    records={};dedup=0
    for name,payload,compress in [('data.xp3',media,False),('patch.xp3',scripts,True)]:
        print('Writing',name,len(payload),'files',flush=True)
        dest=STAGE/name;manifest,saved=write_compact(dest,payload,known,compress);dedup+=saved
        print('Verifying',name,dest.stat().st_size,flush=True);verify_archive(dest,manifest)
        records[name]=dict(bytes=dest.stat().st_size,sha256=hashlib.file_digest(dest.open('rb'),'sha256').hexdigest())
        (STAGE/(name+'.files.json')).write_text(json.dumps(manifest,ensure_ascii=False),encoding='utf8')
    result=dict(ok=True,archives=records,android_script_fingerprint=fingerprint,
        archive_files=len(media)+len(scripts),scenarios=280,reading_units=41882,
        lossless_images=images['images'],all_image_rgba_verified=True,
        unchanged_media='All original OGG/WAV and active lossless Android WebM retained byte-for-byte',
        excluded_redundant_desktop_movie=dict(name='movie/op1.ogv',source_video_frames_unchanged=3531),
        deduplicated_bytes=dedup,payload_bytes=sum(r['bytes'] for r in records.values()),
        android_device_verified=False)
    (WORK/'integrated-payload.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print({k:v for k,v in result.items() if k not in ('android_script_fingerprint','archives')})
if __name__=='__main__':main()
