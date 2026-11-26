"""Independent R013 raw trace / fixed-workload / actual APK review; no engine."""
import hashlib
import json
import re
import sys
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT/'pipeline'))
from xp3_reader import XP3Reader
from verify_shutter_ab import bench_times, drift_times

WORK = ROOT/'build/integrated-acceptance'
RAW = WORK/'R013-host-raw'
APK = Path('E:/tsuki-r013-20261126-2/TsukiOtome-Android-0.3.1-r013-Full.apk')
FORMAL = Path('D:/Game/TsukiOtome_Android_Full/0.3.0-integrated/TsukiOtome-Android-0.3.0-Full.apk')
sha = lambda b: hashlib.sha256(b).hexdigest()
def file_sha(p):
    with p.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()
def fields(line):
    return dict(x.split('=',1) for x in line.split()[1:] if '=' in x)
def lines(name):
    return (RAW/name).read_bytes().decode('utf-16').splitlines()

out = dict(engine_launches=0, android_device_verified=False, raw_cases=[], original_pixels_retained=False)
frames = {r['sample']:r for l in lines('correctness.result.trace.txt') if l.startswith('SD_FRAME ') for r in [fields(l)]}
assert len(frames) == 71
for p in sorted(RAW.glob('traces-*.txt')):
    text = p.read_bytes().decode('utf-16').splitlines()
    assert text[-1] == 'END' and len(text)-2 == int(text[0][2:])
    samples=[]
    for line in text[1:-1]:
        _,sample,length,rest=line.split('|',3)
        n=int(length);a=rest[:n];tail=rest[n:];assert tail.startswith('|')
        length,b=tail[1:].split('|',1);assert len(b)==int(length) and a==b
        frame=frames[sample]
        assert frame['trace_diff']=='0' and frame['traceA_len']==frame['traceB_len']==str(n)
        sections=a.split('#');assert [s[0] for s in sections]==list('NCES')
        for s,key in zip(sections,('nodes','clocks','events','sounds')):
            count=len([x for x in s[1:].split('|') if x])
            assert str(count)==frame[key+'A']==frame[key+'B']
        samples.append(sample)
    out['raw_cases'].append(dict(case=p.stem,frames=len(samples),trace_text_sha256=sha('\n'.join(text).encode())))
assert sum(c['frames'] for c in out['raw_cases'])==71
pixel=json.loads((WORK/'R013-host-pixel-compare.json').read_text())
assert pixel['identical']==pixel['pairs']==71 and not pixel['different']
assert all(f['sha_a']==f['sha_b'] and f['size']==[1280,720] for f in pixel['frames'])
out['full_rgba_result_receipt']=dict(pairs=71,sha256=file_sha(WORK/'R013-host-pixel-compare.json'))

bm=lines('fixedab.result.trace.txt')
passes=[fields(l) for l in bm if l.startswith('SD_BM_PASS ')]
points=[fields(l) for l in bm if l.startswith('SD_BM_FRAME ')]
assert len(passes)==12 and len(points)==1062
for p in passes:
    rr=[r for r in points if r['seq']==p['seq']]
    times=drift_times() if p['phase']=='drift' else bench_times()
    assert [int(r['n']) for r in rr]==list(range(len(times)))
    assert [int(r['anim_ms']) for r in rr]==times
    assert p['frames']==str(len(times)) and p['fixed']=='1' and p['planned_after']=='0'
    assert sum(int(r['render_ms']) for r in rr)==int(p['sum_render_ms'])
formal=[p for p in passes if p['phase']=='formal']
assert ''.join(p['path'] for p in formal)=='ABBAABBA'
assert len({tuple(p[k] for k in ('raster','resize','pixels','loads')) for p in formal})==1
assert all(int(p['planned'])==(108 if p['path']=='B' else 0) for p in formal)
out['host_fixed_workload']=dict(passes=12,points=1062,formal_points=100,order='ABBAABBA',same_trajectory=True,same_raster_resize_pixels_loads=True,phone_gain=None)

receipt=json.loads((WORK/'R013-targeted-receipt.json').read_text())
old=json.loads((ROOT/'build/full-content/verified-inputs.json').read_text())['android_script_fingerprint']
with zipfile.ZipFile(APK) as z,zipfile.ZipFile(FORMAL) as f:
    manifest=json.loads(z.read('assets/tsuki/manifest.json'))
    original=json.loads(f.read('assets/tsuki/manifest.json'))
    original_data=next(a for a in original['archives'] if a['name']=='data.xp3')
    arc_results=[]
    for arc in manifest['archives']:
        h=hashlib.sha256();count=0;patch=bytearray()
        for part in arc['parts']:
            with z.open('assets/tsuki/'+part) as stream:
                while b:=stream.read(4*1024*1024):
                    h.update(b);count+=len(b)
                    if arc['name']=='patch.xp3':patch.extend(b)
        assert count==arc['bytes'] and h.hexdigest()==arc['sha256']
        arc_results.append(dict(name=arc['name'],bytes=count,sha256=h.hexdigest()))
        if arc['name']=='data.xp3':
            assert arc['bytes']==original_data['bytes'] and arc['sha256']==original_data['sha256']
        else:
            reader=XP3Reader(patch)
            new={n:sha(reader.read(n)) for n in reader.files}
            assert new==receipt['new']['fingerprint']
            changed=sorted(n for n in old if old[n]!=new[n])
            assert changed==['scenario/first.ks','system/qlie_abmp.ks']
            assert len(new)==849
            # Verify actual new production source is in the delivered patch.
            embedded=reader.read('system/qlie_runtime_config.ks').decode('utf-16')
            source=(ROOT/'krkr/system/qlie_runtime_config.ks').read_text(encoding='utf8')
            assert embedded.replace('\r\n','\n')==source.replace('\r\n','\n')
    natives={}
    for name in ('libkrkrz.so','libSDL3.so','libc++_shared.so'):
        raw=z.read('lib/arm64-v8a/'+name)
        assert raw==f.read('lib/arm64-v8a/'+name)
        natives[name]=sha(raw)
    assert any(b'Ljp/wamsoft/krkrz/AcceptanceResultTail;' in z.read(n)
               for n in z.namelist() if re.fullmatch(r'classes\d*\.dex', n))
out['apk']=dict(path=str(APK),bytes=APK.stat().st_size,sha256=file_sha(APK),archives=arc_results,native_sha256=natives,scripts=849,unchanged_old_scripts=843,review_fix_class_present=True)
out['formal_sha256']=file_sha(FORMAL)
assert out['formal_sha256']=='27fe413414c208094456eb96441309a45ff645d518cb10abda6c17f5c2f189f5'
out['targeted_receipt_sha256']=file_sha(WORK/'R013-targeted-receipt.json')
out['runtime_config_source_sha256']=file_sha(ROOT/'krkr/system/qlie_runtime_config.ks')
(HERE/'R013-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps(out,ensure_ascii=False,indent=2))
