"""Expand only filter/resource pairs reached by retained source image objects."""
import hashlib,io,json,re
from pathlib import Path
import numpy as np
from PIL import Image
from abmp_contract import Compiler,DATA,ROOT,selected_sources,write_sharded
from build_qlie_effect_assets import tjs

def build():
    source=ROOT/'build/fidelity/abmp-source.json';data=json.loads(source.read_text(encoding='utf8'));states={};pairs=set();sites=[]
    for p in selected_sources():
        compiled=ROOT/'krkr/scenario'/p.relative_to(ROOT/'scenario_cn').with_suffix('.ks')
        for number,line in enumerate(compiled.read_text(encoding='utf8').splitlines(),1):
            m=re.search(r'global\.(QActors|QImages)\.update\((\d+), %\[(.*?)\]',line)
            if not m:continue
            props=dict(re.findall(r'"([^"]+)" => "([^"]*)"',m[3]));key=m[1]+m[2]
            if props.get('clear')=='def':states[key]={}
            state=states.setdefault(key,{});state.update(props);storage=state.get('storage' if m[1]=='QActors' else 'file','');kind=state.get('imgfilter','none')
            if not storage or storage=='none' or kind=='none':continue
            if storage.startswith('@abmp:'):continue
            if kind not in ('mono','sepia','nega','blur10','blur20','mosaic20','charablur10','charablur20'):raise ValueError('Unparsed original filter '+kind)
            pairs.add((storage,kind));sites.append(dict(chapter=compiled.relative_to(ROOT/'krkr').as_posix(),line=number,storage=storage,filter=kind))
    c=Compiler();offsets={};created=0
    for storage,kind in sorted(pairs):
        key=storage+'|'+kind
        if key in data['filters']:continue
        pixels=np.asarray(Image.open(DATA/storage).convert('RGBA')).copy();v=pixels.astype(np.int64)
        if kind in ('mono','sepia'):
            gray=(v[:,:,:3].sum(axis=2)*85)//256
            if kind=='mono':v[:,:,:3]=gray[:,:,None]
            else:
                col=np.array([0x44,0x22,0x11],dtype=np.int64);v[:,:,:3]=np.minimum(255,gray[:,:,None]+col-(gray[:,:,None]*col//256))
        elif kind=='nega':v[:,:,:3]=255-v[:,:,:3]
        elif kind=='mosaic20':
            for y in range(0,len(v),20):
                for x in range(0,v.shape[1],20):
                    block=v[y:y+20,x:x+20];block[:]=block.mean(axis=(0,1)).astype(np.int64)
        else:
            n=20 if kind.endswith('20') else 10
            if kind.startswith('charablur'):
                v=np.pad(v,((n,0),(n,n),(0,0)),mode='constant');offsets[key]=[n,n]
            radius=n//2;window=radius*2+1
            for _ in range(2):
                pad=np.pad(v,((radius,radius),(radius,radius),(0,0)),mode='edge');sums=np.pad(pad,((1,0),(1,0),(0,0))).cumsum(0).cumsum(1)
                v=(sums[window:,window:]-sums[:-window,window:]-sums[window:,:-window]+sums[:-window,:-window])//(window*window)
        blob=io.BytesIO();Image.fromarray(v.astype(np.uint8)).save(blob,format='PNG');data['filters'][key]=c.bitmap(blob.getvalue(),key)['storage'];created+=1
    data['assets'].update(c.assets);data['filter_offsets']=offsets
    data['filter_scope']=dict(required_pairs=len(pairs),created=created,source_operations='Original Imo_FilterList / source retained Image and Chara8e states',new_filter_pixel_oracle_verified=False)
    source.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8');write_sharded(data)
    result=dict(pairs=len(pairs),created=created,sites=sites,source_sha256=hashlib.sha256((ROOT/'pipeline/abmp_contract.py').read_bytes()).hexdigest(),native_pixel_oracle_verified=False)
    (ROOT/'build/full-content/filters.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8');print('Source filter pairs:',len(pairs),'new expansions:',created)
if __name__=='__main__':build()
