"""Independent read-only R008 device ZIP review. No engine starts or image copies."""
import csv
import hashlib
import importlib.util
import json
import statistics
import sys
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / 'pipeline'))
spec = importlib.util.spec_from_file_location('validator', ROOT / 'pipeline/verify_shutter_android.py')
v = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v)
source = Path('E:/app/uuyc/GameViewer/Download/TsukiOtome-ShutterDiag-R008-23127PN0CC.zip')
target = Path('D:/Dev/TsukiAndroid/shutter-android-diagnostic/R008-android-20261126-1/device-return')
sha = lambda b: hashlib.sha256(b).hexdigest()
out = dict(source=str(source), source_sha256=sha(source.read_bytes()), engine_launches=0)
with zipfile.ZipFile(source) as z:
    names = z.namelist()
    assert len(names) == len(set(names)) and all(v._safe_zip_name(n) for n in names)
    assert sum(i.file_size for i in z.infolist()) < 200_000_000
    receipts = json.loads(z.read('hashes.json'))
    for name, receipt in receipts.items():
        b = z.read(name)
        assert receipt['bytes'] == len(b) and receipt['sha256'] == sha(b), name
    assert all(n in receipts for n in names if n not in ('hashes.json', 'manifest.json'))
    manifest = json.loads(z.read('manifest.json'))
    assert len(manifest['runs']) == 1
    run_id = manifest['runs'][0]
    target.mkdir(parents=True, exist_ok=True)
    marker = target / '.device-import.json'
    if marker.exists():
        assert json.loads(marker.read_text())['sha256'] == out['source_sha256']
    else:
        assert not list(target.iterdir())
        marker.write_text(json.dumps(dict(source=str(source), sha256=out['source_sha256'],
                                          scope='only current run, console metadata; no old PNG copying')), encoding='utf8')
    for name in names:
        if name.startswith(f'runs/{run_id}/') or name.startswith('console/') or name in ('manifest.json', 'hashes.json'):
            p = target / name
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(z.read(name))
identity = manifest['identity']
apk = target.parent / 'TsukiOtome-ShutterDiag-R008-debug.apk'
assert sha(apk.read_bytes()) == manifest['apk_sha256']
with zipfile.ZipFile(apk) as z:
    assert identity == json.loads(z.read('assets/tsuki-shutterdiag/diag-identity.json'))
out['identity_exact_apk'] = True
out['hash_receipts_verified'] = len(receipts)
out['export'] = v.validate_export(source, identity, apk=apk)
run = target / 'runs' / run_id
out['strict_benchmark'] = v.validate_benchmark(run, identity)
lines = v.decode_result(run / 'result.trace.txt')
passes = [v.parse_fields(l) for l in lines if l.startswith('SD_BM_PASS ')]
frames = [v.parse_fields(l) for l in lines if l.startswith('SD_BM_FRAME ')]
by_seq = {}
for frame in frames:
    by_seq.setdefault(int(frame['seq']), []).append(frame)
out['passes'] = []
for p in passes:
    seq = int(p['seq'])
    rows = by_seq[seq]
    costs = [int(f['render_ms']) for f in rows]
    assert sum(costs) == int(p['sum_render_ms']) and len(rows) == int(p['frames'])
    out['passes'].append(dict(seq=seq, phase=p['phase'], path=p['path'], pass_number=int(p['pass']),
        frames=len(rows), sum_ms=sum(costs), median_ms=statistics.median(costs),
        p95_ms=sorted(costs)[round(.95*(len(costs)-1))], max_ms=max(costs),
        wall_ms=int(p['wall_ms']), rs_tex_us=int(p['rs_tex_us']), rs_bytes=int(p['rs_bytes']),
        rs_uploads=int(p['rs_uploads']), rs_frames=int(p['rs_frames']),
        raster=int(p['raster']), resize=int(p['resize']), loads=int(p['loads']),
        upload_cpu_us_over_render_us=int(p['rs_tex_us'])/(sum(costs)*1000),
        planned=int(p['planned']), planned_after=int(p['planned_after'])))
out['formal_trajectory_differences'] = []
for a, b in ((3, 4), (6, 5), (7, 8), (10, 9)):
    ta = [int(f['anim_ms']) for f in by_seq[a]]
    tb = [int(f['anim_ms']) for f in by_seq[b]]
    out['formal_trajectory_differences'].append(dict(a_seq=a, b_seq=b, a_frames=len(ta),
        b_frames=len(tb), exact_same_trajectory=ta==tb,
        note='Different callback counts/times: no fixed-workload speedup from sum ratios'))
drifts = [statistics.median([int(f['render_ms']) for f in by_seq[s]]) for s in (2, 11)]
out['independent_drift'] = dict(medians=drifts, ratio=abs(drifts[1]-drifts[0])/drifts[0])
out['raw_exit_history'] = json.loads((target/'console/app-exit-history.json').read_text())
out['terminal'] = [l for l in lines if l.startswith(('SD_CLEAN ', 'SD_END ', 'SD_BM_DONE '))]
out['import'] = str(target)
out['performance_decision'] = 'No fixed-workload benefit claim; no S/R/C route before segmented costs'
with (target / 'benchmark-raw.csv').open('w', newline='', encoding='utf8') as f:
    writer = csv.DictWriter(f, fieldnames=list(frames[0]))
    writer.writeheader()
    writer.writerows(frames)
(HERE/'R008-device-evidence.json').write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding='utf8')
print(json.dumps({k: val for k,val in out.items() if k not in ('raw_exit_history',)}, ensure_ascii=False, indent=2))
