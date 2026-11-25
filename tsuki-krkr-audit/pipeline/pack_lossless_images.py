"""Android-only image transport. Every decoded RGBA byte is verified unchanged.

Source PNGs and the PC preview are never overwritten. One-level XOR references
share the original pixels of related expressions; full images use lossless WebP.
The runtime format is versioned and self-describing, with bounded base names.
"""
import argparse, concurrent.futures, hashlib, io, json, os, struct, time
from pathlib import Path
import numpy as np
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/'build/integrated-acceptance'
CACHE=Path('D:/Dev/TsukiAndroid/probe/integrated-images')
MAGIC=b'TSKIMG1\0'

def webp(a):
    b=io.BytesIO();Image.fromarray(a).save(b,format='WEBP',lossless=True,exact=True,method=4)
    raw=b.getvalue()
    assert np.array_equal(np.asarray(Image.open(io.BytesIO(raw)).convert('RGBA')),a),'WebP pixel mismatch'
    return raw

def packed(a,base=''):
    name=base.encode('utf8');h,w,_=a.shape
    return MAGIC+struct.pack('<III',w,h,len(name))+name+webp(a)

def convert_group(names,inputs):
    names=sorted(names);base=names[0];base_a=np.asarray(Image.open(inputs[base]['path']).convert('RGBA'))
    result={}
    for n in names:
        p=Path(inputs[n]['path']);a=base_a if n==base else np.asarray(Image.open(p).convert('RGBA'))
        identity=dict(source_sha256=hashlib.file_digest(p.open('rb'),'sha256').hexdigest(),base=base if n!=base else '',version=1)
        dest=CACHE/(hashlib.sha256(n.encode()).hexdigest()+'.timg');receipt=dest.with_suffix('.json')
        if receipt.exists() and dest.exists():
            old=json.loads(receipt.read_text())
            if all(old.get(k)==v for k,v in identity.items()) and old['base_rgba_sha256']==hashlib.sha256(base_a).hexdigest():
                result[n]=old;continue
        raw=None;chosen='full';ref=''
        if n!=base:
            delta=np.bitwise_xor(a,base_a);candidate=packed(delta,base)
            # Save encode time for small expression deltas. Otherwise compare
            # against the complete lossless image and original PNG.
            if len(candidate)<p.stat().st_size*0.42:raw=candidate;chosen='xor';ref=base
        if raw is None:
            full=packed(a)
            if n!=base and len(candidate)<len(full):raw=candidate;chosen='xor';ref=base
            else:raw=full
        if (n!=base or len(names)==1) and len(raw)>=p.stat().st_size:
            raw=p.read_bytes();chosen='png';ref=''
        if chosen=='xor':
            blen=struct.unpack_from('<I',raw,16)[0]
            decoded=np.asarray(Image.open(io.BytesIO(raw[20+blen:])).convert('RGBA'))
            assert np.array_equal(np.bitwise_xor(decoded,base_a),a),'Delta pixel mismatch'
        temp=dest.with_suffix('.pending');temp.write_bytes(raw);os.replace(temp,dest)
        r=dict(**identity,base_rgba_sha256=hashlib.sha256(base_a).hexdigest(),reference=ref,
               path=str(dest),bytes=len(raw),sha256=hashlib.sha256(raw).hexdigest(),
               rgba_sha256=hashlib.sha256(a).hexdigest(),width=int(a.shape[1]),height=int(a.shape[0]),
               encoding=chosen,rgba_verified=True)
        receipt.write_text(json.dumps(r,ensure_ascii=False),encoding='utf8');result[n]=r
    return result

def main():
    p=argparse.ArgumentParser();p.add_argument('--workers',type=int,default=4);a=p.parse_args()
    groups=json.loads((WORK/'packaging-samples/image-groups.json').read_text(encoding='utf8'))
    inputs=json.loads(Path('D:/Dev/TsukiAndroid/probe/full-content/assets-manifest.json').read_text(encoding='utf8'))['inputs']
    # Rules and metadata-bearing PNGs remain in their original encoding.
    groups=[[n for n in g if not n.startswith('rule/') and not Image.open(inputs[n]['path']).info] for g in groups]
    groups=[g for g in groups if g];CACHE.mkdir(parents=True,exist_ok=True);result={};started=time.time()
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as pool:
        futures=[pool.submit(convert_group,g,inputs) for g in groups]
        for i,f in enumerate(concurrent.futures.as_completed(futures)):
            result.update(f.result())
            if i%100==0:print('groups',i+1,'/',len(groups),'images',len(result),'seconds',round(time.time()-started),flush=True)
    out=dict(ok=True,files=result,source_bytes=sum(inputs[n]['bytes'] for n in result),
             packed_bytes=sum(r['bytes'] for r in result.values()),images=len(result),
             all_rgba_verified=True,original_sources_modified=False)
    (WORK/'lossless-images.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf8')
    print({k:v for k,v in out.items() if k!='files'})

if __name__=='__main__':main()
