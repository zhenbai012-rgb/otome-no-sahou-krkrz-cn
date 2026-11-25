"""Compile the two original shutter-end includes, separately for AVG/AVG2.

Only exact, paired-source identities are accepted. Programs are merged into the
caller's sentence; an include is not an implicit sentence/refresh boundary.
"""
from functools import lru_cache
import hashlib,json,re
from pathlib import Path
from actor_contract import read
from qlie_templates import virtual_file,include_files,expand

ROOT=Path(__file__).resolve().parents[1]
ALIASES={'僔儍僢僞ー僄儞僪':'シャッターエンド','僔儍僢僞ー僄儞僪2':'シャッターエンド2'}
NAMES=tuple(ALIASES.values())

def canonical(name):
    return ALIASES.get(name,name) if ALIASES.get(name,name) in NAMES else None

@lru_cache(maxsize=None)
def defaults(kind,flavor):
    p=virtual_file(f'{flavor}/imoscripter_{kind}.s')
    section=re.search(r'^@@!Imo_'+kind.capitalize()+r'_DefaultParam\n(.*?)(?=^@@!|\Z)',read(p),re.M|re.S)
    if not section:raise ValueError('Original default section missing: '+str(p))
    return dict((k,a if a else b) for k,a,b in
                re.findall(r'\\v,"([^"]+)",(?:"([^"]*)"|([^\s,]+))',section[1]))

@lru_cache(maxsize=None)
def program(flavor,name):
    p=include_files(flavor)[name.lower()];commands=[]
    for number,line in enumerate(read(p).splitlines(),1):
        line=line.strip()
        if not line:continue
        m=re.fullmatch(r'\^([a-z0-9]+),(.*)',line)
        if not m:raise ValueError('Unsupported cleanup source line: '+line)
        kind='image' if re.fullmatch(r'bg\d+|ef\d+',m[1]) or m[1] in ('effect','env','textani') else m[1]
        if kind.startswith('chara'):kind='chara8e'
        if kind=='music01':kind='music'
        if re.fullmatch(r'se\d+',kind):kind='sound'
        expanded,_=expand(kind,m[2],flavor)
        props=dict(v.strip().split(':',1) for v in expanded.split(',') if ':' in v)
        commands.append(dict(name=m[1],props=props,line=number))
    return dict(source=p.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),commands=commands)

def build():
    from build_qlie_effect_assets import tjs
    data=dict(programs={},defaults={},objects={},object_names={},refresh_order={},sources={})
    for flavor in ('avg','avg2'):
        data['programs'][flavor]={n:program(flavor,n) for n in NAMES}
        data['defaults'][flavor]={kind:defaults(kind,flavor) for kind in ('format','message','image','face','camera','music','sound')
                                  if virtual_file(f'{flavor}/imoscripter_{kind}.s')}
        p=virtual_file(f'{flavor}/projectobjects.txt')
        data['objects'][flavor]={parts[1]:parts[0] for l in read(p).splitlines() if len(parts:=l.split(','))>=3}
        data['object_names'][flavor]=list(data['objects'][flavor])
        data['sources'][p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
        p=virtual_file(f'{flavor}/imoscripter_custom.s')
        section=read(p).split('@@!Imo_EventSentenceRefresh\n',1)[1].split('\n@@!',1)[0]
        data['refresh_order'][flavor]=[s.lower() for s in re.findall(r'\\sub,@@!Imo_(\w+)_Refresh(?:\s|$)',section)]
        data['sources'][p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
        for kind in data['defaults'][flavor]:
            p=virtual_file(f'{flavor}/imoscripter_{kind}.s');data['sources'][p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
        for p in data['programs'][flavor].values():data['sources'][p['source']]=p['sha256']
    data['aliases']=ALIASES
    data['scope']='two shutter-end includes only; other object rendering remains partial'
    dest=ROOT/'build/fidelity/cleanup-source.json';dest.parent.mkdir(exist_ok=True,parents=True)
    dest.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    (ROOT/'runtime/run/data/system/qlie_cleanup_data.tjs').write_text('global.QCleanupData='+tjs(data)+';\n',encoding='utf-8')
    print('Original cleanup programs:',sum(map(len,data['programs'].values())))
    return data

if __name__=='__main__':build()
