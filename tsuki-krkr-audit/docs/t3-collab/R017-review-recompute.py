import hashlib, json, re, sys
from pathlib import Path
import numpy as np
from PIL import Image

root=Path('D:/Projects/tsuki-otome')
audit=root/'tsuki-krkr-audit'
docs=audit/'docs/t3-collab'
sys.path.insert(0,str(audit/'pipeline'))
from xp3_reader import XP3Reader

def sha(b): return hashlib.sha256(b).hexdigest()
def decode(b):
    return b.decode('utf-16') if b.startswith((b'\xff\xfe',b'\xfe\xff')) else b.decode('utf-8-sig')
def norm(s): return s.replace('\r\n','\n').rstrip('\n')

out={'schema':'R017-GPT-review-1','engines_launched':0,'native_builds':0}
out['manifest']=[]
for line in (docs/'R017-artifacts.sha256').read_text().splitlines():
    h,n,size=re.fullmatch(r'(\w+)  (.+)  (\d+) bytes',line).groups()
    b=(docs/n).read_bytes()
    out['manifest'].append({'name':n,'sha256':sha(b),'bytes':len(b),'matches':sha(b)==h and len(b)==int(size)})
source=(audit/'krkr/system/qlie_abmp.ks').read_bytes()
out['production_sha256']=sha(source)
out['default_gpu_false']='global.TsukiShutterGpu=false;' in decode(source)
out['embedded_sources']=[]
for d in ['R017-node-oracle-final2','R017-host-c1-19-final','R017-mock-fallback3']:
    p=root/'.local'/d/'data.xp3'
    reader=XP3Reader(p.read_bytes())
    name=next(n for n in reader.files if n.endswith('system/qlie_abmp.ks'))
    b=reader.read(name)
    out['embedded_sources'].append({'archive':str(p),'archive_sha256':sha(p.read_bytes()),'module':name,'module_sha256':sha(b),'text_matches':norm(decode(b))==norm(decode(source))})

report=json.loads((docs/'R017-node-oracle.json').read_text())
work=root/'.local/R017-node-oracle-final2'
out['node_cases']=[]
for c in report['cases']:
    name=c['name']; w,h=c['dw'],c['dh']
    rows=(work/'run/diag/r017-node-oracle/pixels'/f'{name}.txt').read_text(encoding='utf-16').splitlines()
    assert len(rows)==h and all(len(row)==w*8 for row in rows)
    cpu=np.array([int(row[x:x+8],16) for row in rows for x in range(0,len(row),8)],dtype='<u4').view(np.uint8).reshape(h,w,4)
    gpu=np.frombuffer((work/'gpu-raw'/f'{name}.raw').read_bytes(),dtype=np.uint8).reshape(h,w,4)
    plan=np.frombuffer((work/'gpu-raw'/f'{name}.plan.raw').read_bytes(),dtype=np.uint8).reshape(h,w,4)
    diff=np.abs(cpu.astype(np.int16)-gpu.astype(np.int16)); mask=diff.any(axis=2); coords=np.argwhere(mask)
    first=None
    if len(coords):
        y,x=map(int,coords[0]); first={'xy':[x,y],'cpu_rgba':cpu[y,x,[2,1,0,3]].tolist(),'gpu_rgba':gpu[y,x,[2,1,0,3]].tolist()}
    out['node_cases'].append({'name':name,'diff_pixels':int(mask.sum()),'diff_channels':int((diff>0).sum()),'max':int(diff.max()),'first':first,'gpu_equals_plan':bool(np.array_equal(gpu,plan)),'report_counts_match':int(mask.sum())==c['diff_pixels'] and int(diff.max())==c['max_channel_diff'],'mat':c['mat'],'xy':c['xy'],'rect':c['rect'],'bbox':c['bbox']})

def compare_frames(a,b):
    aa=sorted(a.glob('*.png')); bb=sorted(b.glob('*.png')); assert [p.name for p in aa]==[p.name for p in bb]
    changes=[]
    for p in aa:
        x=np.array(Image.open(p).convert('RGBA')); y=np.array(Image.open(b/p.name).convert('RGBA')); assert x.shape==y.shape==(720,1280,4)
        diff=np.abs(x.astype(np.int16)-y.astype(np.int16)); mask=diff.any(axis=2)
        if mask.any():
            coords=np.argwhere(mask); top,left=coords.min(axis=0); bottom,right=coords.max(axis=0)+1; yy,xx=map(int,coords[0])
            changes.append({'name':p.name,'diff_pixels':int(mask.sum()),'max':int(diff.max()),'bbox_exclusive':[int(left),int(top),int(right),int(bottom)],'first_xy':[xx,yy],'reference_rgba':x[yy,xx].tolist(),'actual_rgba':y[yy,xx].tolist()})
    return {'frames':len(aa),'identical':len(aa)-len(changes),'changes':changes}

ref=root/'.local/R017-host-c1-19-final/run-correctness/diag/host-correctness-20261126-221252/frames'
old=root/'.local/R016-host-c1-19/run-correctness/diag/host-correctness-20261126-210423/frames'
mock=root/'.local/R017-mock-fallback3/run-correctness/diag/host-correctness-20261126-220951/frames'
out['cpu_regression']=compare_frames(old,ref)
out['forced_failure']=compare_frames(ref,mock)
build=json.loads((docs/'R017-native-build.json').read_text())
core=Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
out['native_sources']=[{'path':str(core/p),'sha256':sha((core/p).read_bytes()),'matches':sha((core/p).read_bytes())==h} for p,h in build['final_source_hashes'].items()]
lib=Path(build['lib']); b=lib.read_bytes()
out['native_library']={'path':str(lib),'sha256':sha(b),'bytes':len(b),'matches':sha(b)==build['lib_sha256'] and len(b)==build['lib_bytes']}
out['source_findings']={'duplicate_replay_push_sites':[i for i,l in enumerate(decode(source).splitlines(),1) if 'owner.gpuReplay.push(' in l], 'affine_replay_after_projection':True, 'no_claim_of_root_cause_for_LSB':True}
out['verdict']='STOP_R_SPIKE_TWO_ROUNDS_NON_EQUIVALENT_GPU_DEFAULT_OFF'
out['android_frame_csv']='not_run'
(docs/'R017-review-evidence.json').write_text(json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'manifest_ok':all(x['matches'] for x in out['manifest']),'embedded':out['embedded_sources'],'node_exact':sum(x['diff_pixels']==0 for x in out['node_cases']),'gpu_plan_exact':all(x['gpu_equals_plan'] for x in out['node_cases']),'cpu':out['cpu_regression'],'fallback':out['forced_failure'],'native_matches':all(x['matches'] for x in out['native_sources']) and out['native_library']['matches'],'push_sites':out['source_findings']['duplicate_replay_push_sites']},indent=2))
