"""Publish every original scenario after bounded batch conversion and audit."""
from pathlib import Path
import hashlib,json,re
from convert_s3 import Converter,SRC,OUT,build_asset_index,build_include_index,load_flow,build_select_index,load_assets
ROOT=Path(__file__).resolve().parents[1]
def main():
 scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'));assert scope['kind']=='full-content'
 before=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf8'));accepted={k:before[k] for k in ['本編/c00_01a','本編/c00_01b','本編/c00_01c','本編/c02_01a','本編/c02_02a','本編/c02_03a']}
 c=Converter(build_asset_index(),build_include_index(),load_flow(),build_select_index(),load_assets());rows=[]
 for i,n in enumerate(scope['chapters']):
  rel=n.removeprefix('scenario/');p=SRC/rel.replace('.ks','.s');c.convert_file(p,OUT/rel);key=rel.removesuffix('.ks');units=c.reader_units.setdefault(key,[])
  if key in ('ed_movie','aftered_movie'):(OUT/rel).write_text('*MAIN\n[eval exp="global.QMedia.startRoll(global.QRoutes.endrollName)"]\n[s]\n',encoding='utf8')
  if key in accepted:assert accepted[key]==units,('Accepted reading data changed',key)
  rows.append(dict(chapter=n,units=len(units),source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),script_sha256=hashlib.sha256((OUT/rel).read_bytes()).hexdigest()))
  if i%40==0:print('Compiled',i+1,'/',len(scope['chapters']),flush=True)
 result=dict(ok=not(c.unknown or c.unresolved or c.actor_missing),chapters=rows,units=sum(x['units'] for x in rows),unknown=c.unknown,unresolved=c.unresolved,actor_missing=c.actor_missing,optional_absent_source_voices=c.optional_voice,tag_counts=c.counts,accepted_reading_data_unchanged=True)
 (ROOT/'build/full-content/compile.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
 assert result['ok'],dict(unknown=c.unknown,unresolved=c.unresolved,actor_missing=c.actor_missing)
 for n in scope['chapters']:
  c.reader_units.setdefault(n.removeprefix('scenario/').removesuffix('.ks'),[])
 (ROOT/'build/reader-units.json').write_text(json.dumps(c.reader_units,ensure_ascii=False,separators=(',',':')),encoding='utf8')
 print(json.dumps(dict(ok=True,chapters=len(rows),units=result['units'],source_absent_optional_voices=len(c.optional_voice)),ensure_ascii=False))
if __name__=='__main__':main()
