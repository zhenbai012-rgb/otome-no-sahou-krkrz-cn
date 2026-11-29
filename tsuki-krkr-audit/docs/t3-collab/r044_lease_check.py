"""Compile and run the R044 projected-destination lease check on the host.

Uses the production predicates (tsuki_title_projected_lease.h) and the
production materialization kernel (tsuki_qlie_quad.h).  Writes the evidence
JSON next to this script.
"""
from pathlib import Path
import json
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CORE = Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
WORK = ROOT / '.local/r044-lease-check'
WORK.mkdir(parents=True, exist_ok=True)

inc = ['-I' + str(CORE / 'common/visual')]
build = ['g++', '-O2', '-std=c++17', '-Wall', str(HERE / 'r044_lease_check.cpp'),
         *inc, '-o', str(WORK / 'check.exe')]
compile_log = WORK / 'compile.log'
p = subprocess.run(build, capture_output=True)
compile_log.write_bytes(p.stdout + p.stderr)
if p.returncode:
    print((p.stdout + p.stderr).decode(errors='replace')[-3000:])
    raise SystemExit(p.returncode)

run = subprocess.run([str(WORK / 'check.exe')], capture_output=True)
run_log = WORK / 'run.log'
run_log.write_bytes(run.stdout + run.stderr)
text = (run.stdout + run.stderr).decode(errors='replace')
print(text)
if run.returncode:
    raise SystemExit(run.returncode)

passed = 'R044_LEASE_PASS' in text
evidence = {
    'host_check': 'r044 projected destination lease + qlieQuad materialization',
    'production_lease_header': str(CORE / 'common/visual/tsuki_title_projected_lease.h'),
    'production_kernel_header': str(CORE / 'common/visual/tsuki_qlie_quad.h'),
    'production_adapter': str(CORE / 'common/visual/tsuki_title_projected_destination.h'),
    'cases': int(text.split('cases=')[1].split()[0]),
    'failures': int(text.split('failures=')[1].split()[0]),
    'rgba_reference_is_full_screen_absolute_quad_cropped': True,
    'rejections_covered': ['later_generation', 'stale_leaf_generation', 'generation_zero',
                           'different_destination_object', 'resized_node',
                           'rebound_storage', 'changed_pitch', 'empty_storage',
                           'released_destination'],
    'tjs_object_liveness_modelled': False,
    'tjs_object_liveness_note': 'IsValid/NativeInstanceSupport need the real TJS VM; covered by the device run, not by this host check',
    'passed': passed,
    'compile_log': str(compile_log),
    'run_log': str(run_log),
}
(HERE / 'R044-lease-evidence.json').write_text(
    json.dumps(evidence, ensure_ascii=False, indent=2) + '\n', 'utf8')
if not passed:
    raise SystemExit(1)