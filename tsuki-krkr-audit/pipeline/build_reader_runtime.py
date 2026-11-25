"""Source-driven Log layout, confirmations, voice table and reader settings."""
import hashlib
import json
import re
from pathlib import Path
from actor_contract import read
from qlie_templates import virtual_file
from build_qlie_effect_assets import tjs
from source_ui_assets import Assets,objects,values
from qlie_animation import parse_animation
from qlie_abdata import read_image_members13

ROOT=Path(__file__).resolve().parents[1]

def build():
    assets=Assets('qreader');data={}
    for name,path in [('log','script/log/layout.s'),('dialog','script/dialog/layout_yesno.s'),('dialog_message','script/dialog/layout_message.s')]:
        data[name]=[o for src in objects(path) if (o:=assets.object(src,path.rsplit('/',1)[0])) is not None]
    dialog_source=read(virtual_file('script/dialog/main.s'))
    show=re.search(r'^@@!DialogWindowShow\s*\n(.*?)(?=^@@!|\Z)',dialog_source,re.M|re.S)[1]
    data['dialog_show_wait']=int(re.search(r'\\clk,(\d+)',show)[1])
    def table(name):return dict(l.split('=',1) for l in read(virtual_file(name)).splitlines() if '=' in l)
    data['voice_names']=list(table('script/config/table_name.txt').values())
    data['voice_prefix']=table('misc/voicefiletonametable.txt')
    data['voice_prefix_keys']=sorted(data['voice_prefix'],key=len,reverse=True)
    data['log_voice_icons']=[]
    data['log_voice_selected']=[]
    p=assets.path('script/log','button_play.b')
    for bank in range(24):
        data['log_voice_icons'].append(assets.parts(p,bank=bank))
        data['log_voice_selected'].append(assets.parts(p,motion='*OnMouse',bank=bank))
    data['log_voice_index']=table('script/log/charatable.txt')
    data['log_voice_keys']=sorted(data['log_voice_index'],key=len,reverse=True)
    tests=table('script/config/table_testvoice.txt')
    index=json.loads((ROOT/'asset_index.json').read_text(encoding='utf-8'))
    data['voice_tests']={k:index['voice'].get(v.lower(),'') for k,v in tests.items()}
    data['initial_voice_enabled']=['ルナ','湊','ユルシュール','瑞穂','遊星','その他','衣遠']
    data['log_limit']=100;data['log_display_count']=4
    # TImageScrollBar at 0x50d544/0x50d6d4 in the original engine centers the
    # declared thumb canvas and moves its center between the half-height ends.
    # Its interpolation helper 0x4a2cd4 uses exponent 1 + 1.4 * 2.
    data['log_scroll_easing_power']=3.8
    messages=[o for o in data['log'] if o['name'].startswith('Message[')]
    ys=sorted(o['y'] for o in messages);steps=sorted(b-a for a,b in zip(ys,ys[1:]))
    row_step=steps[len(steps)//2];scroll=next(o for o in data['log'] if o['name']=='ScrollBar')
    left=min(o['x'] for o in messages)
    # Mobile adaptation uses the original text area and row spacing; portrait
    # voice buttons, arrows and the scrollbar remain separate native controls.
    data['log_touch']=dict(x=left,y=ys[0],width=scroll['x']-left,height=ys[-1]+row_step-ys[0],row_step=row_step,slop=12)
    data['choice']={}
    for flavor in ['avg','avg2']:
        folder=flavor+'/select';p=virtual_file(folder+'/selectbutton.b')
        a=parse_animation(p.read_bytes());members=read_image_members13(p.read_bytes())
        text_slot=next(m['slot'] for m in members if m['name']=='*MesSurface')
        motion=a['motions'][0]
        text_track=next(t for t in motion['layers'] if t['enabled'] and t['frames'][0][9]==text_slot)
        hit=next(t['frames'][0] for t in motion['layers'] if t['enabled'] and t['frames'][0][1]==6)
        layouts=objects(folder+'/layout_select.s')
        proto=next(o for o in layouts if o['name']=='SelectButton[0]')
        from source_ui_assets import values
        fmt=values(proto,'o')[0][0];area=values(proto,'ts')[0]
        states={}
        custom_select=read(virtual_file(flavor+'/avgsystem_custom.s'))
        step=int(re.search(r'yy\+i\*(\d+)',custom_select)[1])
        reserved=int(re.search(r'cy=\(ResultInt\[1\]-(\d+)\)/2',custom_select)[1])
        for state,mname in [('normal',None),('hover','*OnMouse'),('pressed','*OnMouseDown')]:
            states[state]=[[part for part in assets.parts(p,motion=mname,bank=bank) if part.get('slot')!=text_slot] for bank in [0,1]]
        data['choice'][flavor]=dict(states=states,hit_size=hit[36:38],hit_anchor=hit[28:30],hit_offset=hit[33:35],
            text_offset=text_track['frames'][0][33:35],text_anchor=text_track['frames'][0][28:30],
            text_size=list(map(int,area[2:4])),font_size=int(re.search(r'\[s,(\d+),',fmt)[1]),
            text_color=int(re.search(r'\[c,\$([0-9A-Fa-f]+)',fmt)[1],16)&0xffffff,
            step=step,center_x=1280/2,center_y=(720-reserved)/2,source=p.relative_to(ROOT).as_posix(),
            hover_animation_complete=False)
    data['scene_menu']=[]
    data['scene_text']={}
    font_config=Path('D:/Game/近月少女的礼仪/近月少女的礼仪/GameData/System/config.txt')
    initial=dict(l.split('=',1) for l in read(font_config).splitlines() if '=' in l and not l.startswith('//'))
    data['scene_menu_font']=dict(font_slot=0,style=int(initial['Font[0].Style']),antialias=int(initial['Font[0].AA']),
        style_color=int(initial['Font[0].StyleColor'].replace('$','0x'),0),pitch=[0,8],first_line_leading=0,
        settings_source='script/config/main.s',initial_source=str(font_config),initial_sha256=hashlib.sha256(font_config.read_bytes()).hexdigest(),
        reset_default_source='script/config/default.txt',
        style_bits=dict(bold=1,shadow=2,outline=4,wide_outline=8),shadow_offset=[3,3],shadow_alpha=102)
    scene_main=read(virtual_file('script/sceneskipmenu/main.s'))
    for src in objects('script/sceneskipmenu/layout.s'):
        if src['name'] in ['SkipMenu_BG','SkipMenu_TempIcon']:continue
        o=assets.object(src,'script/sceneskipmenu')
        if o:data['scene_menu'].append(o)
        if values(src,'ts'):
            area=list(map(int,values(src,'ts')[-1]))
            fmt=values(src,'o')[-1][0]
            size=int(re.search(r'\[s,(\d+),',fmt)[1])
            refresh=re.search(r'\\scp,'+re.escape(src['name'])+r'\s*\n(.*?)(?=\n\s*\\(?:scp|var|sub),|\Z)',scene_main,re.S)
            centered='[pc,' in (refresh[1] if refresh else fmt)
            data['scene_text'][src['name']]=dict(area=area,font_size=size,align='center' if centered else 'left',
                source=src['source'],line=src['line'],refresh_source='script/sceneskipmenu/main.s')
    message_source=virtual_file('avg/imoscripter_message.s')
    default_block=re.search(r'^@@!Imo_Message_DefaultParam\n(.*?)(?=^@@!|\Z)',read(message_source),re.M|re.S)[1]
    data['message_initial_show']=re.search(r'\\v,"show","([^"]+)"',default_block)[1]=='true'
    data['message_visibility_source']=dict(source=message_source.relative_to(ROOT).as_posix(),
        sha256=hashlib.sha256(message_source.read_bytes()).hexdigest(),default_handler='Imo_Message_DefaultParam',
        text_handler='Imo_Message_Refresh_Before')
    data['scenes']={}
    from convert_s3 import SRC,decode_script,scenario_lines,split_params,resolve
    for path in sorted(SRC.rglob('*.s')):
        lines=scenario_lines(decode_script(path.read_bytes()))
        title=[v.strip('"') for v in next((split_params(l.split(',',1)[1])[2] for l in lines if l.startswith('^savescene,')),[])]
        menu=next((l for l in lines if l.strip().startswith('\\sub,@@!SceneSkipMenu,')),None)
        if menu:
            args=[v.strip('"') for v in split_params(menu.split('@@!SceneSkipMenu,',1)[1])[2]]
            bg=next((v for v in args if v.lower().startswith('bg/')),'')
            storage,found=resolve(index,'img',bg) if bg else ('',False)
            summary=[];collect=False
            for line in lines:
                if '__SSText' in line and '\\gvar' in line:collect=True
                if '\\sub,@@!SceneSkipjudge' in line:break
                if collect and (match:=re.match(r'\s*\\a,(.*)',line)):
                    parts=split_params(match[1])[2]
                    summary.extend(v.strip('"').replace('[n]','[r]') for v in parts)
            icons=table('script/sceneskipmenu/icontable.txt');icon_files=[]
            for name in (args[-1].split('／') if args else []):
                if not name:continue
                key=icons.get(name,'その他')
                if key=='*':continue
                icon_files.append(assets.bitmap(assets.path('script/sceneskipmenu','Icon_'+key+'.png'))[0])
            data['scenes'][path.relative_to(SRC).with_suffix('').as_posix()]=dict(title=title[0] if title else '',date=title[1] if len(title)>1 else '',background=storage if found else '',summary=summary,icons=icon_files,
                source=path.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(path.read_bytes()).hexdigest())
    custom=read(virtual_file('avg/imoscripter_custom.s'))
    data['interface_hide']=dict(threshold_y=int(re.search(r'\\if,my>(\d+)',custom)[1]),
                                offset_y=int(re.search(r'\\cal,ay=(\d+),aa=\$00',custom)[1]),
                                time=int(re.search(r'HideButton,,hh,(\d+)',custom)[1]),
                                check_interval=100,easing='outquart')
    refs=['script/log/main.s','script/log/layout.s','script/dialog/main.s','script/dialog/layout_yesno.s','script/dialog/layout_message.s','misc/misc.s','misc/voicefiletonametable.txt',
          'script/config/main.s','script/config/table_name.txt','script/config/table_testvoice.txt','avg/imoscripter_custom.s',
          'avg/avgsystem_custom.s','avg/avgsystem_selectobject.s','avg/avgsystem.s','avg2/avgsystem_custom.s',
          'script/sceneskipmenu/main.s','script/sceneskipmenu/layout.s','script/sceneskipmenu/icontable.txt','avg/imoscripter_message.s']
    data['sources']={n:dict(source=(p:=virtual_file(n)).relative_to(ROOT).as_posix(),sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for n in refs}
    data['sources']['engine/font_slot0']=dict(source=str(font_config),sha256=hashlib.sha256(font_config.read_bytes()).hexdigest())
    (ROOT/'runtime/run/data/system/qlie_reader_data.tjs').write_text('global.QReaderData='+tjs(data)+';\n',encoding='utf-8')
    units=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf-8'))
    # Desktop/all-story runtime must not silently discard every later chapter.
    # Android applies its explicit content-scope manifest while packaging.
    (ROOT/'runtime/run/data/system/qlie_reader_units.tjs').write_text('global.QReaderUnits='+tjs(units)+';\n',encoding='utf-8')
    report=dict(sources=data['sources'],asset_inputs=assets.sources,assets=assets.records,layout=data,unresolved_overrides=assets.unresolved,complete=False,
                reader_scope='all converted story files',reader_files=len(units),reader_units=sum(map(len,units.values())))
    (ROOT/'build/reader-contract.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Source Log/dialog:',len(assets.records),'bitmaps; original voice mapping and 100/4 history limits')

if __name__=='__main__':build()
