"""GPT R006 review: APK bytes, real raw pixel/trace data and failure probes; no engine."""
import hashlib,importlib.util,json,re,zipfile
from pathlib import Path
from unittest.mock import patch
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[1]
s=importlib.util.spec_from_file_location('validator',ROOT/'pipeline/verify_shutter_android.py')
m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
round=Path('D:/Dev/TsukiAndroid/shutter-android-diagnostic/R007-android-20261126-1')
sha=lambda b:hashlib.sha256(b).hexdigest()
out={'engine_launches':0,'benchmark_probes':{},'correctness_probes':{}}
apk=round/'TsukiOtome-ShutterDiag-R007-debug.apk';out['apk_sha256']=sha(apk.read_bytes())
with zipfile.ZipFile(apk) as z:
 identity=json.loads(z.read('assets/tsuki-shutterdiag/diag-identity.json'))
 data=z.read('assets/tsuki-shutterdiag/data.xp3')
 out['data_sha256']=sha(data);assert out['data_sha256']==identity['data_xp3_sha256']
 out['native']={n:sha(z.read(n)) for n in z.namelist() if n.endswith('.so')}
 from xp3_reader import XP3Reader
 xp=XP3Reader(data);init=xp.read('AfterInit.tjs').decode('utf16')
 fixture=(ROOT/'android/probe/shutter_android_fixture.tjs').read_text(encoding='utf8')
 out['fixture_embedded']=fixture.replace('\r\n','\n') in init.replace('\r\n','\n');assert out['fixture_embedded']
 assert sha((ROOT/'android/probe/shutter_android_fixture.tjs').read_bytes())==identity['source']['fixture_sha256']
for mode in ('correctness','benchmark'):
 folder=round/'host-evidence'/('correctness-62frames' if mode=='correctness' else 'benchmark-12passes');run=folder/'run';id=json.loads((folder/'diag-identity.json').read_text(encoding='utf8'))
 fn=m.validate_correctness if mode=='correctness' else m.validate_benchmark
 r=fn(run,id);assert r['ok'],r['failures'];out[mode+'_positive']=r
 lines=m.decode_result(run/'result.trace.txt')
 mutations={
 'sticky_failure':lambda x:x+['SD_FAIL injected_failure'],
 'cleanup_error':lambda x:[l.replace('errors=none','errors=release_failed') for l in x],
 }
 if mode=='benchmark':
  mutations.update(frozen_time=lambda x:[re.sub(r'(anim_ms|tick_ms|gap_ms)=\d+',lambda z:z[1]+'=0',l) for l in x],
   negative_render=lambda x:[re.sub(r'render_ms=(\d+)',lambda z:'render_ms=-'+z[1],l) if l.startswith('SD_BM_FRAME ') else re.sub(r'sum_render_ms=(\d+)',lambda z:'sum_render_ms=-'+z[1],l) for l in x],
   duplicate_key=lambda x:[l+' muted=0' if l.startswith('SD_BM_PASS ') else l for l in x])
 else:
  mutations.update(wrong_time=lambda x:[re.sub(r' t=\d+',' t=0',l) for l in x])
 for name,mutate in mutations.items():
  with patch.object(m,'decode_result',return_value=mutate(lines)):
   rr=fn(run,id)
  out[mode+'_probes'][name]={'accepted':rr['ok'],'failures':rr['failures'][:5]};assert not rr['ok']
out['android_device_verified']=False
(HERE/'R007-review-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps({'apk_sha256':out['apk_sha256'],'data_sha256':out['data_sha256'],'fixture_embedded':out['fixture_embedded'],'correctness':{k:out['correctness_positive'].get(k) for k in ('ok','frames','traces','diff_frames','controls')},'benchmark':{k:out['benchmark_positive'].get(k) for k in ('ok','passes','frames')},'all_negative_probes_rejected':True,'engine_launches':0},indent=2))
