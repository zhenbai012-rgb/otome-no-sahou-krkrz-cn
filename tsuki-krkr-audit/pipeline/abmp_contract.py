"""Compile original ABMP trees for the portable timeline player.

Keeps native keys, source images, overrides and nested motion selectors. Never
substitutes an extracted JPG for the original .b animation.
"""
import hashlib,io,json,re,struct,subprocess
from pathlib import Path
from PIL import Image
from actor_contract import read
from qlie_templates import virtual_file
from qlie_animation import parse_animation
from qlie_abdata import read_image_members13,read_sound_members10
from fix_dpng import convert as decode_dpng

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'

def selected_sources():
    scope=json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8'))
    return [ROOT/'scenario_cn'/n.removeprefix('scenario/').replace('.ks','.s') for n in scope['chapters']]


def identity(s):
    for enc in ('gbk','gb18030'):
        try:
            candidate=s.encode(enc).decode('cp932')
            if virtual_file('画像/'+candidate+'.b'):return candidate
        except UnicodeError:pass
    return s

def scene_container(name):
    if not name or name.lower()=='none':return None
    from source_value_aliases import native
    name=native('file',name)
    for n in dict.fromkeys([name,identity(name)]):
        p=virtual_file('画像/'+n.replace('\\','/')+'.b')
        if p:return p
    return None

class Compiler:
    def __init__(self):self.bundles={};self.assets={};self.sources={};self.aliases={}
    def bitmap(self,raw,label):
        if raw.startswith(b'DPNG'):raw=decode_dpng(raw)
        try:
            with Image.open(io.BytesIO(raw)) as im:
                im=im.convert('RGBA');size=list(im.size);out=io.BytesIO();im.save(out,format='PNG');raw=out.getvalue()
        except Exception as e:raise ValueError(f'Original member decode: {label}, {raw[:16]!r}') from e
        sha=hashlib.sha256(raw).hexdigest();name='image/qabmp/'+sha+'.png'
        p=DATA/name;p.parent.mkdir(parents=True,exist_ok=True)
        if not p.exists() or p.read_bytes()!=raw:p.write_bytes(raw)
        self.assets[name]=dict(sha256=sha,bytes=len(raw),size=size,source=label)
        return dict(storage=name,size=size)
    def bundle(self,raw,label):
        key=hashlib.sha256(raw).hexdigest()[:24]
        if key in self.bundles:return key
        a=parse_animation(raw);a['members']=[];a['source']=label;a['sha256']=hashlib.sha256(raw).hexdigest();self.bundles[key]=a
        for m in read_image_members13(raw):
            item=dict(name=m['name'],kind=m['kind'],flags=m['flags'])
            if m['data'].startswith(b'OggS'):item.update(self.movie(m['data'],label+'/'+m['name']))
            elif m['data'].startswith(b'IMOAVI'):item.update(self.imoavi(m['data'],label+'/'+m['name']))
            elif m['data'].startswith(b'abmp'):item['nested']=self.bundle(m['data'],label+'/'+m['name'])
            elif m['data']:item.update(self.bitmap(m['data'],label+'/'+m['name']))
            a['members'].append(item)
        a['sounds']=[]
        for m in read_sound_members10(raw):
            item=dict(name=m['name'])
            if m['data']:
                blob=m['data'];ext='.ogg' if blob.startswith(b'OggS') else '.wav'
                sha=hashlib.sha256(blob).hexdigest();name='sound/qabmp/'+sha+ext;p=DATA/name;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(blob)
                item['storage']=name;self.assets[name]=dict(sha256=sha,bytes=len(blob),source=label+'/'+m['name'])
            a['sounds'].append(item)
        return key
    def imoavi(self,raw,label):
        # Original fixed header, linked JPEG chunks, then FRMIDX. The 44/48
        # fields are the source movie duration and frame count, not ABMP keys.
        if len(raw)<64 or raw[12:17]!=b'SOUND' or raw[32:37]!=b'MOVIE':
            raise ValueError('Invalid IMOAVI sections: '+label)
        duration,count,w,h=struct.unpack_from('<4I',raw,44)
        if not (duration and 0<count<100000 and w and h):raise ValueError('Invalid IMOAVI metadata: '+label)
        at=64;frames=[]
        for index in range(count):
            if at+28>len(raw):raise ValueError('Truncated IMOAVI chunk: '+label)
            distance,previous,number,zero1,zero2,size,zero3=struct.unpack_from('<7I',raw,at)
            if distance==24:raise ValueError('Unexpected interleaved IMOAVI index: '+label)
            if number!=index or (distance not in (0,size+28)) or (distance==0 and index!=count-1):
                raise ValueError('IMOAVI frame index/boundary mismatch: '+label)
            jpeg=raw[at+28:at+28+size]
            if len(jpeg)!=size or not jpeg.startswith(b'\xff\xd8\xff') or not jpeg.endswith(b'\xff\xd9'):
                raise ValueError('Invalid IMOAVI JPEG: '+label)
            with Image.open(io.BytesIO(jpeg)) as image:
                if image.size!=(w,h):raise ValueError('IMOAVI geometry mismatch: '+label)
                image.verify()
            sha=hashlib.sha256(jpeg).hexdigest();name='image/qabmp/'+sha+'.jpg';p=DATA/name;p.parent.mkdir(parents=True,exist_ok=True)
            if not p.exists():p.write_bytes(jpeg)
            self.assets[name]=dict(sha256=sha,bytes=size,size=[w,h],source=label,source_frame=index)
            frames.append(name);at+=28+size
        if not raw[at:].startswith(b'FRMIDX\0\0'):raise ValueError('Missing IMOAVI index: '+label)
        return dict(video=frames,fps=[count*1000,duration],size=[w,h],source_duration=duration,source_format='IMOAVI',source_sha256=hashlib.sha256(raw).hexdigest())
    def movie(self,raw,label):
        sha=hashlib.sha256(raw).hexdigest();cache=ROOT/'build/abmp-movies'/sha;cache.mkdir(parents=True,exist_ok=True)
        source=cache/'source.ogv'
        if not source.exists():source.write_bytes(raw)
        tools=Path('E:/app/Virtual Desktop Streamer')
        meta=json.loads(subprocess.check_output([str(tools/'ffprobe.exe'),'-v','error','-select_streams','v:0','-show_entries','stream=width,height,r_frame_rate','-of','json',str(source)]))['streams'][0]
        manifest=cache/'frames.json'
        if not manifest.exists():
            subprocess.run([str(tools/'ffmpeg.exe'),'-v','error','-i',str(source),'-map','0:v:0','-fps_mode','passthrough',str(cache/'%05d.png')],check=True)
            manifest.write_text(json.dumps([p.name for p in sorted(cache.glob('*.png'))]),encoding='utf-8')
        frames=[]
        for filename in json.loads(manifest.read_text(encoding='utf-8')):
            data=(cache/filename).read_bytes();dest='image/qabmp/movie_'+sha[:16]+'/'+filename;p=DATA/dest;p.parent.mkdir(parents=True,exist_ok=True)
            if not p.exists():
                import os
                try:os.link(cache/filename,p)
                except OSError:p.write_bytes(data)
            self.assets[dest]=dict(sha256=hashlib.sha256(data).hexdigest(),bytes=len(data),source=label);frames.append(dest)
        n,d=map(int,meta['r_frame_rate'].split('/'))
        return dict(video=frames,fps=[n,d],size=[meta['width'],meta['height']])
    def path(self,p):
        rel=p.relative_to(ROOT).as_posix();self.sources[rel]=hashlib.sha256(p.read_bytes()).hexdigest()
        return self.bundle(p.read_bytes(),rel)
    def rules(self):
        import numpy as np
        for a in self.bundles.values():
            a['rule_variants']={}
            for m in a['motions']:
                for t in m['layers']:
                    for k in t['frames']:
                        if k[1]!=10:continue
                        signature=f'{k[9]}:{k[10]}:{k[51]}'
                        if signature in a['rule_variants']:continue
                        first=a['members'][k[9]];mask=a['members'][k[10]]
                        if 'storage' not in first or 'storage' not in mask:raise ValueError('Rule source is not an original bitmap')
                        im=Image.open(DATA/first['storage']).convert('RGBA');ms=Image.open(DATA/mask['storage']).convert('RGB')
                        # Native mask sampling follows the serialized filter.
                        yy=np.minimum(ms.height-1,np.arange(im.height)*ms.height//im.height)
                        xx=np.minimum(ms.width-1,np.arange(im.width)*ms.width//im.width)
                        red=np.asarray(ms)[:,:,0][yy[:,None],xx[None,:]].astype(np.int32)
                        pixels=np.asarray(im).copy();variants=[]
                        for progress in range(256):
                            alpha=np.clip(progress*(k[51]+1)-red*k[51],0,255)
                            rgba=pixels.copy();rgba[:,:,3]=pixels[:,:,3].astype(np.int32)*alpha//255
                            blob=io.BytesIO();Image.fromarray(rgba).save(blob,format='PNG')
                            variants.append(self.bitmap(blob.getvalue(),a['source']+'/rule/'+signature+'/'+str(progress))['storage'])
                        a['rule_variants'][signature]=variants
    def filters(self):
        """Exact source filter expansion; immutable inputs, no cumulative edits."""
        import numpy as np
        from convert_s3 import decode_script,scenario_lines,split_params,load_assets,resolve
        table=dict(l.split('=',1) for l in read(virtual_file('avg/imoscripter_filterlist.txt')).splitlines() if '=' in l)
        assert table['sepia']==r'\chroma,-100\colorfill,$FF442211,2'
        assert table['blur10']==r'\blur,10,10'
        assert table['mono']==r'\chroma,-100'
        candidates=set();index=load_assets()
        for chapter in selected_sources():
            for line in scenario_lines(decode_script(chapter.read_bytes())):
                if not re.match(r'\s*\^bg\d+,',line):continue
                p=split_params(line.partition(',')[2])[0]
                if p.get('file','none')!='none' and scene_container(p['file']) is None:
                    path,ok=resolve(index,'img',p['file'])
                    if ok:candidates.add(path)
        result={}
        for source in sorted(candidates):
            pixels=np.asarray(Image.open(DATA/source).convert('RGBA')).copy()
            for kind in ('sepia','blur10','mono'):
                v=pixels.astype(np.int64)
                if kind in ('sepia','mono'):
                    gray=(v[:,:,:3].sum(axis=2)*85)//256
                    if kind=='mono':v[:,:,:3]=gray[:,:,None]
                    else:
                        color=np.array([0x44,0x22,0x11],dtype=np.int64)
                        v[:,:,:3]=np.minimum(255,gray[:,:,None]+color-(gray[:,:,None]*color//256))
                else:
                    for _ in range(2):
                        pad=np.pad(v,((5,5),(5,5),(0,0)),mode='edge')
                        sums=np.pad(pad,((1,0),(1,0),(0,0))).cumsum(0).cumsum(1)
                        v=(sums[11:,11:]-sums[:-11,11:]-sums[11:,:-11]+sums[:-11,:-11])//121
                blob=io.BytesIO();Image.fromarray(v.astype(np.uint8)).save(blob,format='PNG')
                result[source+'|'+kind]=self.bitmap(blob.getvalue(),source+'|'+kind)['storage']
        return result

def write_sharded(result):
    """Index + stage shards; story data is loaded only by its bundle key."""
    from build_qlie_effect_assets import tjs
    aliases=result['aliases'];bundles=result['bundles']
    alias_by_key={}
    for name,key in aliases.items():alias_by_key.setdefault(key,[]).append(name)
    shard_of={};groups={}
    story=[]
    for key in bundles:
        names=alias_by_key.get(key,[])
        text=' '.join(names)
        if 'script/logo/' in text:g='logo'
        elif 'script/title/' in text:g='title'
        elif ('avg/window/' in text or 'avg2/window/' in text or 'script/routeselect/' in text or 'script/aprillogo/' in text or 'script/apriltitle/' in text):g='ui'
        else:story.append(key);continue
        shard_of[key]=g;groups.setdefault(g,[]).append(key)
    for i in range(0,len(story),20):
        g='story%02d'%(i//20);groups[g]=story[i:i+20]
        for key in groups[g]:shard_of[key]=g
    sysdir=DATA/'system'
    for old in sysdir.glob('abmp-*.tjs'):
        old.unlink()
    shard_of={}
    for g,keys in groups.items():
        for key in keys:
            b=bundles[key];base={k:v for k,v in b.items() if k!='members'}
            stem='abmp-'+g+'-'+key[:8];files=[]
            fn=stem+'-0.tjs'
            (sysdir/fn).write_text('var b='+tjs(base)+';b.members=[];global.QABMPData.bundles['+json.dumps(key)+']=b;\n',encoding='utf-8')
            files.append(fn);members=b.get('members',[]);chunk=[];idx=1
            def flush():
                nonlocal idx
                if not chunk:return
                fn=stem+'-%d.tjs'%idx
                (sysdir/fn).write_text('global.QABMPData.bundles['+json.dumps(key)+'].members.push('+','.join(tjs(m) for m in chunk)+');\n',encoding='utf-8')
                files.append(fn);chunk.clear();idx+=1
            for m in members:
                chunk.append(m)
                if len(tjs(chunk))>8000:chunk.pop();flush();chunk.append(m)
            flush();shard_of[key]=files
    core_prefix=('script/title/','script/logo/','avg/window/','avg2/window/','script/routeselect/','script/aprillogo/','script/apriltitle/')
    core_aliases={};story_aliases={}
    for name,key in aliases.items():
        (core_aliases if name.startswith(core_prefix) else story_aliases)[name]=key
    (sysdir/'abmp-alias-story.tjs').write_text(''.join(
        'global.QABMPData.aliases['+tjs(n)+']='+tjs(k)+';\n' for n,k in story_aliases.items()),encoding='utf-8')
    old_filter=sysdir/'abmp-filters.tjs'
    if old_filter.exists():old_filter.unlink()
    filter_items=list(result['filters'].items());filter_shards=0
    for start in range(0,len(filter_items),40):
        chunk=filter_items[start:start+40]
        (sysdir/('abmp-filters-%02d.tjs'%filter_shards)).write_text(''.join(
            'global.QABMPData.filters['+tjs(k)+']='+tjs(v)+';\n' for k,v in chunk),encoding='utf-8')
        filter_shards+=1
    index=dict(bundles={},aliases=core_aliases,filters={},effect_images=result['effect_images'],
               window_replacements=result['window_replacements'],shards=shard_of,shardState={},
               aliasState={},aliasCount=len(story_aliases),filterState="",filterShards=filter_shards,
               filterIndex=0,memberCount={k:len(v.get('members',[])) for k,v in bundles.items()})
    (sysdir/'qlie_abmp_data.tjs').write_text('global.QABMPData='+tjs(index)+';\n',encoding='utf-8')
    print('ABMP shards:',len(groups),'story bundles:',len(story))


def build():
    from build_qlie_effect_assets import tjs
    from convert_s3 import decode_script,scenario_lines,split_params
    out=ROOT/'build/fidelity/abmp-source.json'
    source_paths=selected_sources()
    window_inputs=[ROOT/'pipeline/build_ui_assets.py']
    for layout in ('avg/window/layout_window.s','avg/window/layout_full.s','avg2/window/layout_window.s','avg2/window/layout_full.s'):
        p=virtual_file(layout)
        if p:window_inputs.append(p)
        for name in ('Close01.png','Close02.png','Suspend01.png','Suspend02.png','Suspend03.png','SceneBack01.png','SceneBack02.png','SceneBack03.png'):
            q=virtual_file(layout.split('/')[0]+'/window/'+name)
            if q:window_inputs.append(q)
    stamp={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in [Path(__file__),ROOT/'pipeline/qlie_animation.py',ROOT/'pipeline/qlie_abdata.py',ROOT/'pipeline/source_value_aliases.py',ROOT/'android/probe/content-scope.json',*window_inputs,*source_paths,*(ROOT/'scenario_merged'/p.relative_to(ROOT/'scenario_cn') for p in source_paths)]}
    if out.exists():
        cached=json.loads(out.read_text(encoding='utf-8'))
        if cached.get('compiler_inputs')==stamp and all((ROOT/p).is_file() and hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==sha for p,sha in cached['sources'].items()) and all((DATA/p).is_file() and hashlib.sha256((DATA/p).read_bytes()).hexdigest()==v['sha256'] for p,v in cached['assets'].items()):
            write_sharded(cached);print('ABMP source cache verified:',len(cached['assets']));return cached
    c=Compiler()
    for rel in ('script/title/back.b','script/title/new.b','script/title/button.b','script/logo/logo.b','立ち絵/motion/motion01.b','立ち絵/emotions/？.b','script/routeselect/back.b','script/routeselect/button_chara.b','script/routeselect/button.b','script/aprillogo/logo.b','script/apriltitle/back.b','script/apriltitle/button.b','script/apriltitle/click.b',
                'avg/window/button_s.b','avg/window/button_side.b','avg/window/click.b','avg2/window/button_s.b','avg2/window/button_side.b','avg2/window/click.b'):
        p=virtual_file(rel)
        if p:c.aliases[rel]=c.path(p)
    # SysButton layout `li` slots are original member replacements. Voice01/02
    # and Title01/02/03 are already embedded members; their loose PNGs do not
    # exist, so they keep the original member. Close/Suspend/SceneBack PNGs do
    # exist and replace the corresponding member.
    from source_ui_assets import objects as source_objects,values as source_values
    window_replacements={}
    window_layouts=[]
    for layout in ('avg/window/layout_window.s','avg/window/layout_full.s','avg2/window/layout_window.s','avg2/window/layout_full.s'):
        layout_path=virtual_file(layout)
        window_layouts.append(layout_path)
        flavor=layout.split('/')[0]
        for obj in source_objects(layout):
            if not obj['name'].startswith('SysButton['):
                continue
            for slot,filename in source_values(obj,'li'):
                key=str(filename).lower()
                if key in window_replacements:
                    continue
                p=virtual_file(flavor+'/window/'+filename)
                if p is None:
                    continue
                window_replacements[key]=c.bitmap(p.read_bytes(),layout+'/'+filename)['storage']
                c.sources[p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
    for p in window_layouts:
        if p is not None:
            c.sources[p.relative_to(ROOT).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
    for p in source_paths:
        for line in scenario_lines(decode_script(p.read_bytes())):
            if not line.strip().startswith('^'):continue
            params=split_params(line.partition(',')[2])[0]
            for field in ['file']:
                if field in params and (q:=scene_container(params[field])):
                    key=c.path(q);c.aliases[params[field]]=key
                    c.aliases[q.parent.name+'/'+q.stem]=key
    # Include expanded template/default effects, not only literal ^file fields.
    from convert_s3 import load_assets,resolve
    effect_images={};index=load_assets()
    for p in source_paths:
        compiled=ROOT/'krkr/scenario'/p.relative_to(ROOT/'scenario_cn').with_suffix('.ks')
        for name in re.findall(r'QFx\.effectUpdate\(%\[.*?"file"\s*=>\s*"([^"]+)"',compiled.read_text(encoding='utf8')):
            if name=='none' or name in c.aliases:continue
            path=scene_container(name)
            if path:c.aliases[name]=c.path(path)
            else:
                storage,found=resolve(index,'img',name)
                if not found:raise ValueError('Unresolved expanded effect '+name)
                effect_images[name]=storage
    # effect01 comes from allset, not a literal file in each scene.
    for name in ('effect/effect01','effect/フラッシュ','effect/白加算','effect/ホワイトアウト','motion/シャッター縦','effect/L12_04B_base'):
        p=scene_container(name)
        if p:c.aliases[name]=c.path(p)
    from media_contract import build as media_build
    for rel in media_build()['rolls'].values():
        p=virtual_file(rel)
        if p:c.aliases[rel]=c.path(p)
    c.rules()
    # Reuse verified immutable filter expansions when only route/identity code
    # changes; recompressing the same full-game CGs costs minutes and disk IO.
    previous=json.loads(out.read_text(encoding='utf8')) if out.exists() else {}
    cached_filters=previous.get('filters',{})
    filter_source=virtual_file('avg/imoscripter_filterlist.txt')
    scope_key=str(Path('android/probe/content-scope.json'))
    can_reuse=previous.get('compiler_inputs',{}).get(scope_key)==stamp[scope_key] and previous.get('sources',{}).get(filter_source.relative_to(ROOT).as_posix())==hashlib.sha256(filter_source.read_bytes()).hexdigest() and cached_filters
    if can_reuse:
        filters=cached_filters
        for storage in set(filters.values()):
            v=previous['assets'][storage]
            if not (DATA/storage).is_file() or hashlib.sha256((DATA/storage).read_bytes()).hexdigest()!=v['sha256']:raise ValueError('Immutable filter cache changed: '+storage)
            c.assets[storage]=v
    else:filters=c.filters()
    filter_source=virtual_file('avg/imoscripter_filterlist.txt');c.sources[filter_source.relative_to(ROOT).as_posix()]=hashlib.sha256(filter_source.read_bytes()).hexdigest()
    for storage in {p.split('|')[0] for p in filters}:c.sources[(DATA/storage).resolve().relative_to(ROOT).as_posix()]=hashlib.sha256((DATA/storage).read_bytes()).hexdigest()
    result=dict(bundles=c.bundles,aliases=c.aliases,assets=c.assets,sources=c.sources,
                filters=filters,effect_images=effect_images,window_replacements=window_replacements,
                compiler_inputs=stamp,scope='original title/logo and explicit content-scope chapters',complete=False)
    write_sharded(result)
    out=ROOT/'build/fidelity/abmp-source.json';out.parent.mkdir(parents=True,exist_ok=True)
    out.write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Original ABMP trees:',len(c.bundles),'bitmaps:',len(c.assets))
    return result

if __name__=='__main__':build()
