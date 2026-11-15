"""Compile original layout commands and ABMP draw slots for portable UI layers."""
import csv
import hashlib
import io
import posixpath
from pathlib import Path
from PIL import Image
from actor_contract import read
from qlie_templates import virtual_file
from qlie_abdata import read_image_members13
from qlie_animation import parse_animation
from fix_dpng import convert as decode_dpng

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'

def objects(relative):
    path=virtual_file(relative);out=[];current=None
    for number,line in enumerate(read(path).splitlines(),1):
        line=line.strip()
        if line.startswith('\\ret') or line.startswith('@@!'):current=None
        if line.startswith('\\scp,'):
            current=dict(name=line[5:],source=path.relative_to(ROOT).as_posix(),line=number,commands=[]);out.append(current)
        elif current is not None and line.startswith('\\'):
            tag,_,rest=line[1:].partition(',')
            current['commands'].append(dict(tag=tag,values=next(csv.reader(io.StringIO(rest),skipinitialspace=True)) if rest else []))
    return out

def values(obj,tag):return [c['values'] for c in obj['commands'] if c['tag']==tag]

class Assets:
    def __init__(self,folder):self.folder=folder;self.records={};self.sources={};self.unresolved=[]
    def path(self,folder,name):
        p=virtual_file(posixpath.normpath(folder+'/'+name.replace('\\','/')))
        if p is None:raise FileNotFoundError(folder+'/'+name)
        self.sources[p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest();return p
    def bitmap(self,path,slot=None,nested_motion=0):
        raw=path.read_bytes()
        if slot is not None:raw=read_image_members13(raw)[slot]['data']
        if raw.startswith(b'abmp'):
            im=self.static_nested(raw,nested_motion)
            out=io.BytesIO();im.save(out,format='PNG');raw=out.getvalue()
        if raw.startswith(b'DPNG'):raw=decode_dpng(raw)
        with Image.open(io.BytesIO(raw)) as im:size=list(im.size)
        key=hashlib.sha256(raw).hexdigest();name=f'image/{self.folder}/{key}.png'
        p=DATA/name;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(raw)
        self.records[name]=dict(source=path.relative_to(ROOT).as_posix(),slot=slot,sha256=key,size=size)
        return name,size
    def static_nested(self,raw,motion):
        """Evaluate the verified static PNG/nested draw subset at native origins.

        Used for static preview and log icon selectors, never for scene effects.
        No resizing or arrangement chosen by visual inspection is involved.
        """
        a=parse_animation(raw);members=read_image_members13(raw);parts=[]
        for t in a['motions'][motion]['layers']:
            if not t['enabled'] or t['channel']!=0:continue
            keys=[k for k in t['frames'] if k[1]==4]
            if not keys:continue
            k=keys[-1]
            assert k[9]<0x10000000 and k[36:38]==[100,100] and k[41]==0
            data=members[k[9]]['data']
            if not data:continue
            im=self.static_nested(data,k[97]) if data.startswith(b'abmp') else Image.open(io.BytesIO(decode_dpng(data) if data.startswith(b'DPNG') else data)).convert('RGBA')
            x=int(k[33]-im.width*k[28]/100);y=int(k[34]-im.height*k[29]/100)
            assert x>=0 and y>=0,'Nested static UI requires unbounded-origin renderer'
            if k[49]!=255:im.putalpha(im.getchannel('A').point(lambda v:v*k[49]//255))
            parts.append((im,x,y))
        if not parts:raise ValueError('Empty nested static UI')
        w=max(a['size'][0],max(im.width+x for im,x,y in parts));h=max(a['size'][1],max(im.height+y for im,x,y in parts))
        out=Image.new('RGBA',(w,h))
        for im,x,y in parts:out.alpha_composite(im,(x,y))
        return out
    def parts(self,path,overrides=None,motion=None,bank=0,colors=False):
        overrides=overrides or {}
        if not path.read_bytes().startswith(b'abmp'):
            image,size=self.bitmap(path);return [dict(storage=image,size=size,anchor=[0,0],offset=[0,0],opacity=255,scale=[100,100])]
        a=parse_animation(path.read_bytes());m=next((m for m in a['motions'] if m['name']==motion),a['motions'][0]);parts=[]
        for t in m['layers']:
            if not t['enabled'] or t['channel']!=0:continue
            # Native intro animations settle at the last drawable key before
            # the empty sentinel, rather than remaining at alpha=0 forever.
            keys=[k for k in t['frames'] if k[1]==4]
            if not keys:continue
            k=keys[-1];slot=k[9]
            if slot>=0x10000000:slot=bank
            if k[41]!=0 or k[36:38]!=[100,100]:raise ValueError('UI draw transform needs decoding: '+str(path))
            p=overrides.get(slot)
            selector=bank if k[97]>=0x10000000 else k[97]
            image,size=self.bitmap(p) if p else self.bitmap(path,slot,selector)
            part=dict(storage=image,size=size,anchor=k[28:30],offset=k[33:35],opacity=k[49],scale=k[36:38],track=t['name'],slot=slot)
            if colors:part.update(addcolor=k[47],mulcolor=k[48])
            first=keys[0]
            if len(keys)>1 and k[0]>first[0] and first[33:35]==k[33:35] and first[31] in (1,3) and first[45]==1:
                part['enter']=dict(time=k[0]-first[0],scale=first[36:38],opacity=first[49],mode=first[31],strength=first[32])
            disable=next((v for v in a['motions'] if v['name']=='*Disable'),None)
            if disable and m['name']=='*Enable':
                dt=next((v for v in disable['layers'] if v['name']==t['name'] and v['channel']==t['channel']),None)
                if dt and len(dt['frames'])>1:
                    a0,b0=dt['frames'][:2]
                    if a0[1]==4 and a0[9]==slot and b0[0]>a0[0]:
                        part['leave']=dict(time=b0[0]-a0[0],scale=a0[36:38],end_scale=b0[36:38],
                            opacity=a0[49],end_opacity=b0[49],mode=a0[31],strength=a0[32],
                            position=a0[33:35],end_position=b0[33:35],alpha_mode=a0[45],alpha_strength=a0[46])
            parts.append(part)
        return parts
    def object(self,obj,folder):
        pos=values(obj,'p')
        if not pos:return None
        pos=pos[-1];load=values(obj,'l');action=values(obj,'us');integer=values(obj,'ui')
        o=dict(name=obj['name'],source=obj['source'],line=obj['line'],x=int(pos[0]),y=int(pos[1]),priority=int(pos[2]) if len(pos)>2 else 0,
               action=action[-1][0].replace('@@!','') if action else '',argument=integer[-1][0] if integer else action[-1][1] if action and len(action[-1])>1 else '',parts=[])
        o['sounds']={v[0]:posixpath.basename(v[1].replace('\\','/')).lower() for v in values(obj,'ls') if len(v)>1}
        if not load or not load[-1][0]:return o
        p=self.path(folder,load[-1][0]);overrides={}
        for v in values(obj,'li'):
            try:overrides[int(v[0])]=self.path(folder,v[1])
            except FileNotFoundError:self.unresolved.append(dict(object=o['name'],folder=folder,reference=v[1],retained_native_container_slot=int(v[0])))
        o['parts']=self.parts(p,overrides)
        if len(load[-1])>1 and load[-1][1].lower().endswith('.b'):
            bar=self.path(folder,load[-1][1]);o['bar_parts']=self.parts(bar);o['extent']=parse_animation(bar.read_bytes())['size']
            o['thumb_extent']=parse_animation(p.read_bytes())['size']
            o['value_time']=int(values(obj,'vt')[-1][0]) if values(obj,'vt') else 0
            o['thumb_states']={k:self.parts(p,overrides,motion=v,colors=True) for k,v in
                [('normal','*OffMouse'),('pressed','*OnMouseDown'),('locked','*OnLock')]}
            o['bar_locked']=self.parts(bar,motion='*OnLock',colors=True)
        if o['action']=='UpDown':o['locked_parts']=self.parts(p,overrides,motion='*OnLock',colors=True)
        if o['action']:
            o['selected']=self.parts(p,overrides,'*OnMouse')
        return o
