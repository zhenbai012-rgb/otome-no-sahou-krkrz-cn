"""Read-only Xiaomi14 R006 export audit. Does not invent process receipts."""
import hashlib,json,sys
from pathlib import Path
import numpy as np
from PIL import Image
HERE=Path(__file__).resolve().parent;sys.path.insert(0,str(HERE.parents[1]/'pipeline'))
import verify_shutter_android as v
root=Path('D:/Dev/TsukiAndroid/shutter-android-diagnostic/device-imports/R007-xiaomi14-20261126')
manifest=json.loads((root/'manifest.json').read_text(encoding='utf8'))
receipts=json.loads((root/'hashes.json').read_text(encoding='utf8'))
out={'device':manifest['device'],'apk_sha256':manifest['apk_sha256'],'hash_failures':[],
     'source':json.loads((root/'.device-import.json').read_text(encoding='utf8')),'runs':[]}
for name,r in receipts.items():
 p=root/name
 if not p.is_file() or p.stat().st_size!=r['bytes'] or hashlib.sha256(p.read_bytes()).hexdigest()!=r['sha256']:out['hash_failures'].append(name)
for rid in manifest['runs']:
 run=root/'runs'/rid;req=json.loads((run/'run-request.json').read_text(encoding='utf8'))
 record={'run':rid,'mode':req['mode'],'process_receipt':(run/'process.json').exists(),'console':(run/'krkr.console.log').exists(),'result_exists':(run/'result.trace.bmp').is_file()}
 if record['result_exists']:
  lines=v.decode_result(run/'result.trace.bmp');record['end']=[x for x in lines if x.startswith(('SD_END ','SD_CLEAN '))]
  record['protocol_analysis_only']=v.validate_benchmark(run,manifest['identity'],strict=False)
  record['passes']=[v.parse_fields(x) for x in lines if x.startswith('SD_BM_PASS ')]
 else:
  diffs=[]
  for a in sorted(run.glob('frames/*_A.png')):
   b=a.with_name(a.name.replace('_A.png','_B.png'));aa=np.array(Image.open(a).convert('RGBA'));bb=np.array(Image.open(b).convert('RGBA'));r=v.compare_rgba(aa,bb)
   diffs.append({'sample':a.name[:-6],'equal':r['equal'],'diff_pixels':r['diff_pixels'],'max_rgba':r['max_rgba'],'first_diff_xy':r['first_diff_xy']})
  record.update(image_pairs=len(diffs),diff_pairs=sum(not d['equal'] for d in diffs),pixels=diffs,trace_files=len(list(run.glob('traces-*.bmp'))),status='incomplete_no_terminal')
 out['runs'].append(record)
out['android_correctness_pass']=False;out['performance_decision']='withheld_pending_complete_correctness_and_terminal_evidence'
(HERE/'R007-device-evidence.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf8')
print(json.dumps({'hash_failures':out['hash_failures'],'runs':[{k:r[k] for k in r if k not in ('passes','pixels','protocol_analysis_only')} for r in out['runs']],'benchmark_protocol_debug':out['runs'][0].get('protocol_analysis_only')},ensure_ascii=False,indent=2))
