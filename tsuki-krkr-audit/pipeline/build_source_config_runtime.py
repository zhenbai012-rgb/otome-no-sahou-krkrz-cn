"""Original config bitmaps + parsed ABLayer anchors + original layout commands.

No drawn plates, synthetic labels or resized controls. Unsupported animated
objects remain reported, rather than becoming guessed composites.
"""
import csv
import hashlib
import io
import json
from pathlib import Path
import re
from PIL import Image
from build_source_config_manifest import resolve_asset
from build_qlie_effect_assets import tjs
from qlie_animation import parse_animation
from qlie_abdata import read_first_abdata
from build_ui_assets import load_abmp
from fix_dpng import convert as decode_dpng
from source_ui_assets import Assets as UIAssets
from actor_contract import read
from qlie_templates import virtual_file

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'
DEST=DATA/'image/qcfg'

def build():
    manifest=json.loads((ROOT/'build/source-config/manifest.json').read_text(encoding='utf-8'))
    DEST.mkdir(parents=True,exist_ok=True)
    assets,unsupported={},[]
    def bitmap(path,index=None):
        raw=path.read_bytes()
        if index is None:
            if raw.startswith(b'DPNG'):raw=decode_dpng(raw)
            with Image.open(io.BytesIO(raw)) as im:size=im.size
            out=raw
        else:
            im=load_abmp(path)[index];size=im.size
            blob=io.BytesIO();im.save(blob,format='PNG');out=blob.getvalue()
        key=hashlib.sha256(out).hexdigest()
        relative='image/qcfg/'+key+'.png';(DATA/relative).write_bytes(out)
        assets[relative]=dict(source=path.relative_to(ROOT).as_posix(),image_index=index,
                              sha256=key,width=size[0],height=size[1])
        return relative,list(size)
    def values(obj,tag):
        return [c['values'] for c in obj['commands'] if c['tag']==tag]
    controls=[]
    for obj in manifest['objects']:
        if not values(obj,'p'):continue
        p=values(obj,'p')[-1];name=obj['name'];base=values(obj,'l');l2=values(obj,'l2')
        item=dict(name=name,page=obj['page'],x=int(p[0]),y=int(p[1]),priority=int(p[2]) if len(p)>2 else 0,
                  action=values(obj,'us')[-1][0].replace('@@!','') if values(obj,'us') else '',
                  argument=values(obj,'ui')[-1][0] if values(obj,'ui') else values(obj,'us')[-1][1] if values(obj,'us') and len(values(obj,'us')[-1])>1 else '',
                  source=obj['source'],source_line=obj['line'])
        if l2 or (base and len(base[-1])>1 and base[-1][1].lower().endswith('.b')):
            # Native maxValue=10 and vi are defined in layout/main.s, not 21
            # arbitrary pre-rendered states. Keep native image offsets.
            item.update(kind='slider',maximum=int(values(obj,'mv')[-1][0]),background=None,progress=None,mode='progress' if l2 else 'knob')
            bg=resolve_asset(l2[-1][1] if l2 else base[-1][1]);prog=resolve_asset(l2[-1][2] if l2 else base[-1][0])
            if not bg or not prog:unsupported.append(item);continue
            anim=parse_animation(bg.read_bytes());k=anim['motions'][0]['layers'][0]['frames'][0]
            image,size=bitmap(bg,k[9]);item['background']=dict(storage=image,size=size,offset=k[33:35]);item['extent']=anim['size']
            pa=parse_animation(prog.read_bytes())
            tracks=[t for t in pa['motions'][0]['layers'] if t['enabled'] and t['frames'][0][1]==4]
            if len(tracks)!=1:unsupported.append(item);continue
            k=tracks[0]['frames'][0];image,size=bitmap(prog,k[9]);item['progress']=dict(storage=image,size=size,offset=k[33:35],anchor=k[28:30])
            item['vertical']=obj['name']=='ScrollBar'
            controls.append(item);continue
        if not base or not base[-1][0]:unsupported.append(item);continue
        base_path=resolve_asset(base[-1][0])
        if base_path is None:unsupported.append(item);continue
        item.update(kind='button' if item['action'] else 'image',anchor=[0,0],offset=[0,0],opacity=255)
        slots={int(v[0]):resolve_asset(v[1]) for v in values(obj,'li')}
        if base_path.read_bytes().startswith(b'abmp'):
            try:
                anim=parse_animation(base_path.read_bytes());motion=anim['motions'][0]
                drawable=[t for t in motion['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4]
                if len(drawable)!=1:unsupported.append(item);continue
                key=drawable[0]['frames'][0]
                if key[36:38]!=[100,100] or key[41]!=0:unsupported.append(item);continue
                item.update(anchor=key[28:30],offset=key[33:35],opacity=key[49],container=base_path.relative_to(ROOT).as_posix())
                slot=key[9]
                normal=slots.get(slot)
                if normal is None and slots:
                    item['unresolved_override']=True
                    unsupported.append(item.copy())
                image,size=bitmap(normal) if normal else bitmap(base_path,slot)
                item.update(storage=image,size=size)
                pressed=slots.get(1)
                check=next((m for m in anim['motions'] if m['name']=='*OnCheck'),None)
                checked=next((t['frames'][0][9] for t in check['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4),key[9]) if check else key[9]
                item['selected']=bitmap(pressed)[0] if pressed else bitmap(base_path,checked)[0]
                # Each native motion is centered using its own bitmap extent.
                # Page_Basic01 is 130x26; Page_Basic02 is 138x34.
                item['button_states']={}
                for state,mname in [('normal','*OffMouse'),('checked','*OnCheck'),('pressed','*OnMouseDown')]:
                    sm=next((m for m in anim['motions'] if m['name']==mname),motion)
                    sk=next((t['frames'][0] for t in sm['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4),key)
                    if sk[36:38]!=[100,100] or sk[41]!=0:raise ValueError('Button state transform needs decoding: '+mname)
                    override=slots.get(sk[9]);image,ss=bitmap(override) if override else bitmap(base_path,sk[9])
                    item['button_states'][state]=dict(storage=image,size=ss,anchor=sk[28:30],offset=sk[33:35],opacity=sk[49],motion=mname)
                lock=next((m for m in anim['motions'] if m['name']=='*OnLock'),None)
                item['locked_mul']=next((t['frames'][0][48] for t in lock['layers'] if t['enabled'] and t['channel']==0 and t['frames'][0][1]==4),0xffffff) if lock else 0xffffff
                item['native_motions']=[m['name'] for m in anim['motions']]
            except (ValueError,IndexError) as e:
                item['reason']=str(e);unsupported.append(item);continue
        else:
            try:
                item['storage'],item['size']=bitmap(base_path)
                item['selected']=item['storage']
            except Exception as e:
                item['reason']=str(e);unsupported.append(item);continue
        controls.append(item)
    # Runtime VoiceInitialize overwrites the placeholder Luna bindings in the
    # authored layout. Keep Table_Name order and exact original test voices.
    names=list(dict(l.split('=',1) for l in read(virtual_file('script/config/table_name.txt')).splitlines() if '=' in l).values())
    for o in controls:
        if o['page']=='voice':
            if o['name']=='ScrollBar':o['maximum']=110
            match=re.fullmatch(r'(MButton|TButton|VScroll)\[(\d+)\]',o['name'])
            if match and int(match[2])<len(names):
                o['argument']=names[int(match[2])]
                o['action']={'MButton':'VoiceCharaMute','TButton':'VoiceCharaTest','VScroll':'VoiceCharaVolume'}[match[1]]
            o['scrolls']=o['priority']<140 and o['name']!='Image[0]'
    ui=UIAssets('qcfg_extra');previews=[]
    for name in ['text_fontpreview.b','text_preview.b']:
        path=ui.path('script/config',name)
        previews.append(ui.parts(path))
    preview_sizes=[]
    for name in ['Message[0]','Message[1]']:
        obj=next(o for o in manifest['objects'] if o['page']=='text' and o['name']==name)
        preview_sizes.append(int(re.search(r'\[s,(\d+),',values(obj,'o')[0][0])[1]))
    term_pages=[ui.bitmap(ui.path('script/config',f'term_p{i:02d}.png'))[0] for i in range(1,10)]
    voice_portraits={n:[ui.bitmap(ui.path('script/config','Voice_'+n+f'{i:02d}.png'))[0] for i in [1,2]] for n in names}
    mask_path=virtual_file('script/config/voicemask.b');mask=parse_animation(mask_path.read_bytes())
    cuts=[t['frames'][0] for t in mask['motions'][0]['layers'] if t['enabled'] and t['frames'][0][1]==6]
    assert len(cuts)==2 and cuts[0][36]==mask['size'][0] and cuts[1][36]==mask['size'][0]
    clip_top=cuts[0][34]+cuts[0][37];clip_bottom=cuts[1][34]-cuts[1][37]
    voice_clip=dict(left=0,top=clip_top,width=mask['size'][0],height=clip_bottom-clip_top,
                    source=mask_path.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(mask_path.read_bytes()).hexdigest())
    defaults=dict(manifest['defaults'])
    defaults['VoiceScrollIndex']='0';defaults['ConfigTermPage']='0'
    for n in names:defaults['Voice_'+n]='100';defaults['VoiceMute_'+n]='0'
    data=dict(controls=controls,defaults=defaults,defaultKeys=list(defaults),unsupported=unsupported,
              preview_parts=previews,preview_sizes=preview_sizes,term_pages=term_pages,voice_names=names,voice_portraits=voice_portraits,voice_clip=voice_clip)
    (DATA/'system/source_config_data.tjs').write_text('global.SourceConfig='+tjs(data)+';\n',encoding='utf-8',newline='\n')
    output=DATA/'system/config.ks'
    output.write_bytes((ROOT/'krkr/system/source_config.ks').read_bytes())
    assets.update(ui.records)
    unsupported=[x for x in unsupported if not (x['page']=='text' and x['name'] in ('Message[0]','Message[1]')) and not (x['page']=='voice' and x['name']=='MaskImage') and not (x['page']=='term' and x['name']=='Message[0]')]
    report=dict(controls=len(controls),assets=len(assets),unsupported=unsupported,source_assets=assets,extra_asset_inputs=ui.sources,
                no_repainted_assets=True,complete=False)
    (ROOT/'build/source-config/runtime-report.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print('Original config:',len(controls),'objects;',len(assets),'bitmaps;',len(unsupported),'deferred objects')
    return len(assets),output

if __name__=='__main__':build()
