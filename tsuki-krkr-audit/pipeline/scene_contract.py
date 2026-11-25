"""Source data for automatic scene fades and the full-message frame opacity."""
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import re
from actor_contract import read
from qlie_templates import virtual_file,expand
from qlie_animation import parse_animation
from qlie_abdata import read_image_members13

ROOT=Path(__file__).resolve().parents[1]

@lru_cache(maxsize=None)
def fade_events(flavor='avg'):
    p=virtual_file(flavor+'/imoscripter_fadeeventlist.txt');result={}
    for line in read(p).splitlines():
        if '=' not in line:continue
        name,value=line.split('=',1);template,priority=value.rsplit(',',1)
        params,refs=expand('sentence',template,flavor)
        result[name]=dict(priority=int(priority),params=params,template=template,
                          source=p.relative_to(ROOT).as_posix(),definitions=refs)
    return result

def image_defaults(flavor='avg'):
    p=virtual_file(flavor+'/imoscripter_image.s')
    block=re.search(r'^@@!Imo_Image_DefaultParam\n(.*?)(?=^@@!|\Z)',read(p),re.M|re.S)[1]
    return dict(re.findall(r'\\v,"([^"]+)","([^"]*)"',block))

def full_frame():
    p=virtual_file('avg/window/windowframe_full.b');raw=p.read_bytes();anim=parse_animation(raw)
    tracks=[t for t in anim['motions'][0]['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4 and t['frames'][0][9]==0]
    assert len(tracks)==1
    k=tracks[0]['frames'][0];assert k[28:30]==[50,50] and k[33:35]==[640,360] and k[36:38]==[100,100]
    member=read_image_members13(raw)[k[9]]
    assert member['name'].lower()=='*mesalpha' and member['data'].startswith(b'\x89PNG\r\n\x1a\n')
    config=virtual_file('script/config/default.txt')
    default=dict(l.split('=',1) for l in read(config).splitlines() if '=' in l)
    window_alpha=int(default['WindowAlpha']);tint_alpha=k[49]*window_alpha//255
    return dict(source=p.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(raw).hexdigest(),
                slot=member['slot'],attribute=member['name'],track_alpha=k[49],window_alpha=window_alpha,
                effective_tint_alpha=tint_alpha,config_source=config.relative_to(ROOT).as_posix(),
                config_sha256=hashlib.sha256(config.read_bytes()).hexdigest()),member['data']

def window_frame():
    from source_ui_assets import Assets,objects,values
    p=virtual_file('avg/window/windowframe_window.b');raw=p.read_bytes();a=parse_animation(raw)
    assets=Assets('message-window');parts=assets.parts(p,bank=0)
    text=next(v for v in parts if v['track']=='Text')
    layout=objects('avg/window/layout_window.s')
    name=next(o for o in layout if o['name']=='NameText')
    cursor=next(o for o in layout if o['name']=='CursorImage')
    name_pos=list(map(int,values(name,'p')[-1][:2]));name_size=list(map(int,values(name,'ts')[-1][2:]))
    return dict(source=p.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(raw).hexdigest(),bank=0,
        parts=[v for v in parts if v['track']!='Text'],body=text['offset'],textarea=[920,300],
        name=dict(position=name_pos,size=name_size,font_size=20,color=0xffffff),cursor=list(map(int,values(cursor,'p')[-1][:2])),
        source_layout=name['source'],design_source='avg/imoscripter_custom.s:Imo_Interface_Design',
        template_source='avg/imoscripter_template_message.txt:$window01')

def build():
    from build_qlie_effect_assets import tjs
    frame,_=full_frame()
    data=dict(fade_events={f:fade_events(f) for f in ('avg','avg2')},
              image_defaults={f:image_defaults(f) for f in ('avg','avg2')},full_frame=frame,window_frame=window_frame())
    paths=['avg/imoscripter_custom.s','avg/imoscripter_sentence.s','avg/imoscripter_image.s',
           'avg/imoscripter_fadeeventlist.txt','avg/imoscripter_template_sentence.txt',
           'avg2/imoscripter_fadeeventlist.txt','avg2/imoscripter_template_sentence.txt']
    data['sources']={n:dict(source=(p:=virtual_file(n)).relative_to(ROOT).as_posix(),
                           sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for n in paths}
    (ROOT/'build/scene-contract.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    (ROOT/'runtime/run/data/system/qlie_scene_data.tjs').write_text('global.QSceneData='+tjs(data)+';\n',encoding='utf-8')
    print('Original auto fades and full-frame opacity:',frame['track_alpha'],frame['window_alpha'],frame['effective_tint_alpha'])

if __name__=='__main__':build()
