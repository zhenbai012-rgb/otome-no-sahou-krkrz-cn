"""Original Face auto-selection, exact scoped bitmaps and Font[1] style."""
from pathlib import Path
import hashlib,json,re
from actor_contract import read,defaults as actor_defaults,tuple_name
from qlie_templates import virtual_file
from source_ui_assets import Assets
from tjs_data import assignment
ROOT=Path(__file__).resolve().parents[1]

def contract(flavor='avg'):
    p=virtual_file(flavor+'/imoscripter_face.s');s=read(p)
    block=re.search(r'^@@!Imo_Face_DefaultParam\n(.*?)(?=^@@!|\Z)',s,re.M|re.S)[1]
    defaults=dict(re.findall(r'\\v,"([^"]+)","([^"]*)"',block))
    aliases={}
    for a,b in re.findall(r'\\ans,"([^"]+)"\s+\\cal,id="([^"]+)"',s):
        # The Chinese overlay preserves CP932 identifiers as GB18030 glyphs.
        aliases[a]=b.encode('gb18030').decode('cp932') if 'extracted_cn' in p.parts else b
    def table(n):return dict(l.split('=',1) for l in read(virtual_file(flavor+'/'+n)).splitlines() if '=' in l)
    aliases.update(table('imoscripter_face_repid.txt'))
    from qlie_templates import expand
    from convert_s3 import split_params
    entry=dict(defaults);entry.update(split_params(expand('face','$base',flavor)[0])[0])
    replacements=table('imoscripter_face_repfile.txt')
    return dict(defaults=defaults,entry_defaults=entry,aliases=aliases,replace=replacements,replace_keys=list(replacements),
                source=p.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(p.read_bytes()).hexdigest())

def build():
    a=Assets('portraits');files={};missing=set();scope=json.loads((ROOT/'android/probe/content-scope.json').read_text())
    contracts={f:contract(f) for f in ('avg','avg2')}
    def add(name,flavor):
        if not name or name.lower()=='none':return
        from source_value_aliases import native
        name=native('file',name)
        for old,new in contracts[flavor]['replace'].items():name=re.sub(re.escape(old),new,name,flags=re.I)
        key=name.replace('\\','/').lower()
        if key in files:return
        p=next((p for ext in ('.png','.bmp','.jpg','.b','.argb') if (p:=virtual_file('face/'+name+ext))),None)
        if p is None:missing.add(name);return # Native AutoEvent keeps no file when no exact match.
        storage,size=a.bitmap(p);files[key]=dict(storage=storage,size=size,source=p.relative_to(ROOT).as_posix())
    for chapter in scope['chapters']:
        text=(ROOT/'krkr'/chapter).read_text(encoding='utf8');states={}
        for line in text.splitlines():
            m=re.search(r'QActors.update\((\d+), (.*), "(avg2?)"\)',line)
            if m:
                i,raw,f=m.groups();props=assignment('x='+raw);st=states.setdefault(i,dict(actor_defaults(f)))
                if props.get('clear')=='def':st.clear();st.update(actor_defaults(f))
                st.update(props);add(tuple_name(st),f)
            m=re.search(r'QFaces.refresh\((.*), "(?:[^"\\]|\\.)*", "(avg2?)"\)',line)
            if m:
                for props in assignment('x='+m[1]):add(props.get('file',''),m[2])
    config=Path('D:/Game/近月少女的礼仪/近月少女的礼仪/GameData/System/config.txt')
    initial=dict(l.split('=',1) for l in read(config).splitlines() if '=' in l and not l.startswith('//'))
    name_font=dict(font_slot=1,style=int(initial['Font[1].Style']),antialias=int(initial['Font[1].AA']),
        style_color=int(initial['Font[1].StyleColor'].lstrip('$'),16),pitch=[0,8],first_line_leading=0,
        style_bits=dict(bold=1,shadow=2,outline=4,wide_outline=8),shadow_offset=[3,3],shadow_alpha=102,
        source=str(config),sha256=hashlib.sha256(config.read_bytes()).hexdigest())
    result=dict(flavors=contracts,files=files,name_font=name_font,assets=a.records,
                exact_candidates_without_file=sorted(missing),selection='Imo_Face_AutoEvent -> RepID -> CharaObjectSerch -> RepFile -> op11Show')
    from build_qlie_effect_assets import tjs
    (ROOT/'runtime/run/data/system/qlie_face_data.tjs').write_text('global.QFaceData='+tjs(result)+';\n',encoding='utf8')
    (ROOT/'build/face-contract.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print('Exact scoped portraits:',len(files),'Font[1] style:',name_font['style'],hex(name_font['style_color']))
    return result
if __name__=='__main__':build()
