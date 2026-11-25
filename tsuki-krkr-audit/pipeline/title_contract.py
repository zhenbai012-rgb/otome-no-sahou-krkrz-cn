"""Original title layout, bitmaps, script timings and menu destinations."""
import hashlib,json,re
from pathlib import Path
from actor_contract import read
from source_ui_assets import Assets,objects,values
from qlie_templates import virtual_file
from build_qlie_effect_assets import tjs
ROOT=Path(__file__).resolve().parents[1]

def build():
    assets=Assets('qtitle');buttons=[];arts=[]
    for src in objects('script/title/layout.s'):
        if src['name']=='Back':continue
        if values(src,'us'):
            pos=values(src,'p')[-1];path=assets.path('script/title','Button.b');overrides={}
            for v in values(src,'li'):
                try:overrides[int(v[0])]=assets.path('script/title',v[1])
                except FileNotFoundError:assets.unresolved.append(dict(object=src['name'],reference=v[1],retained_native_container_slot=int(v[0])))
            o=dict(name=src['name'],x=int(pos[0]),y=int(pos[1]),priority=int(pos[2]),action=values(src,'us')[-1][0].replace('@@!',''),argument='',
                   parts=assets.parts(path,overrides,motion='*OffMouse'),selected=[],sounds={'0':'sys_onmouse.wav','1':'sys_onclick.wav'})
            o['replacements']={i:assets.bitmap(p)[0] for i,p in overrides.items()}
            buttons.append(o)
        elif src['name']=='NewImage':
            pos=values(src,'p')[-1];arts.append(dict(name=src['name'],x=int(pos[0]),y=int(pos[1]),priority=int(pos[2])))
    main=read(virtual_file('script/title/main.s'))
    section=lambda label:re.search(r'^@@!'+label+r'\s*\n(.*?)(?=^@@!|\Z)',main,re.M|re.S)[1]
    first=section('Main');show=section('ShowButton');start=section('Start')
    logo=read(virtual_file('script/logo/main.s'))
    index=json.loads((ROOT/'asset_index.json').read_text(encoding='utf-8'))
    music=index['music']['bgm50']
    from convert_s3 import resolve
    logo_voices=[resolve(index,'voice',n+'_SP01')[0] for n in ['LUN','MIN','UFJ','MIZ']]
    data=dict(buttons=buttons,arts=arts,music=music,
              intro_wait=int(re.search(r'\\clk,(\d+)',first)[1]),
              intro_fade=int(re.search(r'\\fdi,0,(\d+)',first)[1]),
              button_step=int(re.search(r'\\clk,(\d+)',show)[1]),
              start_fade=int(re.search(r'\\fdi,0,(\d+)',start)[1]),
              start_wait=int(re.search(r'\\clk,(\d+)',start)[1]),
              new_visit_limit=int(re.search(r'#TitleNewImageCount<(\d+)',show)[1]),
              continue_question=re.search(r'\\sub,@@!DialogShowAnswer,,"([^"]+)"',read(virtual_file('script/saveload/main_continue.s')))[1],
              no_save=re.search(r'\\sub,@@!DialogShowMessage,,"([^"]+)"',read(virtual_file('script/saveload/main_continue.s')))[1],
              reset_question=re.search(r'\\sub,@@!DialogShowAnswer,,"([^"]+)"',read(virtual_file('script/reset/main.s')))[1],
              quit_question=re.search(r'\\sub,@@!DialogShowAnswer,,"([^"]+)"',read(virtual_file('script/quit/main.s')))[1],
              source_assets=assets.sources,missing_overrides=assets.unresolved,logo_duration=int(re.search(r'\\clk,(\d+)-',logo)[1]),
              logo_voice_at=int(re.search(r'\\clk,(\d+)\s*\n',logo)[1]),logo_voices=logo_voices,
              mouse_smoothing=int(re.search(r'xx=\(xx\*(\d+)\+ResultInt',main)[1]),new_delay=int(re.search(r'\\clk,(\d+)\s*\n\s*\\if,#TitleNewImageCount',show)[1]))
    from qlie_animation import parse_animation
    button_animation=parse_animation(virtual_file('script/title/button.b').read_bytes())
    enable=next(m for m in button_animation['motions'] if m['name']=='*Enable')
    data['button_enter_time']=max(k[0] for t in enable['layers'] if t['enabled'] for k in t['frames'] if k[1]==4)
    memo=parse_animation(virtual_file('script/title/back.b').read_bytes())['memo']
    data['mouse_value_scale']=float(re.search(r'\*value\[0\]=[^,]+,[^,]+,([^\s]+)',memo)[1])
    refs=['script/title/main.s','script/title/layout.s','script/logo/main.s','script/reset/main.s','script/quit/main.s','script/saveload/main_continue.s','script/sequence/onreset.s','script/sequence/onquit.s']
    data['sources']={r:dict(source=(p:=virtual_file(r)).relative_to(ROOT).as_posix(),sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for r in refs}
    (ROOT/'runtime/run/data/system/qlie_title_data.tjs').write_text('global.QTitleData='+tjs(data)+';\n',encoding='utf-8')
    (ROOT/'build/fidelity/title-source.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Original title buttons:',len(buttons));return data

if __name__=='__main__':build()
