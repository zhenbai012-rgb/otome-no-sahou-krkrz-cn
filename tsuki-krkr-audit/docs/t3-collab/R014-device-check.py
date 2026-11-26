"""Read-only full RGBA, trace and fixed-trajectory review of the v34 phone ZIP."""
import hashlib
import io
import json
import math
import statistics
import sys
import zipfile
from pathlib import Path

import numpy as np
from PIL import Image

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/'pipeline'))
from verify_shutter_ab import bench_times,drift_times

ZIP=Path('D:/TsukiOtome-R013-Acceptance (1).zip')
sha=lambda b:hashlib.sha256(b).hexdigest()
def fields(line):return dict(x.split('=',1) for x in line.split()[1:] if '=' in x)
out=dict(zip_path=str(ZIP),zip_bytes=ZIP.stat().st_size,zip_sha256=sha(ZIP.read_bytes()),engine_launches=0,user_confirmed_normal_title_with_flag_off=True)
with zipfile.ZipFile(ZIP) as z:
    names=z.namelist();assert len(names)==len(set(names))
    dev=json.loads(z.read('device.json'));out['device']=dev
    assert dev['version_code']==34 and dev['apk_sha256']=='020e4f9bebb3d25898bd8081ab551a017e87cac82d0ac34bd5199f8f1b64434c'
    canon=[n for n in names if n.startswith('accept/')]
    # Exporter carries a second internal/ copy. Canonical runs are counted once.
    for n in canon:
        other='internal/tsuki-integrated/'+n
        if other in names:
            a,b=z.getinfo(n),z.getinfo(other)
            assert (a.CRC,a.file_size)==(b.CRC,b.file_size)
            if not n.endswith('.png'):assert z.read(n)==z.read(other)
    roots={kind:next(n.rsplit('/',1)[0]+'/' for n in canon if n.endswith('-'+kind+'/result.trace.txt')) for kind in ('correctness','fixedab')}
    raw={k:z.read(p+'result.trace.txt').decode('utf-16').splitlines() for k,p in roots.items()}
    for kind,ls in raw.items():
        assert ls[-1].startswith('SD_EOF ') and int(fields(ls[-1])['lines'])==len(ls)
        assert len([l for l in ls if l.startswith('SD_END ')])==1
        assert next(fields(l) for l in ls if l.startswith('SD_END '))['ok']=='1'
        assert not any(l.startswith('SD_FAIL') for l in ls)
        end=next(fields(l) for l in ls if l.startswith('SD_CLEAN '))
        assert all(end[k]=='0' for k in ('planned','owners','temps','singles','screens')) and end['ok']=='1'
        ck=z.read(roots[kind]+'progress.txt').decode('utf-16').splitlines()
        records=[fields(l) for l in ck if l.startswith('SD_CKPT ')]
        assert records[-1]['stage']=='exit' and records[-1]['ok']=='1'
        assert [int(r['seq']) for r in records]==list(range(1,len(records)+1))
    frames={fields(l)['sample']:fields(l) for l in raw['correctness'] if l.startswith('SD_FRAME ')}
    assert len(frames)==71
    pixels=[];hashes=set()
    for sample,f in frames.items():
        pair=[]
        for side in ('a','b'):
            p=roots['correctness']+'frames/'+sample+'_'+side+'.png'
            with Image.open(io.BytesIO(z.read(p))) as im:
                assert im.size==(1280,720)
                pair.append(np.array(im.convert('RGBA')))
        a,b=pair;d=np.abs(a.astype(np.int16)-b.astype(np.int16))
        count=int(np.any(d!=0,axis=2).sum());maximum=d.max(axis=(0,1)).tolist()
        assert count==0 and maximum==[0,0,0,0]
        h=sha(a.tobytes());hashes.add(h)
        pixels.append(dict(sample=sample,diff_pixels=count,max_rgba=maximum,rgba_sha256=h,nontransparent_pixels=int((a[:,:,3]>0).sum())))
    traces=[]
    for n in canon:
        if not n.startswith(roots['correctness']) or '/traces-' not in n:continue
        ls=z.read(n).decode('utf-16').splitlines();assert ls[-1]=='END'
        assert int(ls[0][2:])==len(ls)-2
        for line in ls[1:-1]:
            _,sample,length,rest=line.split('|',3);nchar=int(length)
            a=rest[:nchar];tail=rest[nchar:];assert tail.startswith('|')
            length,b=tail[1:].split('|',1);assert len(b)==int(length) and a==b
            f=frames[sample];assert f['trace_diff']=='0' and f['traceA_len']==f['traceB_len']==str(nchar)
            sections=a.split('#');assert [s[0] for s in sections]==list('NCES')
            for section,key in zip(sections,('nodes','clocks','events','sounds')):
                num=len([x for x in section[1:].split('|') if x])
                assert str(num)==f[key+'A']==f[key+'B']
            traces.append(sample)
    assert len(set(traces))==len(traces)==71 and set(traces)==set(frames)
    out['correctness']=dict(frames=71,traces=142,full_rgba_equal=True,trace_semantics_equal=True,distinct_rgba_frames=len(hashes),pixels=pixels,clean_release_both_runs=True)
    # Rebind controls prove that both paths consumed the replacement, rather
    # than merely agreeing on the same stale source pixels.
    controls=[];pixel_by_sample={p['sample']:p for p in pixels}
    for sample,f in frames.items():
        if not sample.startswith('c4-rebind-'):continue
        cs=[]
        for suffix in ('c1','c2'):
            with Image.open(io.BytesIO(z.read(roots['correctness']+'frames/'+sample+'_'+suffix+'.png'))) as im:
                assert im.size==(1280,720)
                cs.append(sha(im.convert('RGBA').tobytes()))
        revision=int(f['revision']);assert revision in (1,2)
        assert pixel_by_sample[sample]['rgba_sha256']==cs[revision-1]
        controls.append(dict(sample=sample,revision=revision,expected_control=revision,controls_differ=cs[0]!=cs[1]))
    assert len(controls)==6 and any(c['controls_differ'] for c in controls)
    out['correctness']['rebind_controls']=controls
    ps=[fields(l) for l in raw['fixedab'] if l.startswith('SD_BM_PASS ')]
    fr=[fields(l) for l in raw['fixedab'] if l.startswith('SD_BM_FRAME ')]
    assert len(ps)==12 and len(fr)==1062
    for p in ps:
        rr=[r for r in fr if r['seq']==p['seq']]
        times=drift_times() if p['phase']=='drift' else bench_times()
        assert [int(r['n']) for r in rr]==list(range(len(times)))
        assert [int(r['anim_ms']) for r in rr]==times
        assert p['frames']==str(len(times)) and p['planned_after']=='0'
        assert sum(int(r['render_ms']) for r in rr)==int(p['sum_render_ms'])
    formal=[p for p in ps if p['phase']=='formal'];assert ''.join(p['path'] for p in formal)=='ABBAABBA'
    fm={int(p['pass']):p for p in formal};pairs=[]
    for a,b in ((1,2),(4,3),(5,6),(8,7)):
        av,bv=int(fm[a]['sum_render_ms']),int(fm[b]['sum_render_ms'])
        pairs.append(dict(a_pass=a,b_pass=b,a_ms=av,b_ms=bv,ratio=bv/av,reduction=1-bv/av))
    dm=[statistics.median(int(r['render_ms']) for r in fr if r['phase']=='drift' and r['pass']==str(k)) for k in (0,1)]
    assert len({tuple(p[k] for k in ('raster','resize','pixels','loads')) for p in formal})==1
    assert all(p['planned']==('108' if p['path']=='B' else '0') for p in formal)
    assert len({p['cache1'] for p in ps})==1
    percentiles={p:float(np.percentile([int(r['render_ms']) for r in fr if r['phase']=='formal' and r['path']==p],95)) for p in ('A','B')}
    out['benchmark']=dict(passes=ps,points=1062,pairs=pairs,typical_reduction=1-statistics.geometric_mean(p['ratio'] for p in pairs),same_trajectory=True,improved_pairs=sum(p['ratio']<1 for p in pairs),drift_medians=dm,drift=abs(dm[1]-dm[0])/dm[0],pooled_p95_ms=percentiles,cache_bytes=int(ps[0]['cache1']),memory_supported=False,memory_sample=-1)
    log=z.read('logcat.txt').decode('utf8','replace').splitlines()
    out['engine_console']={}
    for kind in ('correctness','fixedab'):
        run=roots[kind].split('/')[1];j=json.loads(z.read(roots[kind]+'run-request.json'))
        matches=[l for l in log if 'TSR_ACCEPT dispatch mode='+kind+' run='+run in l]
        assert len(matches)==1
        pid=matches[0].split()[2]
        process=[l for l in log if len(l.split())>3 and l.split()[2]==pid]
        assert sum('SD_END ok=1 mode='+kind in l for l in process)==1
        assert not any('SD_FAIL' in l or 'exception occured at' in l for l in process)
        out['engine_console'][kind]=dict(pid=int(pid),lines=len(process),sd_end_ok=True,exception_headers=0,explicit_exit_status_not_exported=True)
out['verdict']='A_BELOW_10_PERCENT_KEEP_FALSE_MOVE_B'
(HERE/'R014-device-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps({k:v for k,v in out.items() if k not in ('correctness','benchmark')},ensure_ascii=False,indent=2))
print(json.dumps({k:v for k,v in out['correctness'].items() if k!='pixels'},indent=2))
print(json.dumps({k:v for k,v in out['benchmark'].items() if k!='passes'},indent=2))
