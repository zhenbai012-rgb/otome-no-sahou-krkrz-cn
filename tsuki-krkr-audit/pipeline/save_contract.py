"""Read save operations from the Chinese virtual script and original ABMP."""
import hashlib
import json
from pathlib import Path
import re
from actor_contract import read
from qlie_templates import virtual_file
from qlie_animation import parse_animation

ROOT=Path(__file__).resolve().parents[1]


def build():
    names=['script/saveload/common.s','script/saveload/main_save.s','script/saveload/main_load.s','script/saveload/cation.b','script/sequence/onload.s']
    paths={n:virtual_file(n) for n in names}
    common=read(paths[names[0]])
    # Extract between declarations, preserving @@! references inside commands.
    def section(label):
        m=re.search(r'^@@!'+label+r'\s*\n(.*?)(?=^@@!|\Z)',common,re.M|re.S)
        assert m,label
        return m[1]
    prompts={}
    for operation,label in [('overwrite','Common_Save'),('delete','Common_Delete'),('load','Common_Load')]:
        prompts[operation]=re.search(r'\\sub,@@!DialogShowAnswer,,"([^"]+)"',section(label))[1]
    prompts['copy_overwrite']=re.search(r'\\sub,@@!DialogShowAnswer,,"([^"]+)"',section('Common_Copy'))[1]
    prompts['copied']=re.search(r'\\sub,@@!DialogShowMessage,,"([^"]+)",(\d+)',section('Common_Copy'))[1]
    copy_notice_ms=int(re.search(r'\\sub,@@!DialogShowMessage,,"([^"]+)",(\d+)',section('Common_Copy'))[2])
    assert '\\cp,f1,f2' in section('Common_Copy') and '\\d,f' in section('Common_Delete')
    assert 'ResultInt[0]==1' in section('Common_Save')
    captions=[m['name'] for m in parse_animation(paths[names[3]].read_bytes())['motions']]
    assert captions==['save','load','delete','copysrc','copydest'],captions
    page_keys={}
    for mode,n in [('save',names[1]),('load',names[2])]:
        source=read(paths[n])
        key=re.search(r'\\svar,int,#(\w+PageIndex)',source)[1]
        assert f'#{key}=ResultBtnInt[0]' in source and f'#{key} % PageCount' in source
        page_keys[mode]=key
    onload=read(paths[names[4]])
    assert '\\thrd,0' in onload and '\\fdi,0,500' in onload
    data=dict(prompts=prompts,copy_notice_ms=copy_notice_ms,captions=captions,page_keys=page_keys)
    report=dict(data=data,source_inputs={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths.values()},
                native_storage='Android pinned core Storages.copyFile/deleteFile; desktop tests have an isolated Win32 adapter',
                save_closes_on_success=True,confirm_only_existing_save=True,empty_locked_in_load_delete_copy_source=True,
                copied_bookmark_date_preserved=True,independent_persistent_pages=True,
                original_load_chain='Common_Load -> native dat.l -> sequence/OnLoad.s -> thrd,0',
                original_load_fade_ms=500,load_fade_ported=False,complete=False)
    out=ROOT/'build/fidelity/save-operation-source.json';out.parent.mkdir(parents=True,exist_ok=True)
    out.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    return data
