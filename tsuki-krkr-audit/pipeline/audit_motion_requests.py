"""Report explicit effect/textani motion names absent from their containers."""
import json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
data=json.loads((ROOT/'build/fidelity/abmp-source.json').read_text(encoding='utf8'))
aliases=data['aliases'];bundles=data['bundles']

def motions(key):
    b=bundles.get(key)
    return {m['name'] for m in b['motions']} if b else set()

rows=[];effects=0;actors=0
for p in sorted((ROOT/'krkr/scenario').rglob('*.ks')):
    text=p.read_text(encoding='utf8')
    for n,line in enumerate(text.splitlines(),1):
        m=re.search(r'effectUpdate\(%\[(.*?)\],"([^"]*)"\)',line)
        if m:
            effects+=1;props=dict(re.findall(r'"([^"]+)"\s*=>\s*"([^"]*)"',m.group(1)))
            motion=props.get('motion','def');file=props.get('file','effect/TextAnimation' if m.group(2)=='textani' else '')
            if motion in ('def','0','') or not file:continue
            key=aliases.get(file)
            if key is None:rows.append((str(p.relative_to(ROOT)),n,file,motion,'no-container'));continue
            if motion not in motions(key):rows.append((str(p.relative_to(ROOT)),n,file,motion,'missing-motion'))
        if 'QActors.update' in line:actors+=1
out=ROOT/'build/fidelity/effect-motion-audit.json'
out.parent.mkdir(parents=True,exist_ok=True)
out.write_text(json.dumps(dict(effect_requests=effects,actor_requests=actors,missing=rows),ensure_ascii=False,indent=2),encoding='utf8')
print('effects',effects,'actors',actors,'missing',len(rows))
for r in rows:print(*r,sep=' | ')