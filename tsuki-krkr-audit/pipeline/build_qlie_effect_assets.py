"""Build original-mask and original-keyframe inputs; never estimate from video."""
import hashlib
import io
import json
from pathlib import Path
from PIL import Image, ImageChops
from qlie_animation import parse_animation
from fix_dpng import convert as decode_dpng

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'

def tjs(v):
    if isinstance(v,dict):return '%['+', '.join(json.dumps(k,ensure_ascii=False)+' => '+tjs(x) for k,x in v.items())+']'
    if isinstance(v,list):return '['+', '.join(tjs(x) for x in v)+']'
    return json.dumps(v,ensure_ascii=False)

def build():
    flash=ROOT/'extracted/data2/画像/effect/フラッシュ.b'
    animation=parse_animation(flash.read_bytes())
    common,solid=animation['motions'][0]['layers']
    # This renderer handles the verified common-alpha + white solid subset.
    # Fail if the source differs, rather than silently approximating another .b.
    assert animation['size']==[1280,720] and common['channel']==1 and solid['channel']==0
    assert [k[0] for k in common['frames'][:3]]==[0,120,260]
    assert solid['frames'][0][1]==1 and solid['frames'][0][36:38]==[1280,720]
    assert all(k[1]==0 for k in solid['frames'][1:])
    assert solid['frames'][0][48:50]==[0xffffff,255]
    assert all(k[45] in (0,1) for k in common['frames'])
    (DATA/'system').mkdir(parents=True,exist_ok=True)
    (DATA/'system/qlie_animation_data.tjs').write_text('global.QAnimation='+tjs({'flash':animation})+';\n',encoding='utf-8',newline='\n')
    records=[]
    rules=DATA/'rule';rules.mkdir(exist_ok=True)
    for p in sorted((ROOT/'extracted/data4/fade').glob('*.png')):
        raw=p.read_bytes();png=decode_dpng(raw) if raw.startswith(b'DPNG') else raw
        with Image.open(io.BytesIO(png)) as im:
            rgb=im.convert('RGB');r,g,b=rgb.split()
            if ImageChops.difference(r,g).getbbox() or ImageChops.difference(r,b).getbbox():
                raise ValueError('Mask must retain original red channel: '+p.name)
        dest=rules/('qlie_'+p.name);dest.write_bytes(png)
        records.append(dict(source=p.relative_to(ROOT).as_posix(),storage='rule/'+dest.name,
                            source_sha256=hashlib.sha256(raw).hexdigest(),sha256=hashlib.sha256(png).hexdigest()))
    report=dict(flash_source=flash.relative_to(ROOT).as_posix(),flash_sha256=hashlib.sha256(flash.read_bytes()).hexdigest(),
                alpha_keys=[[k[0],k[49],k[45]] for k in common['frames'][:3]],rules=records,
                android_verified=False)
    (ROOT/'build/qlie-effect-assets.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print('Source flash keys and',len(records),'original rule masks staged')

if __name__=='__main__':build()
