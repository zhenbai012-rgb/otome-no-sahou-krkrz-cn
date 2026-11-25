"""Compile the actual root/select programs; retain label fall-through and flags."""
import csv,hashlib,io,json,re
from pathlib import Path
from actor_contract import read
from convert_s3 import decode_script,scenario_lines
from qlie_expr import translate,translate_assign
from source_ui_assets import Assets,objects,values
from qlie_templates import virtual_file
from qlie_animation import parse_animation
from build_qlie_effect_assets import tjs
ROOT=Path(__file__).resolve().parents[1]
PROGRAMS=['root','rootafter','rootapril','select','selectafter','value']

def commands(text):
    # QLIE permits several commands on a line; only split outside strings.
    for line in scenario_lines(text):
        quoted=False;start=0
        if line.strip().startswith('@@@'):continue
        for i,ch in enumerate(line):
            if ch=='"':quoted=not quoted
            if ch=='\\' and not quoted and i>start:
                prefix=line[start:i].strip()
                if prefix and not line[i:].startswith('\\then'):
                    yield prefix;start=i
        tail=line[start:].strip()
        if tail:yield tail

def expression(value):
    # Native strings are literal paths, not TJS escape sequences.
    value=re.sub(r'"([^"\n]*)"',lambda m:json.dumps(m[1],ensure_ascii=False),value)
    return translate(value).replace('Q.AfterOpen','Q.Afteropen')

def parse(name):
    p=ROOT/'scenario_cn'/(name+'.s');ops=[];labels={};stack=[]
    for line in commands(decode_script(p.read_bytes())):
        if line.startswith('@@'):
            labels[line.lstrip('@').lower()]=len(ops);continue
        if not line.startswith('\\'):continue
        tag,_,rest=line[1:].partition(',');args=next(csv.reader(io.StringIO(rest),skipinitialspace=True)) if rest else []
        op=dict(tag=tag,args=args,source=line)
        if tag=='cal':
            for clause in re.split(r',(?=(?:#?\w+)(?:\[[^]]*\])?\s*=)',rest):
                m=re.match(r'([^=+\-]+?)\s*(\+\+|--|=)(.*)',clause)
                if not m:raise ValueError((name,line))
                op=dict(tag='eval',expr=expression(m[1])+m[2]+(expression(m[3]) if m[2]=='=' else ''),source=line);ops.append(op)
            continue
        if tag=='if':op['expr']=expression(re.sub(r',?\s*\\then\s*$','',rest));stack.append(('if',len(ops)))
        elif tag=='case':op['expr']=expression(rest);stack.append(('case',len(ops)))
        elif tag=='else':
            if stack[-1][0]=='if':ops[stack[-1][1]]['end']=len(ops)+1;stack[-1]=('else',len(ops))
            else:op['tag']='caseelse'
        elif tag=='end':
            kind,start=stack.pop();ops[start]['end']=len(ops)+1
            if kind=='case':
                for v in ops[start+1:]:
                    if v['tag']=='ans':v['end']=len(ops)+1
        ops.append(op)
    assert not stack,name
    return dict(labels=labels,ops=ops,source=p.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(p.read_bytes()).hexdigest())

def build():
    programs={n:parse(n) for n in PROGRAMS}
    aliases={};alias_sites=[]
    for name in ['root','rootafter','rootapril']:
        cn=list(commands(decode_script((ROOT/'scenario_cn'/(name+'.s')).read_bytes())))
        jp=list(commands(decode_script((ROOT/'scenario_merged'/(name+'.s')).read_bytes())))
        assert len(cn)==len(jp),(name,len(cn),len(jp))
        for number,(c,j) in enumerate(zip(cn,jp)):
            cs=re.findall(r'"([^"]*)"',c);js=re.findall(r'"([^"]*)"',j)
            assert len(cs)==len(js),(name,number)
            for x,y in zip(cs,js):
                if x!=y:
                    assert x not in aliases or aliases[x]==y,(x,y)
                    aliases[x]=y;alias_sites.append(dict(file=name,ordinal=number,chinese=x,original=y))
    a=Assets('qroute');ui=[];april=[]
    for src in [*objects('script/routeselect/layout.s'),*objects('script/apriltitle/layout.s')]:
        folder='script/apriltitle' if 'apriltitle' in src['source'] else 'script/routeselect'
        if not values(src,'l') or not values(src,'p'):continue
        load=values(src,'l')[-1][0];p=virtual_file(folder+'/'+load);anim=parse_animation(p.read_bytes());pos=values(src,'p')[-1]
        actions=values(src,'us');o=dict(name=src['name'],x=int(pos[0]),y=int(pos[1]),priority=int(pos[2]),alias=folder+'/'+load.lower(),replacements={},action=actions[-1][0].replace('@@!','') if actions else '',argument=actions[-1][1] if actions and len(actions[-1])>1 else '',motions={m['name']:i for i,m in enumerate(anim['motions'])},enter_time=max((k[0] for t in anim['motions'][0]['layers'] if t['enabled'] for k in t['frames'] if k[1]==4),default=0))
        for slot,file in values(src,'li'):
            bitmap=virtual_file(folder+'/'+file)
            if bitmap is not None:o['replacements'][int(slot)]=a.bitmap(bitmap)[0]
            else:a.unresolved.append(dict(source=src['source'],reference=file,retained_native_container_slot=int(slot)))
        hit=next((t['frames'][0] for t in anim['motions'][0]['layers'] if t['enabled'] and t['frames'][0][1]==6),None)
        if hit:o['hit']=dict(size=hit[36:38],anchor=hit[28:30],offset=hit[33:35])
        (april if folder.endswith("apriltitle") else ui).append(o)
    chapter_labels={}
    for p in (ROOT/'krkr/scenario').rglob('*.ks'):
        key=p.relative_to(ROOT/'krkr/scenario').with_suffix('').as_posix().lower();labels={}
        for name in re.findall(r'^\*([^\n\r|]+)',p.read_text(encoding='utf8'),re.M):
            if name.startswith('__tsuki_read_'):continue
            assert name.lower() not in labels,(key,name)
            labels[name.lower()]=name
        chapter_labels[key]=labels
    data=dict(programs=programs,chapter_labels=chapter_labels,route_select=ui,april_title=april,assets=a.records,source_missing_overrides=a.unresolved,theme_aliases=aliases,theme_keys=list(aliases),alias_sites=alias_sites,source_semantics='avg/include_route.s: FilejumpName, SelectReturn, BranchReturn, Avg_SetRouteParam')
    dest=ROOT/'runtime/run/data/system/qlie_route_data.tjs';dest.write_text('global.QRouteData='+tjs(data)+';\n',encoding='utf8')
    (ROOT/'build/full-content/routes.json').write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf8')
    print('Original route programs:',len(programs),'labels:',sum(len(p['labels']) for p in programs.values()))
    return data
if __name__=='__main__':build()
