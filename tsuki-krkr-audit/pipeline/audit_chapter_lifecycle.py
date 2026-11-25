"""Audit the source-derived chapter header/footer lifecycle.

This is the PC-version evidence pass: it reads the original Chinese scenario
and AVG/AVG2 header/footer data, then checks that every generated chapter has
the corresponding QChapter call at the same logical position.
"""
import json,re
from pathlib import Path

from convert_s3 import SRC, OUT, decode_script, scenario_lines
from actor_contract import read
from qlie_templates import virtual_file

ROOT=Path(__file__).resolve().parents[1]
REPORT=ROOT/'build/full-content/chapter-lifecycle-audit.json'
INCLUDE=re.compile(r'^\s*@@@\s*(.+?)\s*$')
SUBCALL=re.compile(r'^\s*\\sub\s*,\s*@@!(Avg_Create|Avg_Free)\b',re.I)
CHARA=re.compile(r'^\s*\^chara(\d+)\s*,(.*)$')
FACE=re.compile(r'^\s*\^face\s*,(.*)$')


def defaults():
    return dict(file0='none',file1='none',file2='none',file3='none',file4='none',
                file5='none',file6='none',show='true',hide='false',base='none',id='none')


def apply_chara(state, number, body):
    slot=state.setdefault(int(number),defaults())
    for part in body.split(','):
        if ':' not in part:
            continue
        key,value=part.split(':',1)
        key=key.strip();value=value.strip()
        if key=='align':
            continue
        slot[key]=value
    # Native 01SubFile permanently clears all fields after the first none.
    for i in range(7):
        if slot.get('file%d'%i,'none').lower()=='none':
            for j in range(i,7):
                slot['file%d'%j]='none'
            break


def actor_tuple(slot):
    parts=[]
    for i in range(7):
        value=slot.get('file%d'%i,'none')
        if value.lower()=='none':
            break
        parts.append(value)
    return ''.join(parts)


def parse_states(path, stop_contains=None):
    text=decode_script(path.read_bytes())
    states={}
    faces=[]
    lines=scenario_lines(text)
    for number,line in enumerate(lines,1):
        stripped=line.strip()
        if stop_contains is not None and stop_contains in line:
            return states,faces,number
        inc=INCLUDE.match(stripped)
        if inc and inc.group(1).replace('\\','/').lower().endswith('allset') or re.match(r'^\^include\s*,\s*allset\b',stripped,re.I):
            # include/allset sets every project Chara8e slot to show:true with
            # no file. It does not introduce a file tuple.
            for slot in range(1,8):
                st=states.setdefault(slot,defaults())
                st['show']='true';st['hide']='false'
            continue
        m=CHARA.match(line)
        if m:
            apply_chara(states,m.group(1),m.group(2))
            continue
        m=FACE.match(line)
        if m:
            faces.append(dict(line=number,params=m.group(1).strip()))
    return states,faces,None


def source_header_footer(path):
    text=decode_script(path.read_bytes())
    headers=footers=creates=frees=0
    for line in scenario_lines(text):
        inc=INCLUDE.match(line)
        if inc:
            base=inc.group(1).replace('\\','/').rsplit('/',1)[-1].lower()
            headers+=base=='header.s'
            footers+=base=='footer.s'
        m=SUBCALL.match(line)
        if m:
            creates+=m.group(1).lower()=='avg_create'
            frees+=m.group(1).lower()=='avg_free'
    return headers,footers,creates,frees


def main():
    scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
    rows=[];totals=dict(headers=0,footers=0,creates=0,frees=0,enter=0,leave=0)
    for entry in scope['chapters']:
        rel=entry.removeprefix('scenario/')
        source=SRC/rel.replace('.ks','.s')
        generated=OUT/rel
        headers,footers,creates,frees=source_header_footer(source)
        text=generated.read_text(encoding='utf8').splitlines()
        enter=sum('global.QChapter.enter(' in line for line in text)
        leave=sum('global.QChapter.leave(' in line for line in text)
        assert enter==headers+creates,(rel,enter,headers,creates)
        assert leave==footers+frees,(rel,leave,footers,frees)
        assert not any('engine include skipped: AVG/header.s' in line or
                       'engine include skipped: AVG2/header.s' in line or
                       'engine include skipped: AVG/footer.s' in line or
                       'engine include skipped: AVG2/footer.s' in line for line in text),rel
        if headers:
            main=next(i for i,line in enumerate(text) if line.strip()=='*MAIN')
            assert 'global.QChapter.enter(' in text[main+1],(rel,'enter position')
        rows.append(dict(chapter=entry,headers=headers,footers=footers,
                         explicit_creates=creates,explicit_frees=frees,
                         enter_calls=enter,leave_calls=leave))
        totals['headers']+=headers;totals['footers']+=footers
        totals['creates']+=creates;totals['frees']+=frees
        totals['enter']+=enter;totals['leave']+=leave

    c0202=SRC/'本編/c02_02a.s'
    states,faces,_=parse_states(c0202)
    asahi=states[2]
    assert asahi['file0']=='朝日/' and asahi['file5']=='05',asahi
    assert asahi['show']=='false' and asahi['hide']=='false',asahi

    c0203=SRC/'本編/c02_03a.s'
    states,faces,at_cg=parse_states(c0203,stop_contains='^bg01,file:ev/LUN01B')
    # Original header/footer deletes and recreates the Chara8e objects. The
    # allset only sets show:true; it must not inherit c02_02a's slot 2 file.
    assert states[1]['file0']=='none',states[1]
    assert states[3]['file0']=='none',states[3]
    luna_slots=[slot for slot,st in states.items() if 'ルナ' in actor_tuple(st)]
    assert not luna_slots,luna_slots
    assert not any('file:' in f['params'] for f in faces if f['line']>1000),faces

    settings=read(virtual_file('avg/setting.txt'))+read(virtual_file('avg/projectsetting.txt'))
    assert 'FaceDefaultFile' not in settings
    repid=read(virtual_file('avg/imoscripter_face_repid.txt'))
    repfile=read(virtual_file('avg/imoscripter_face_repfile.txt'))
    assert '桜小路ルナ=ルナ' in repid and '小倉朝日=朝日' in repid
    assert '_S_=_F_' in repfile and '_M_=_F_' in repfile and '_L_=_F_' in repfile

    # The quoted line is reader unit 86. It must not carry a hide command added
    # by the converter; the lifecycle boundary is the only reset.
    generated=(OUT/'本編/c02_03a.ks').read_text(encoding='utf8')
    quote='「八千代，我还是觉得她就可以了，你怎么看？」'
    assert quote in generated
    quote_at=generated.index(quote)
    assert 'QActors.update(2' not in generated[quote_at-4000:quote_at], 'hide patch near quote'

    result=dict(ok=True,scope_chapters=len(rows),totals=totals,
                c02_02a_slot2=asahi,c02_03a_before_cg=dict(slot1=states[1],slot2=states[2],slot3=states[3]),
                c02_03a_luna_actor_slots=luna_slots,
                c02_03a_explicit_faces_before_cg=faces,
                face_default_file_present=False,
                face_chain=dict(repid=repid.strip().splitlines(),repfile=repfile.strip().splitlines(),
                                expected_at_c02_03a_86='hidden: no Luna Chara/Chara8e file, no explicit face, no FaceDefaultFile'),
                source='scenario_cn + extracted data7/data12 AVG/AVG2 header/footer and face tables',
                chapters=rows)
    REPORT.parent.mkdir(parents=True,exist_ok=True)
    REPORT.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(json.dumps(dict(ok=True,chapters=len(rows),totals=totals,
                          c02_02a_slot2=asahi['file0']+asahi['file5'],
                          c02_03a_luna_slots=luna_slots,
                          expected_face_86='hidden'),ensure_ascii=False))


if __name__=='__main__':
    main()