"""Read save/load placement, text cells and draw anchors from original data."""
import hashlib
import json
import re
from pathlib import Path
from actor_contract import read
from qlie_animation import parse_animation
from qlie_templates import virtual_file
from source_ui_assets import objects, values

ROOT=Path(__file__).resolve().parents[1]


def build():
    sources={}
    def source(name):
        p=virtual_file('script/saveload/'+name)
        sources[p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
        return p
    def key(name, motion, track=None):
        a=parse_animation(source(name).read_bytes())
        m=next(m for m in a['motions'] if m['name']==motion)
        return next(k for t in m['layers'] if t['enabled'] and t['channel']==0 and (track is None or t['name']==track)
                    for k in t['frames'] if k[1]==4)
    result={}
    for mode in ('save','load'):
        source('layout_'+mode+'.s')
        os={o['name']:o for o in objects('script/saveload/layout_'+mode+'.s')}
        pos=lambda name:list(map(int,values(os[name],'p')[-1][:2]))
        result[mode]=dict(slots=[pos('DataButton[%d]'%i) for i in range(10)],
                          pages=[pos('PageButton[%d]'%i) for i in range(10)],
                          previous=pos('PageButton[12]'),next=pos('PageButton[13]'),caption=pos('Caption'))
    page=key('button_page.b','*OffMouse')
    result['page_anchor']=page[28:30]
    result['page_offset']=page[33:35]
    slot=key('save_data.b','*OffMouse','*rep,0,2')
    text=key('save_data.b','*OffMouse','*rep,0,3')
    result['thumbnail_offset']=slot[33:35]
    result['text_offset']=text[33:35]
    result['caption_offsets']={mode:key('cation.b',mode)[33:35] for mode in ('save','load','delete','copysrc','copydest')}
    common=read(source('common.s'))
    assert '[f,7][pi,0,7][s,16,16][c,$FFFFFFFF]' in common
    assert '[i,60]' in common and '[s,11,16]' in common
    config=Path('D:/Game/近月少女的礼仪/近月少女的礼仪/GameData/System/config.txt')
    defaults=dict(line.split('=',1) for line in read(config).splitlines() if '=' in line and not line.startswith('//'))
    sources[str(config)]=hashlib.sha256(config.read_bytes()).hexdigest()
    result['text']=dict(size=16,pitch=[0,7],indent=60,narrow_width=11,color=0xffffff,
                        style=int(defaults['Font[7].Style']),antialias=int(defaults['Font[7].AA']),
                        style_color=int(defaults['Font[7].StyleColor'].replace('$','0x'),0))
    assert result['text']['style']==1 # Original F7 is bold only, without outline.
    out=ROOT/'build/fidelity/save-visual-source.json';out.parent.mkdir(parents=True,exist_ok=True)
    out.write_text(json.dumps(dict(data=result,source_inputs=sources),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    return result
