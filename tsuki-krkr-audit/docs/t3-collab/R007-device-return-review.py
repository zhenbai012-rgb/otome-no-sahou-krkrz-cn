"""Independent review of the user's R007 Xiaomi14 ZIP; never launches an engine."""
import hashlib
import importlib.util
import json
import re
import sys
import zipfile
from datetime import datetime
from pathlib import Path

import numpy as np
from PIL import Image

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'pipeline'))
spec = importlib.util.spec_from_file_location('validator', ROOT / 'pipeline/verify_shutter_android.py')
v = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v)
source = Path('E:/app/uuyc/GameViewer/Download/TsukiOtome-ShutterDiag-R007-23127PN0CC.zip')
target = Path('D:/Dev/TsukiAndroid/shutter-android-diagnostic/device-imports/R007-return-xiaomi14-20261126')
sha = lambda b: hashlib.sha256(b).hexdigest()
out = dict(source=str(source), source_sha256=sha(source.read_bytes()), engine_launches=0)
with zipfile.ZipFile(source) as z:
    names = z.namelist()
    assert len(names) == len(set(names))
    assert all(v._safe_zip_name(n) for n in names)
    assert sum(i.file_size for i in z.infolist()) < 250_000_000
    receipts = json.loads(z.read('hashes.json'))
    out['hash_failures'] = []
    for name, rec in receipts.items():
        data = z.read(name)
        if rec['bytes'] != len(data) or rec['sha256'] != sha(data):
            out['hash_failures'].append(name)
    assert not out['hash_failures']
    assert all(n in receipts for n in names if n not in ('manifest.json', 'hashes.json'))
    target.mkdir(parents=True, exist_ok=True)
    marker = target / '.device-import.json'
    if marker.exists():
        assert json.loads(marker.read_text())['sha256'] == out['source_sha256']
    else:
        assert not list(target.iterdir())
        marker.write_text(json.dumps(dict(source=str(source), sha256=out['source_sha256'])), encoding='utf8')
    z.extractall(target)
    manifest = json.loads(z.read('manifest.json'))
identity = manifest['identity']
out['manifest'] = {k: manifest.get(k) for k in ('device', 'apk_sha256', 'latest_run', 'runs')}
apk = Path('D:/Dev/TsukiAndroid/shutter-android-diagnostic/R007-android-20261126-1/TsukiOtome-ShutterDiag-R007-debug.apk')
assert sha(apk.read_bytes()) == manifest['apk_sha256']
with zipfile.ZipFile(apk) as z:
    actual_identity = json.loads(z.read('assets/tsuki-shutterdiag/diag-identity.json'))
assert identity == actual_identity
out['apk_identity_exact'] = True
out['export_validation'] = v.validate_export(source, identity, apk=apk)
run = target / 'runs' / manifest['latest_run']
out['strict_correctness'] = v.validate_correctness(run, identity)
out['nonterminal_diagnostic'] = v.validate_correctness(run, identity, strict=False)
out['pixel_pairs'] = []
for a in sorted(run.rglob('*_A.png')):
    b = a.with_name(a.name.replace('_A.png', '_B.png'))
    aa = np.asarray(Image.open(a).convert('RGBA')).astype(np.int16)
    bb = np.asarray(Image.open(b).convert('RGBA')).astype(np.int16)
    assert aa.shape == bb.shape == (720, 1280, 4)
    diff = np.abs(aa - bb)
    out['pixel_pairs'].append(dict(sample=a.stem[:-2], diff_pixels=int(np.count_nonzero(np.any(diff, axis=2))),
                                   max_rgba=diff.max(axis=(0, 1)).tolist(), rgba_sha256=sha(aa.astype(np.uint8).tobytes())))
out['pairs'] = len(out['pixel_pairs'])
out['diff_pairs'] = sum(p['diff_pixels'] != 0 for p in out['pixel_pairs'])
assert out['pairs'] == 62 and out['diff_pairs'] == 0
lines = v.decode_result(run / 'result.trace.txt')
out['terminal'] = [l for l in lines if l.startswith(('SD_CB_DONE ', 'SD_CLEAN ', 'SD_END ', 'SD_EOF ', 'SD_IO '))]
progress = (run / 'progress.txt').read_text(encoding='utf16').splitlines()
checkpoints = [v.parse_fields(l) for l in progress if l.startswith('SD_CKPT ')]
out['checkpoint_summary'] = dict(count=len(checkpoints), first=checkpoints[0], last=checkpoints[-1],
                                 elapsed_ms=int(checkpoints[-1]['ticks'])-int(checkpoints[0]['ticks']))
out['frame_render_timing_is_not_benchmark'] = True
request = json.loads((run / 'run-request.json').read_text())
history = json.loads((target / 'console/app-exit-history.json').read_text())['history']
exit_record = json.loads((run / 'process.json').read_text())
start = datetime.fromisoformat(request['requested_at']).timestamp()*1000
out['exit_crosscheck'] = dict(requested_at=request['requested_at'], process=exit_record,
    after_request=exit_record['timestamp_ms'] > start,
    seconds_after_request=(exit_record['timestamp_ms']-start)/1000,
    matching_raw_history=[h for h in history if h['timestamp_ms']==exit_record['timestamp_ms']])
out['import'] = str(target)
(HERE / 'R007-device-return-evidence.json').write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding='utf8')
print(json.dumps({k: val for k, val in out.items() if k not in ('pixel_pairs',)}, ensure_ascii=False, indent=2))
