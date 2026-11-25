"""Original actor defaults, exact resource selection and base geometry."""
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import re
from qlie_templates import virtual_file

ROOT=Path(__file__).resolve().parents[1]

def read(path):
    b=path.read_bytes()
    if 'extracted_cn' in path.parts:return re.sub(r'\r+\n','\n',b.decode('gb18030'))
    for encoding in ('utf-8-sig','cp932'):
        try:return re.sub(r'\r+\n','\n',b.decode(encoding))
        except UnicodeDecodeError:pass
    raise ValueError('Cannot decode source: '+str(path))

@lru_cache(maxsize=None)
def defaults(flavor='avg'):
    p=virtual_file(flavor+'/imoscripter_chara8e.s')
    match=re.search(r'^@@!Imo_Chara8e_DefaultParam\n(.*?)(?=^@@!|\Z)',read(p),re.M|re.S)
    if match is None:raise ValueError('Actor defaults label not found: '+str(p))
    text=match[1]
    return dict(re.findall(r'\\v,"([^"]+)","([^"]*)"',text))

@lru_cache(maxsize=None)
def name_style(flavor='avg'):
    source=virtual_file(flavor+'/imoscripter_custom.s')
    text=read(source)
    body=text.split('@@!Imo_ApplyMessageName\n',1)[-1].split('\n@@!',1)[0]
    match=re.search(r'\[c,\$([0-9a-fA-F]{8})\]【',body)
    settings=virtual_file(flavor+'/projectsetting.txt')
    cfg=dict(l.split('=',1) for l in read(settings).splitlines() if '=' in l)
    output_cfg=dict(l.split('=',1) for l in read(virtual_file(flavor+'/setting.txt')).splitlines() if '=' in l)
    return dict(rgb=int(match[1],16)&0xffffff if match else None,
                body_rgb=int(output_cfg['OverrideTextColor'].lstrip('$'),16)&0xffffff,
                indent=cfg.get('ReturnSpaceEnable')=='1',source=source.relative_to(ROOT).as_posix(),
                indent_basis='Original message paragraph setting plus user-confirmed one-character PC name indent')

@lru_cache(maxsize=1)
def png_map():return json.loads((ROOT/'dpng_map.json').read_text(encoding='utf-8'))

@lru_cache(maxsize=None)
def exact_storage(name):
    for ext in ('.png','.b','.argb','.ogv','.bmp','.jpg'):
        p=virtual_file('立ち絵/'+name+ext)
        if p is None or p.stat().st_size==0:continue
        if ext=='.b':return '@abmp:'+hashlib.sha256(p.read_bytes()).hexdigest()[:24]
        rel=p.relative_to(ROOT/'extracted').as_posix() if 'extracted' in p.parts else p.relative_to(ROOT).as_posix()
        mapped=png_map().get(rel,png_map().get(rel.lower(),rel))
        q=ROOT/mapped if mapped.startswith('dpng_fixed/') else p
        if q.read_bytes()[:8]!=b'\x89PNG\r\n\x1a\n':return None
        return mapped
    return None

def tuple_name(state):
    parts=[]
    for i in range(7):
        v=state.get('file'+str(i),'none')
        if v.lower()=='none':
            # Native 01SubFile permanently clears all following tuple fields.
            for j in range(i,7):state['file'+str(j)]='none'
            break
        parts.append(v)
    return ''.join(parts)

def build():
    from qlie_animation import parse_animation
    from build_qlie_effect_assets import tjs
    data=ROOT/'runtime/run/data/system';data.mkdir(parents=True,exist_ok=True)
    base=virtual_file('立ち絵/motion/motion01.b');animation=parse_animation(base.read_bytes())
    tracks=[t for t in animation['motions'][0]['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4]
    if len(tracks)!=1:raise ValueError('Default motion base changed')
    key=tracks[0]['frames'][0]
    if key[9]!=0 or key[36:38]!=[100,100] or key[41]!=0:raise ValueError('Unsupported base transform')
    base_data=dict(size=animation['size'],anchor=key[28:30],offset=key[33:35],source=base.relative_to(ROOT).as_posix(),
                   sha256=hashlib.sha256(base.read_bytes()).hexdigest(),animated_motion_complete=False)
    result=dict(defaults={f:defaults(f) for f in ('avg','avg2')},bases={'motion/motion01':base_data},
                names={f:name_style(f) for f in ('avg','avg2')})
    refs=['avg/imoscripter_chara8e.s','avg/imoscripter_template_chara8e.txt','avg/imoscripter_custom.s',
          'avg/projectsetting.txt','avg/setting.txt','misc/misc.s']
    result['sources']={rel:dict(file=(p:=virtual_file(rel)).relative_to(ROOT).as_posix(),
                              sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for rel in refs}
    (data/'qlie_actor_data.tjs').write_text('global.QActorData='+tjs(result)+';\n',encoding='utf-8')
    (ROOT/'build/actor-contract.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Original actor defaults/base staged:',base_data['anchor'],base_data['size'])

if __name__=='__main__':build()
