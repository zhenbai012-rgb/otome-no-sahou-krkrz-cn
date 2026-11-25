"""Compile only the newly selected original chapter batch, retaining old output."""
import hashlib,json,re
from pathlib import Path
from convert_s3 import (Converter,SRC,OUT,build_asset_index,build_include_index,
                        load_flow,build_select_index,load_assets,decode_script,scenario_lines)
ROOT=Path(__file__).resolve().parents[1]


def main():
    scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
    baseline=json.loads((ROOT/'workflow/content-baseline-0.1.25.json').read_text(encoding='utf8'))
    selected=scope['added_chapters'];assert selected and not set(selected)-set(scope['chapters'])
    old=[n for n in scope['chapters'] if n not in selected]
    sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
    before={n:sha(ROOT/'krkr'/n) for n in old}
    c=Converter(build_asset_index(),build_include_index(),load_flow(),build_select_index(),load_assets())
    units=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf8'));records=[]
    for n in selected:
        rel=n.removeprefix('scenario/');src=SRC/rel.replace('.ks','.s');dst=OUT/rel
        c.convert_file(src,dst)
        key=rel.removesuffix('.ks');units[key]=c.reader_units[key]
        original=decode_script(src.read_bytes())
        records.append(dict(chapter=n,source=src.relative_to(ROOT).as_posix(),source_sha256=sha(src),
                            script_sha256=sha(dst),units=len(units[key]),
                            voice_calls=len(re.findall(r'QReader.playVoice\(',dst.read_text(encoding='utf8'))),
                            face_calls=len(re.findall(r'^\^face,',original,re.M))))
    assert not c.unknown,dict(c.unknown)
    assert not c.missing and not c.actor_missing,(c.missing,c.actor_missing)
    assert not c.unresolved,dict(c.unresolved)
    assert before=={n:sha(ROOT/'krkr'/n) for n in old},'Approved chapters changed'
    (ROOT/'build/reader-units.json').write_text(json.dumps(units,ensure_ascii=False,separators=(',',':')),encoding='utf8')
    flow=load_flow()
    chain=[n.removeprefix('scenario/').removesuffix('.ks') for n in [old[-1],*selected,scope['end_boundary']]]
    for a,b in zip(chain,chain[1:]):assert flow[a.upper()].upper()==b.upper(),(a,b,flow.get(a.upper()))
    result=dict(ok=True,baseline_version=baseline['version'],baseline_apk_sha256=baseline['apk_sha256'],
                chapters=records,new_reading_units=sum(x['units'] for x in records),chain=chain,
                approved_chapter_hashes=before,unknown_commands=dict(c.unknown),unresolved_resources=dict(c.unresolved),actor_missing=c.actor_missing,
                known_existing_gaps='Original face portraits, effect generators and some menu flows remain partial; see per-source inventory. No approximation substituted.',
                fidelity_complete=False)
    target=ROOT/'build/fidelity/content-expansion-source.json';target.parent.mkdir(parents=True,exist_ok=True)
    target.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))

if __name__=='__main__':main()
