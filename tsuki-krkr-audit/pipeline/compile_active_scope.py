"""Refresh generated tags in active chapters, requiring unchanged reading data."""
import json
from pathlib import Path
from convert_s3 import Converter,SRC,OUT,build_asset_index,build_include_index,load_flow,build_select_index,load_assets
ROOT=Path(__file__).resolve().parents[1]

def main():
    scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
    original=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf8'))
    c=Converter(build_asset_index(),build_include_index(),load_flow(),build_select_index(),load_assets())
    for n in scope['chapters']:
        relative=n.removeprefix('scenario/');c.convert_file(SRC/relative.replace('.ks','.s'),OUT/relative)
        key=relative.removesuffix('.ks');before=original[key];after=c.reader_units[key]
        assert len(before)==len(after),n
        for old,new in zip(before,after):
            assert {k:v for k,v in old.items() if k!='display'}=={k:v for k,v in new.items() if k!='display'},(n,old,new)
            assert old['mode']=='window' or old['display']==new['display'],n
        original[key]=after
    assert not c.unknown and not c.missing and not c.unresolved and not c.actor_missing
    (ROOT/'build/reader-units.json').write_text(json.dumps(original,ensure_ascii=False,separators=(',',':')),encoding='utf8')
    print(json.dumps(dict(ok=True,chapters=scope['chapters'],story_text_and_pagination_unchanged=True),ensure_ascii=False))

if __name__=='__main__':main()
