"""Original UI call chains and captured-image ABLayer transition records.

The native fdi clock at 50b227 uses the ABData depth / requested time ratio.
It does not use the padded last empty key as the animation's duration.
"""
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import re
from actor_contract import read
from qlie_templates import virtual_file,virtual_roots
from qlie_animation import parse_animation

ROOT=Path(__file__).resolve().parents[1]
ANIME=re.compile(r'fade:anime:([^:,]+):([^,:\r\n]+)')


def identity(s):
    try:return s.encode('gbk').decode('cp932')
    except (UnicodeError,LookupError):return s


def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()


@lru_cache(maxsize=1)
def animations():
    found={};sources={};aliases={};sites=[]
    for base in virtual_roots():
        for p in sorted((base/'fade').rglob('*.b')):
            raw=p.relative_to(base/'fade').with_suffix('').as_posix()
            canonical=identity(raw).lower()
            if canonical in found:continue
            sources[p.relative_to(ROOT).as_posix()]=digest(p)
            try:
                a=parse_animation(p.read_bytes());tracks=a['motions'][0]['layers']
                problems=[]
                for t in tracks:
                    if t['channel']!=0:problems.append('non-draw channel')
                    for k in t['frames']:
                        if k[1] not in (0,4):problems.append('kind '+str(k[1]))
                        if k[1]==4 and k[9] not in (0,1):problems.append('non-capture bitmap')
                        if (k[39] or k[40] or k[41]) and canonical!='アニメーション/3dtile':problems.append('rotation')
                        if any(k[i]>=0x10000000 for i in [20,21,22,23,33,34,36,37,49]):problems.append('value bank')
                        if k[31] not in (0,1,3,4) or k[45] not in (0,1,3,4):problems.append('interpolation')
                if a['size']!=[1280,720] or a['depth']<=0:problems.append('canvas/clock')
                found[canonical]=dict(source=p.relative_to(ROOT).as_posix(),sha256=digest(p),
                    supported=not problems,unimplemented=sorted(set(problems)),animation=a)
            except ValueError as e:found[canonical]=dict(source=p.relative_to(ROOT).as_posix(),sha256=digest(p),supported=False,unimplemented=[str(e)])
            aliases[raw]=canonical;aliases[identity(raw)]=canonical;aliases[canonical]=canonical
    # Establish mixed-encoding names by the same ordinal call in paired sources.
    for cn in sorted((ROOT/'scenario_cn').rglob('*.s')):
        jp=ROOT/'scenario_merged'/cn.relative_to(ROOT/'scenario_cn')
        sources[cn.relative_to(ROOT).as_posix()]=digest(cn);sources[jp.relative_to(ROOT).as_posix()]=digest(jp)
        c=list(ANIME.finditer(read(cn)));j=list(ANIME.finditer(read(jp)))
        if len(c)!=len(j):raise ValueError('Paired anime call count differs: '+str(cn))
        for cm,jm in zip(c,j):
            if cm[1]!=jm[1]:raise ValueError('Paired anime time differs: '+str(cn))
            canonical=jm[2].strip('"').lower()
            if canonical not in found:raise ValueError('Original animation missing: '+canonical)
            alias=cm[2].strip('"');old=aliases.setdefault(alias,canonical)
            if old!=canonical:raise ValueError('Ambiguous animation identity: '+alias)
            sites.append(dict(source=cn.relative_to(ROOT).as_posix(),line=read(cn).count('\n',0,cm.start())+1,
                              japanese_source=jp.relative_to(ROOT).as_posix(),name=alias,canonical=canonical,
                              supported=found[canonical]['supported']))
    return found,aliases,sources,sites


def resolve_anime(name):
    records,aliases,_,_=animations()
    if name not in aliases:raise ValueError('Unresolved source anime transition: '+name)
    return aliases[name]


def section(text,label):
    m=re.search(r'^@@!'+re.escape(label)+r'\s*\n(.*?)(?=^@@!|\Z)',text,re.M|re.S)
    if not m:raise ValueError('Missing original section: '+label)
    return m[1]


def build():
    from build_qlie_effect_assets import tjs
    records,aliases,sources,sites=animations();flow={};calls=[]
    for mode,n in [('save','script/saveload/main_save.s'),('load','script/saveload/main_load.s'),
                   ('log','script/log/main.s'),('config','script/config/main.s')]:
        p=virtual_file(n);text=read(p);sources[p.relative_to(ROOT).as_posix()]=digest(p)
        intro=section(text,'CreateInterface' if mode in ('save','load') else 'InterfaceCreate')
        outro=section(text,'FreeInterface' if mode!='config' else 'InterfaceFree')
        def fdi(body):
            m=re.search(r'\\fdi,0,(\d+),"([^"]+)"(?:,(\d+))?',body)
            if not m:raise ValueError('Original animated fdi missing: '+n)
            return dict(time=int(m[1]),file=m[2].replace('\\','/').lower(),priority=int(m[3] or 0))
        flow[mode]=dict(enter=fdi(intro),leave=fdi(outro),
                       enter_wait=int(re.search(r'\\clk,(\d+)',intro)[1]),leave_wait=int(re.search(r'\\clk,(\d+)',outro)[1]))
        if mode in ('save','load'):
            for key,label in [('page_time','Page'),('page_step_time','PageMove')]:
                flow[mode][key]=int(re.search(r'\\fdi,0,(\d+)',section(text,label))[1])
        if mode=='config':flow[mode]['page_time']=int(re.search(r'\\fdi,0,(\d+)',section(text,'PageChange'))[1])
    p=virtual_file('script/sequence/onload.s');sources[p.relative_to(ROOT).as_posix()]=digest(p)
    load_time=int(re.search(r'\\fdi,0,(\d+)',read(p))[1]);flow['read_restore']=dict(time=load_time,file='',wait=load_time)
    p=virtual_file('script/sceneskipmenu/main.s');sources[p.relative_to(ROOT).as_posix()]=digest(p)
    flow['scene']=dict(enter_time=int(re.search(r'\\fdi,0,(\d+)',section(read(p),'SceneSkip_CreateInterface'))[1]),
                       yes_time=int(re.search(r'\\fdi,0,(\d+)',section(read(p),'SceneSkip_OnSkipFunction'))[1]),
                       yes_wait=int(re.search(r'\\clk,(\d+)',section(read(p),'SceneSkip_OnSkipFunction'))[1]),
                       no='No fdi in FreeInterface; execute the following source sentence anime')
    p=virtual_file('script/dialog/main.s');sources[p.relative_to(ROOT).as_posix()]=digest(p)
    flow['dialog']=dict(enter_wait=int(re.search(r'\\clk,(\d+)',section(read(p),'DialogWindowShow'))[1]),
                        leave_wait=int(re.search(r'\\clk,(\d+)',section(read(p),'DialogWindowHide'))[1]))
    ui={}
    for name in ['misc/fade_in.b','misc/fade_out.b']:
        p=virtual_file(name);sources[p.relative_to(ROOT).as_posix()]=digest(p);ui[name]=parse_animation(p.read_bytes())
    # Inventory every virtual script fdi site, including menus outside this APK.
    script_paths={}
    for base in virtual_roots():
        for p in (base/'script').rglob('*.s'):script_paths.setdefault(p.relative_to(base).as_posix().lower(),p)
    for n,p in sorted(script_paths.items()):
        label=''
        for line,text in enumerate(read(p).splitlines(),1):
            if text.startswith('@@!'):label=text[3:]
            if '\\fdi,' in text:
                implemented=(n in ('script/saveload/main_save.s','script/saveload/main_load.s') and label in ('Page','PageMove','CreateInterface','FreeInterface') or
                    n=='script/config/main.s' and label in ('PageChange','InterfaceCreate','InterfaceFree') or
                    n=='script/log/main.s' and label in ('InterfaceCreate','FreeInterface') or
                    n=='script/sequence/onload.s' and label=='Main' or
                    n=='script/sceneskipmenu/main.s' and label=='SceneSkip_CreateInterface')
                calls.append(dict(script=n,source=p.relative_to(ROOT).as_posix(),line=line,label=label,command=text.strip(),
                    implemented=implemented,status='implemented; native timing and pixels checked in ui fixture' if implemented else 'deferred; inventory only, not executed by new transition module'))
    data=dict(flow=flow,ui=ui,anime={k:v['animation'] for k,v in records.items() if v['supported']},
              deferred={k:v['unimplemented'] for k,v in records.items() if not v['supported']})
    dest=ROOT/'runtime/run/data/system/qlie_transition_data.tjs';dest.parent.mkdir(parents=True,exist_ok=True)
    dest.write_text('global.QTransitionData='+tjs(data)+';\n',encoding='utf-8')
    report=dict(source_inputs=sources,flow=flow,animations=records,aliases=aliases,story_sites=sites,menu_sites=calls,
                engine_clock='50b227..50b26e: ABData depth / requested time * 100%; scalar dispatch 4f0188, strength 4f43a7 * 0.01',
                gaps=['3D captured-plane rotation/value banks','nested/generator animation keys',
                    'SceneSkip Yes: Avg_Free and 100ms fade / 150ms wait',
                    'Common_Save additional 200ms refresh / 250ms wait',
                    'title, album, music, memory, route-select, suspend and exit/reset flows',
                    'generic UI motion sequences beyond dialog enable/disable; distinct hover/pressed states'],
                complete=False,android_verified=False)
    out=ROOT/'build/fidelity/ui-transition-source.json';out.parent.mkdir(parents=True,exist_ok=True)
    out.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Source transitions:',len(sites),'story sites;',len(calls),'menu sites;',sum(v['supported'] for v in records.values()),'supported capture animations')
    return data


if __name__=='__main__':build()
