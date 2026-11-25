"""Compile the remaining original content into a bounded review directory first."""
from collections import Counter
import hashlib,json,re
from pathlib import Path
import convert_s3 as c3
ROOT=Path(__file__).resolve().parents[1];DEST=ROOT/'build/full-content'
def main():
 DEST.mkdir(exist_ok=True);c3.OUT=DEST/'compiled';c=c3.Converter(c3.build_asset_index(),c3.build_include_index(),c3.load_flow(),c3.build_select_index(),c3.load_assets())
 reports=[];passthrough=Counter();samples={}
 for p in sorted(c3.SRC.rglob('*.s')):
  rel=p.relative_to(c3.SRC).with_suffix('.ks');out=c3.OUT/rel;c.convert_file(p,out);text=out.read_text(encoding='utf8')
  for line in text.splitlines():
   if line.startswith(('[qlie ','[qop ')):
    key=re.sub(r' (?:arg|raw)=.*','',line).removesuffix(']');passthrough[key]+=1;samples.setdefault(key,dict(script=rel.as_posix(),line=line))
  reports.append(dict(script=rel.as_posix(),source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),units=len(c.reader_units.get(rel.with_suffix('').as_posix(),[]))))
 result=dict(scripts=reports,units=sum(v['units'] for v in reports),counts=dict(c.counts),unknown=dict(c.unknown),unresolved=dict(c.unresolved),missing=c.missing,actor_missing=c.actor_missing,passthrough=dict(passthrough),passthrough_samples=samples)
 (DEST/'audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8');(DEST/'reader-units.json').write_text(json.dumps(c.reader_units,ensure_ascii=False,separators=(',',':')),encoding='utf8')
 print(json.dumps(dict(scripts=len(reports),units=result['units'],unknown=result['unknown'],unresolved=result['unresolved'],actor_missing=len(c.actor_missing),passthrough=result['passthrough']),ensure_ascii=False,indent=2))
if __name__=='__main__':main()
