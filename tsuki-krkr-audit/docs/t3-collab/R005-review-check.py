"""Independent APK/raw protocol and false-accept review; no engine."""
import hashlib,importlib.util,json,re,tempfile,zipfile
from pathlib import Path
from unittest.mock import patch
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
s=importlib.util.spec_from_file_location('validator',ROOT/'pipeline/verify_shutter_android.py')
m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
m_decode=m.decode_traces
round=Path('D:/Dev/TsukiAndroid/shutter-android-diagnostic/R005-android-20261126-1')
print([str(p.relative_to(round)) for p in (round/'host-protocol').rglob('*') if p.is_file()][:25])
out={'engine_launches':0,'probes':{}}
sha=lambda b:hashlib.sha256(b).hexdigest()
apk=round/'TsukiOtome-ShutterDiag-R005-debug.apk'
out['apk_sha256']=sha(apk.read_bytes())
with zipfile.ZipFile(apk) as z:
 id=json.loads(z.read('assets/tsuki-shutterdiag/diag-identity.json'))
 out['data_sha256']=sha(z.read('assets/tsuki-shutterdiag/data.xp3'))
 out['native']={n:sha(z.read(n)) for n in z.namelist() if n.endswith('.so')}
 out['data_identity_matches']=out['data_sha256']==id['data_xp3_sha256']
with tempfile.TemporaryDirectory(prefix='R005-GPT-',dir='D:/Dev/TsukiAndroid/shutter-android-diagnostic') as tmp:
 p=Path(tmp);lines=m.decode_result(round/'host-protocol/benchmark-result.trace.bmp')
 for name,mutate in {
  'positive':lambda x:x,
  'failure_then_success':lambda x:x+['SD_FAIL injected_failure'],
  'cleanup_error':lambda x:[l.replace('errors=none','errors=release_failed') for l in x],
  'all_times_frozen':lambda x:[re.sub(r'(anim_ms|tick_ms|gap_ms)=\d+',lambda z:z[1]+'=0',l) for l in x],
  'negative_render':lambda x:[re.sub(r'render_ms=(\d+)',lambda z:'render_ms=-'+z[1],l) if l.startswith('SD_BM_FRAME ') else re.sub(r'sum_render_ms=(\d+)',lambda z:'sum_render_ms=-'+z[1],l) for l in x],
  'duplicate_key':lambda x:[l+' muted=0' if l.startswith('SD_BM_PASS ') else l for l in x],
 }.items():
  with patch.object(m,'decode_result',return_value=mutate(lines)):
   r=m.validate_benchmark(p,None)
  out['probes'][name]={'accepted':r['ok'],'failures':r['failures']}
 # Isolate protocol completeness: image comparison is stubbed, no pixel claim.
 clines=m.decode_result(round/'host-protocol/correctness-result.trace.bmp')
 (p/'frames').mkdir()
 for l in clines:
  if l.startswith('SD_FRAME '):
   sample=m.parse_fields(l)['sample']
   for side in ('a','b'):(p/'frames'/f'{sample}_{side}.png').touch()
 for case in m.CASES:(p/f'traces-{case}.bmp').touch()
 def duplicate(x):
  x=list(x);idx=[i for i,l in enumerate(x) if l.startswith('SD_FRAME sample=c1-advance-t1-ec01-')];x[idx[1]]=x[idx[0]];return x
 for name,mutate in {'positive':lambda x:x,'all_times_zero':lambda x:[re.sub(r' t=\d+',' t=0',l) for l in x],'duplicate_sample':duplicate}.items():
  with patch.object(m,'decode_result',return_value=mutate(clines)),patch.object(m,'compare_images',return_value={'equal':True}),patch.object(m,'decode_traces',side_effect=lambda path:m_decode(round/'host-protocol'/path.name)):
   r=m.validate_correctness(p,None)
  out.setdefault('correctness_protocol_probes',{})[name]={'accepted':r['ok'],'failures':r['failures'],'image_comparison_stubbed':True}
(HERE/'R005-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps(out,ensure_ascii=False,indent=2))
