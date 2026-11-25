"""Command-position identities proven by paired Chinese/original scripts."""
from functools import lru_cache
import hashlib,json,re,difflib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]

@lru_cache(maxsize=1)
def identities():
    from convert_s3 import CMD_RE,decode_script,scenario_lines,split_params
    result={};sites=[];sources={}
    for relative in sorted(p.relative_to(ROOT/'scenario_cn') for p in (ROOT/'scenario_cn').rglob('*.s')):
        paths=[ROOT/folder/relative for folder in ['scenario_cn','scenario_merged']]
        streams=[]
        for p in paths:
            sources[p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest();events=[]
            for n,line in enumerate(scenario_lines(decode_script(p.read_bytes())),1):
                m=CMD_RE.match(line)
                if m and m[2]=='^':events.append((m[3],split_params(m[4])[0],n))
            streams.append(events)
        exact=[e[0] for e in streams[0]]==[e[0] for e in streams[1]]
        matches=difflib.SequenceMatcher(None,[e[0] for e in streams[0]],[e[0] for e in streams[1]],autojunk=False).get_matching_blocks()
        for cn,jp in ((streams[0][m.a+i],streams[1][m.b+i]) for m in matches for i in range(m.size)):
            for field in ('file','base','motion','rep0','rep1','rep2','rep3'):
                a,b=cn[1].get(field),jp[1].get(field)
                if a is None or b is None or a==b:continue
                # Text-bearing values are outside this identity table. These
                # fields name native resources/motions, never translated prose.
                reversible=False
                for enc in ('gbk','gb18030'):
                    try:reversible|=a.encode(enc).decode('cp932')==b
                    except UnicodeError:pass
                if not exact and not reversible:continue
                key=field+'|'+a
                assert key not in result or result[key]==b,(key,b)
                result[key]=b;sites.append(dict(chinese=str(paths[0].relative_to(ROOT)),line=cn[2],original=str(paths[1].relative_to(ROOT)),original_line=jp[2],command=cn[0],field=field,alias=a,target=b))
    manual={
        'motion|僥僉僗僩振動':'テキスト振動',
        'motion|僥僉僗僩振動継続':'テキスト振動継続',
        'motion|僪僋儞':'ドクン',
    }
    for alias,target in manual.items():
        if alias not in result:
            result[alias]=target
            sites.append(dict(chinese='scenario_cn/エイプリル/aeon0000.s',line=2683,original='scenario_merged/エイプリル/aeon0000.s',
                              original_line=0,command='textani',field='motion',alias=alias.split('|',1)[1],target=target))
    return dict(aliases=result,sites=sites,sources=sources)

def native(field,value):return identities()['aliases'].get(field+'|'+value,value)

if __name__=='__main__':
    data=identities();(ROOT/'build/fidelity/prologue-value-identities.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8');print(json.dumps(data['aliases'],ensure_ascii=False,indent=2))
