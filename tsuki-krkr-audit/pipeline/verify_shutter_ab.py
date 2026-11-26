"""R003 shutter reference/planned measurement runner.

Modes are isolated processes:
  --selftest                 comparator and failure-path negative controls
  --mode smoke               one 2-frame end-to-end readiness/exit case
  --mode correctness         full RGBA + events/clock/nodes on fixed cases
  --mode benchmark           render-only A-B-B-A passes with warmup and drift
  --mode profile             explicitly not_run (no production probes added)

The validator is content-based. correctness.json is not trusted by itself:
benchmark re-parses the complete case/frame/trace manifest, binds source,
payload and selftest identities, and refuses to start an engine on any
mismatch. Every failure marker is sticky; a later success cannot overwrite it.

R003 closes the failure paths found by the independent R002 review: one shared
core-record contract is used by both the live validator and the benchmark gate;
the selftest receipt must contain the complete fixed case set with truthful
per-case exit codes; benchmark READY/BEGIN/cleanup/cache/loads/RSS semantics are
parsed instead of counted; trace contents are archived per round so declared
N/C/E/S counts can be re-verified; and input fingerprints are re-read at the
before/after boundaries instead of being served from the build cache.

R004 keeps the same R003-1 schema and adds three targeted boundary negatives:
a mid-run input change must leave the pre-run manifest intact (CLI non-zero,
complete=false), a frame clock summary that disagrees with its trace/archive
clock count must be rejected, and an archive whose A/B per-path receipts are
self-consistent but whose semantic texts differ must be rejected.
"""
import argparse
import copy
import csv
import hashlib
import json
import os
import random
import re
import shutil
import statistics
import struct
import subprocess
import sys
import threading
import time
import uuid
from datetime import datetime, timedelta, timezone
from pathlib import Path

import numpy as np
import psutil

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / 'pipeline'))
from full_payload import collect, thin_host, ROOT  # noqa: E402
from host_process import write_split_test_xp3, wait_engine  # noqa: E402
from portable_scripts import encode_unicode_scripts  # noqa: E402
from build_qlie_effect_assets import tjs  # noqa: E402
from stage_android_probe import PC_DATA  # noqa: E402
from xp3_reader import XP3Reader  # noqa: E402
from PIL import Image  # noqa: E402

SCHEMA = 'R003-1'
CONTRACT = Path('D:/Dev/TsukiAndroid/shutter-ab-contract')
BASE_ROOT = Path('D:/Dev/TsukiAndroid').resolve()
FIXTURE = AUDIT / 'android/probe/shutter_ab_fixture.tjs'
PRODUCTION = AUDIT / 'krkr/system/qlie_abmp.ks'
ABMP_SOURCE = AUDIT / 'build/fidelity/abmp-source.json'
ENGINE = ROOT / 'runtime/run/tvpwin32.exe'
RASTER = ROOT / 'runtime/run/plugin/qlieRaster.dll'
TASK_DOC = AUDIT / 'docs/t3-collab/R012-task-dsh-2026-11-26.md'
R002_TASK = AUDIT / 'docs/t3-collab/R002-task-dsh-2026-11-26.md'
R002_REPORT = AUDIT / 'docs/t3-collab/R002-report-2026-11-26.md'
R002_REVIEW = AUDIT / 'docs/t3-collab/R002-review-2026-11-26.md'
R002_REVIEW_EVIDENCE = AUDIT / 'docs/t3-collab/R002-review-evidence.json'
R003_REPORT = AUDIT / 'docs/t3-collab/R003-report-2026-11-26.md'
R003_ARTIFACTS = AUDIT / 'docs/t3-collab/R003-artifacts.json'
STATE_DOC = AUDIT / 'docs/t3-collab/state.json'
R001_REPORT = AUDIT / 'docs/t3-collab/R001-report-2026-11-26.md'
R001_REVIEW = AUDIT / 'docs/t3-collab/R001-review-2026-11-26.md'
R001_ZIP = AUDIT / 'docs/t3-collab/R001-original-evidence.zip'
R002_ZIP = AUDIT / 'docs/t3-collab/R002-original-evidence.zip'
PRODUCTION_SHA = '751a179e041de1c81545a4972857448751a4c262101cbcf22ab60bf58b5299d2'
PRODUCTION_BASELINE_SHA = '0cf64c6f80e492ea712de548a63952d642f8fd67c664ad48631c8139569666a5'
PRODUCTION_EXPECTED_SOURCE = ('R012 production candidate: qlie_abmp.ks at task 7f2560a / source baseline f4901e5; '
                              'default-false TsukiShutterPlanned + QABMP.setPlannedEnabled; planned functions byte-identical '
                              '(particlesPlanned 2d60dcd0..., particleLeafFast 0f90805c...)')
R001_ZIP_SHA = '56ab611cee45e3a94cd4e72e353f02022952ac9ba7605ae7e3638044f5fcb550'
R002_ZIP_SHA = '85c51813874d461b1e8523565ac8baa1187fb7eb21c33887736580932e9c587b'

TIMES = [0, 16, 33, 100, 250, 499, 500, 999, 1000, 1249, 1250, 1500, 1999, 2000, 2749, 2750, 2999, 3000, 3001]
IMAGE_A = 'dpng_fixed/data2/画像/bg/ec01.png'
IMAGE_B = 'dpng_fixed/data12/画像/bg/乙女理論_アイキャッチ.png'
IDENTITY = [1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0]
MATRIX_TINT = [1, 0, 0, 0, 1, 0, 0, 0, 1, 40, 25, 0]
TINT = [210, 190, 255, 255]
ADD = [8, 0, 4]
LONG_FRAME_MS = 1000.0 / 30.0
PERMISSION = 'acpRegistry'
PROVIDER = 'deepseek-harness'
REQUESTED_MODEL = ['qw', 'deepseek-v4.1-flash-1017']
BJT = timezone(timedelta(hours=8))
SESSION_START = datetime.now(BJT).replace(microsecond=0).isoformat()
PAIRS = [(1, 2), (4, 3), (5, 6), (8, 7)]
KEY_PAYLOAD = ['system/qlie_abmp.ks', 'system/qlie_abmp_data.tjs', 'system/qlie_transitions.ks',
               'system/qlie_reader.ks', 'system/sysbuttons.ks', 'scenario/first.ks']
_HEX64 = re.compile(r'^[0-9a-f]{64}$')


def now_bj():
    return datetime.now(BJT).isoformat(timespec='seconds')


def sha256_bytes(data):
    return hashlib.sha256(data).hexdigest()


def sha256_path(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(4 * 1024 * 1024), b''):
            h.update(chunk)
    return h.hexdigest()


def canonical_sha(value):
    return sha256_bytes(json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(',', ':')).encode('utf8'))


def random_table(seed):
    rng = random.Random(seed)
    return [rng.randrange(0, 1 << 24) for _ in range(1024)]


def table_sha(table):
    return sha256_bytes(b''.join(struct.pack('<I', v) for v in table))


_ALPHABET = None


def source_alphabet():
    """Every character a semantic source key may contain, as a stable string.

    TJS strings have no charCodeAt in this engine, so the fixture encodes each
    character as a base36 index into this alphabet. The alphabet is bound in
    input_manifest.json and must stay deterministic.
    """
    global _ALPHABET
    if _ALPHABET is not None:
        return _ALPHABET
    chars = {chr(c) for c in range(32, 127)}
    roots = [PC_DATA / 'dpng_fixed'] + sorted(PC_DATA.glob('data*'))
    for root in roots:
        if not root.is_dir():
            continue
        for path in root.rglob('*'):
            chars.update(path.name)
            chars.update(path.suffix)
    for name in ('abmp-source.json',):
        path = AUDIT / 'build/fidelity' / name
        if path.is_file():
            chars.update(path.read_text(encoding='utf8'))
    _ALPHABET = ''.join(sorted(chars))
    if len(_ALPHABET) > 36 * 36 * 36:
        raise ValueError('source alphabet too large for the 3-character encoding')
    return _ALPHABET


def decode_source(encoded, alphabet=None):
    alphabet = alphabet or source_alphabet()
    if encoded is None or encoded == '' or encoded == '!!!':
        return None
    if len(encoded) % 3:
        return None
    out = []
    for i in range(0, len(encoded), 3):
        try:
            index = int(encoded[i:i + 3], 36)
        except ValueError:
            return None
        if index >= len(alphabet):
            return None
        out.append(alphabet[index])
    return ''.join(out)


def bench_times():
    values = {int(k * 1000 / 30 + 0.5) for k in range(91)}
    values.update({0, 100, 250, 499, 500, 999, 1000, 1249, 1250, 1500, 1999, 2000, 2749, 2750, 2999, 3000})
    return sorted(v for v in values if 0 <= v <= 3000)


def drift_times():
    return [int(k * 1000 / 30 + 0.5) for k in range(31)]


def bench_plan():
    plan = [dict(phase='warmup', **{'pass': 0}, path='A'), dict(phase='warmup', **{'pass': 0}, path='B'),
            dict(phase='drift', **{'pass': 0}, path='A')]
    for index, path in enumerate('ABBAABBA', start=1):
        plan.append(dict(phase='formal', **{'pass': index}, path=path))
    plan.append(dict(phase='drift', **{'pass': 1}, path='A'))
    return plan


def cases():
    t1, t2 = random_table(0x5A17E001), random_table(0x5A17E002)
    base = dict(matrix=IDENTITY, rgba=[255, 255, 255, 255], add=[0, 0, 0], image_b='', rebind_index=-1, seek=0,
                replace_all=False)
    out = [
        dict(base, case_id='c1-advance-t1-ec01', kind='advance', table_id='T1', table=t1,
             image_a=IMAGE_A, times=list(TIMES)),
        dict(base, case_id='c2-advance-t2-idea', kind='advance', table_id='T2', table=t2,
             image_a=IMAGE_B, times=list(TIMES), matrix=MATRIX_TINT, rgba=TINT, add=ADD),
        dict(base, case_id='c3-seek-t2-ec01', kind='advance', table_id='T2', table=t2,
             image_a=IMAGE_A, times=[0, 500, 1500, 3000, 0, 250, 1250, 500, 3000, 16], seek=1),
        dict(base, case_id='c4-rebind-t1', kind='rebind', table_id='T1', table=t1,
             image_a=IMAGE_A, image_b=IMAGE_B, times=[0, 750, 1500, 750, 1500, 3000], rebind_index=2,
             replace_all=True),
        dict(base, case_id='c5-cancel-t1', kind='cancel', table_id='T1', table=t1,
             image_a=IMAGE_A, times=[0, 300, 900]),
        dict(base, case_id='c6-replace-all-t1', kind='advance', table_id='T1', table=t1,
             image_a=IMAGE_A, times=[0, 500, 1500, 3000], replace_all=True),
        dict(base, case_id='c7-toggle-t1', kind='toggle', table_id='T1', table=t1,
             image_a=IMAGE_A, times=[0, 250, 500, 750, 1000, 1500, 2000, 2500, 3000]),
    ]
    return out, {'T1': t1, 'T2': t2}


def revision_for(case, index, reenter):
    if case['kind'] != 'rebind' or reenter:
        return 0
    return 2 if index >= int(case['rebind_index']) else 1


def expected_frames(case):
    frames = []
    for i, t in enumerate(case['times']):
        frames.append(dict(case_id=case['case_id'], sample_id=f"{case['case_id']}-{i:02d}", idx=i, time=t, reenter=0,
                           revision=revision_for(case, i, False), kind=case['kind']))
    if case['kind'] == 'cancel':
        frames.append(dict(case_id=case['case_id'], sample_id=f"{case['case_id']}-reenter", idx='reenter', time=0, reenter=1,
                           revision=0, kind='cancel'))
    return frames


def expected_traces(frame):
    return [(frame['sample_id'], 'A'), (frame['sample_id'], 'B')]


# --------------------------------------------------------------- safe workspace
def _is_link(path):
    try:
        if Path(path).is_symlink():
            return True
        if hasattr(Path(path), 'is_junction') and Path(path).is_junction():
            return True
    except OSError:
        return True
    return False


def _ensure_under_contract(path, allow_root=False):
    resolved = Path(path).resolve()
    contract = CONTRACT.resolve()
    if resolved == contract:
        if not allow_root:
            raise ValueError(f'Refusing contract root itself: {path}')
        return resolved
    if not resolved.is_relative_to(contract):
        raise ValueError(f'Path escapes controlled contract root: {path}')
    current = contract
    for part in resolved.relative_to(contract).parts:
        current = current / part
        if _is_link(current):
            raise ValueError(f'Refusing junction/symlink in controlled path: {current}')
    return resolved


def _round_marker(path):
    return Path(path) / '.shutter-ab-round.json'


def _selftest_root():
    return (CONTRACT / '_selftest').resolve()


def _ensure_selftest_base(path):
    resolved = _ensure_under_contract(path)
    if resolved.parent != _selftest_root():
        raise ValueError(f'selftest dir must be a direct child of {_selftest_root()}: {path}')
    marker = _round_marker(resolved)
    if not marker.is_file():
        raise ValueError(f'selftest dir lacks marker: {resolved}')
    data = json.loads(marker.read_text(encoding='utf8'))
    if data.get('schema') != SCHEMA or data.get('role') != 'selftest':
        raise ValueError(f'selftest dir marker mismatch: {resolved}')
    return resolved


def _ensure_selftest_child(path):
    resolved = Path(path).resolve()
    base = _ensure_selftest_base(resolved.parent)
    if resolved == base or not resolved.is_relative_to(base):
        raise ValueError(f'selftest child must stay inside marked base: {path}')
    return resolved


def read_round(path, role=None):
    resolved = _ensure_under_contract(path)
    marker = _round_marker(resolved)
    if not marker.is_file():
        raise ValueError(f'Not a marked shutter-ab round: {resolved}')
    data = json.loads(marker.read_text(encoding='utf8'))
    if data.get('schema') != SCHEMA:
        raise ValueError(f'Round schema mismatch: {resolved}')
    if role and data.get('role') != role:
        raise ValueError(f'Round role {data.get("role")} != {role}: {resolved}')
    return resolved, data


def new_round(prefix, role):
    CONTRACT.mkdir(parents=True, exist_ok=True)
    round_id = f"{prefix}-{datetime.now(BJT).strftime('%Y%m%d-%H%M%S')}-{uuid.uuid4().hex[:8]}"
    path = CONTRACT / round_id
    path.mkdir(parents=True)
    marker = dict(schema=SCHEMA, round=round_id, role=role, created=now_bj(),
                  task=str(TASK_DOC), task_sha256=sha256_path(TASK_DOC) if TASK_DOC.is_file() else None)
    _round_marker(path).write_text(json.dumps(marker, ensure_ascii=False, indent=2), encoding='utf8')
    return path


def prepare_workdir(run_dir, round_dir, role):
    round_dir, _ = read_round(round_dir)
    resolved = _ensure_under_contract(run_dir)
    if not resolved.is_relative_to(round_dir) or resolved == round_dir:
        raise ValueError(f'Work dir must stay inside its marked round: {resolved}')
    marker = resolved / '.shutter-ab-work.json'
    if resolved.exists():
        if not marker.is_file():
            raise ValueError(f'Refusing to overwrite unmarked work dir: {resolved}')
        data = json.loads(marker.read_text(encoding='utf8'))
        if data.get('schema') != SCHEMA or data.get('round') != round_dir.name:
            raise ValueError(f'Refusing work dir with foreign marker: {resolved}')
        shutil.rmtree(resolved)
    (resolved / 'frames').mkdir(parents=True)
    (resolved / 'userdata').mkdir()
    marker.write_text(json.dumps(dict(schema=SCHEMA, round=round_dir.name, role=role, created=now_bj()),
                                 ensure_ascii=False), encoding='utf8')
    return resolved


def retain_rounds(keep=2, protect=None):
    if not CONTRACT.is_dir():
        return []
    protected = Path(protect).resolve() if protect else None
    candidates = []
    for path in CONTRACT.iterdir():
        if not path.is_dir():
            continue
        marker = _round_marker(path)
        if not marker.is_file():
            continue
        try:
            data = json.loads(marker.read_text(encoding='utf8'))
        except ValueError:
            continue
        if data.get('schema') != SCHEMA:
            continue
        candidates.append((marker.stat().st_mtime, path))
    candidates.sort(key=lambda item: item[0], reverse=True)
    ordered = [path for _, path in candidates]
    if protected is not None and protected in [p.resolve() for p in ordered]:
        ordered = [p for p in ordered if p.resolve() != protected]
        ordered.insert(0, protected)
    removed = []
    for old in ordered[keep:]:
        try:
            resolved, _ = read_round(old)
            shutil.rmtree(resolved)
            removed.append(str(old))
        except ValueError:
            continue
    return removed


# --------------------------------------------------------------------- payload
_PAYLOAD = None
_PAYLOAD_INFO = None
_PAYLOAD_BUILD = None
_SOURCE_SHA = {}


def invalidate_input_caches():
    """Drop every cached input identity.

    R002 could compare an old cached payload/source hash against itself. Every
    before/after boundary and every gate now calls this explicitly, so the
    hashes are recomputed from the files that are on disk at that moment.
    """
    global _PAYLOAD, _PAYLOAD_INFO, _PAYLOAD_BUILD, _SOURCE_SHA
    _PAYLOAD = None
    _PAYLOAD_INFO = None
    _PAYLOAD_BUILD = None
    _SOURCE_SHA = {}


def build_payload(refresh=False):
    global _PAYLOAD
    if refresh:
        invalidate_input_caches()
    if _PAYLOAD is not None:
        return dict(_PAYLOAD)
    files = thin_host(collect(), prelude='global.TsukiSkipTitle=true;\n')
    first = files['scenario/first.ks'].decode('utf16')
    anchor = '[call storage="system/qlie_system.ks"]'
    if first.count(anchor) != 1:
        raise ValueError('first.ks system-module anchor not unique')
    first = first.replace(anchor, anchor + '[eval exp="global.SHAB_SYSTEM_READY=true"]')
    if first.count('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]') != 1:
        raise ValueError('first.ks main-call anchor not unique')
    first = first.replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]', '[s]')
    first = first.replace('[eval exp="global.QTitle.open(true)"]', '[s]')
    ready_at = first.index('[eval exp="global.SHAB_SYSTEM_READY=true"]')
    stop_at = first.find('[s]', ready_at)
    if stop_at < 0 or ready_at > stop_at:
        raise ValueError('readiness marker is not before the controlled stop')
    files['scenario/first.ks'] = first.encode('utf8')
    _PAYLOAD = files
    return dict(files)


def payload_info(refresh=False):
    global _PAYLOAD_BUILD, _PAYLOAD_INFO
    if refresh:
        invalidate_input_caches()
    if _PAYLOAD_INFO is not None:
        return dict(_PAYLOAD_INFO)
    files = build_payload()
    encoded = dict(files)
    encode_unicode_scripts(encoded)
    hashes = {}
    for name in KEY_PAYLOAD:
        raw = encoded.get(name)
        if raw is None:
            raise ValueError('missing key payload: ' + name)
        hashes[name] = sha256_bytes(raw if isinstance(raw, bytes) else raw.read_bytes())
    first = files['scenario/first.ks'].decode('utf8')
    info = dict(
        key_hashes=hashes,
        first_ks_sha256=hashes['scenario/first.ks'],
        production_payload_sha256=hashes.get('system/qlie_abmp.ks'),
        ready_marker=first.count('global.SHAB_SYSTEM_READY=true'),
        controlled_stop=first.count('[s]'),
        startup_patch='system/qlie_system.ks -> [eval SHAB_SYSTEM_READY] before first [s]',
        audio_mute_prelude_sha256=sha256_bytes(
            b'global.TsukiHostMuted=true;WaveSoundBuffer.globalVolume=0;'
            b'if(WaveSoundBuffer.globalVolume!=0)throw "Host audio mute failed";'
            b'Debug.message("HOST_AUDIO_MUTED final mixer=0; decoding and channel volume unchanged");\n'),
        shared_assets=dict(path=str(BASE_ROOT / 'probe/full-content/assets.xp3'),
                           exists=(BASE_ROOT / 'probe/full-content/assets.xp3').is_file(),
                           bytes=(BASE_ROOT / 'probe/full-content/assets.xp3').stat().st_size if (BASE_ROOT / 'probe/full-content/assets.xp3').is_file() else None,
                           manifest_sha256=sha256_path(BASE_ROOT / 'probe/full-content/assets-manifest.json') if (BASE_ROOT / 'probe/full-content/assets-manifest.json').is_file() else None),
        payload_sha256=canonical_sha(hashes),
    )
    _PAYLOAD_INFO = info
    return dict(info)


def payload():
    files = dict(build_payload())
    return files


# ------------------------------------------------------------------ identities
def image_info(storage):
    path = PC_DATA / storage
    with Image.open(path) as image:
        size = list(image.size)
    return dict(storage=storage, path=str(path), bytes=path.stat().st_size,
                sha256=sha256_path(path), decoded_size=size)


def input_inputs(refresh=False):
    all_cases, tables = cases()
    info = payload_info(refresh=refresh)
    return dict(
        schema=SCHEMA,
        task=dict(path=str(TASK_DOC), sha256=sha256_path(TASK_DOC) if TASK_DOC.is_file() else None,
                  lines=len(TASK_DOC.read_text(encoding='utf8').splitlines()) if TASK_DOC.is_file() else None),
        r001=dict(report=str(R001_REPORT), review=str(R001_REVIEW), zip=str(R001_ZIP),
                  zip_sha256=sha256_path(R001_ZIP) if R001_ZIP.is_file() else None,
                  zip_expected=R001_ZIP_SHA),
        r002=dict(task=str(R002_TASK), report=str(R002_REPORT), review=str(R002_REVIEW),
                  review_evidence=str(R002_REVIEW_EVIDENCE), zip=str(R002_ZIP),
                  zip_sha256=sha256_path(R002_ZIP) if R002_ZIP.is_file() else None,
                  zip_expected=R002_ZIP_SHA),
        source=dict(runner=str(Path(__file__)), runner_sha256=sha256_path(Path(__file__)),
                    fixture=str(FIXTURE), fixture_sha256=sha256_path(FIXTURE),
                    production=str(PRODUCTION), production_sha256=sha256_path(PRODUCTION),
                    production_expected=PRODUCTION_SHA,
                    production_expected_source=PRODUCTION_EXPECTED_SOURCE,
                    production_baseline_sha256=PRODUCTION_BASELINE_SHA,
                    production_unchanged=(sha256_path(PRODUCTION) == PRODUCTION_SHA),
                    abmp_source=str(ABMP_SOURCE), abmp_source_sha256=sha256_path(ABMP_SOURCE),
                    engine=str(ENGINE), engine_sha256=sha256_path(ENGINE),
                    raster=str(RASTER), raster_sha256=sha256_path(RASTER)),
        tables={name: dict(seed=hex(seed), count=len(table), sha256=table_sha(table))
                for (name, seed), table in zip([('T1', 0x5A17E001), ('T2', 0x5A17E002)], [tables['T1'], tables['T2']])},
        images={k: image_info(v) for k, v in [('A', IMAGE_A), ('B', IMAGE_B)]},
        cases=[dict(case_id=c['case_id'], kind=c['kind'], table_id=c['table_id'],
                    table_sha256=table_sha(c['table']), image_a=c['image_a'], image_a_sha256=image_info(c['image_a'])['sha256'],
                    image_b=c['image_b'], image_b_sha256=image_info(c['image_b'])['sha256'] if c['image_b'] else None,
                    times=c['times'], rebind_index=c['rebind_index'], seek=c['seek'],
                    matrix=c['matrix'], rgba=c['rgba'], add=c['add']) for c in all_cases],
        correctness_times=TIMES,
        source_alphabet=dict(count=len(source_alphabet()), sha256=sha256_bytes(source_alphabet().encode('utf8')),
                             encoding='tjs base36 index into sorted character alphabet; 3 chars per source character'),
        benchmark=dict(times=bench_times(), drift_times=drift_times(), plan=bench_plan(), table_id='T1',
                       image=IMAGE_A, image_sha256=image_info(IMAGE_A)['sha256']),
        payload=info,
        scope=dict(production_module_untouched=False, production_candidate=True,
                   production_selector='global.TsukiShutterPlanned / global.QABMP.setPlannedEnabled',
                   production_scope_key='1be2e8efa5133184d067155f', planned_default=False,
                   planned_default_after=False, apk_built=False,
                   android_device_tested=False, native_or_gpu_added=False),
    )


def input_sha():
    return canonical_sha(input_inputs())


def write_manifest(round_dir, name='input_manifest.json', refresh=False):
    data = dict(schema=SCHEMA, generated=now_bj(), inputs=input_inputs(refresh=refresh))
    path = Path(round_dir) / name
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return path, data


def load_manifest(round_dir, name='input_manifest.json'):
    path = Path(round_dir) / name
    if not path.is_file():
        raise ValueError(f'missing {name}')
    data = json.loads(path.read_text(encoding='utf8'))
    if data.get('schema') != SCHEMA:
        raise ValueError(f'{name} schema mismatch')
    return data


# ---------------------------------------------------------------- engine runner
class EngineRun:
    def __init__(self, run_dir, proc, log_path, sampler, duration, timed_out, pass_rss):
        self.run_dir = run_dir
        self.proc = proc
        self.log_path = log_path
        self.sampler = sampler
        self.duration = duration
        self.timed_out = timed_out
        self.pass_rss = pass_rss

    @property
    def returncode(self):
        return self.proc.returncode


class RssSampler(threading.Thread):
    def __init__(self, pid, interval=0.1):
        super().__init__(daemon=True)
        self.pid = pid
        self.interval = interval
        self.samples = []
        self.stop_event = threading.Event()
        self.latest = None
        self.peak = 0

    def run(self):
        try:
            proc = psutil.Process(self.pid)
        except psutil.Error:
            return
        while not self.stop_event.is_set():
            try:
                rss = proc.memory_info().rss
                self.latest = rss // 1024
                self.peak = max(self.peak, self.latest)
                self.samples.append((time.monotonic(), self.latest))
            except psutil.Error:
                break
            self.stop_event.wait(self.interval)

    def stop(self):
        self.stop_event.set()
        self.join(timeout=2)


def run_engine(round_dir, run_dir, config, timeout, label):
    run_dir = prepare_workdir(run_dir, round_dir, label)
    files = payload()
    files['AfterInit.tjs'] = b'global.SHAB=' + tjs(config).encode('utf8') + b';\n' + FIXTURE.read_bytes()
    encode_unicode_scripts(files)
    exe = run_dir / 'shutterab.exe'
    shutil.copy2(ENGINE, exe)
    shutil.copytree(ROOT / 'runtime/run/plugin', run_dir / 'plugin')
    write_split_test_xp3(run_dir / 'data.xp3', files)
    patch = run_dir / 'patch.xp3'
    patch_sha = sha256_path(patch)
    reader = XP3Reader(patch.read_bytes())
    payload_hashes = {name: sha256_bytes(reader.read(name)) for name in KEY_PAYLOAD if name in reader.files}
    log_path = run_dir / 'stdout.txt'
    pass_rss = []
    proc = subprocess.Popen(
        [str(exe), '-readencoding=Shift_JIS', '-datapath=' + str(run_dir / 'userdata')],
        cwd=run_dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        creationflags=subprocess.CREATE_NO_WINDOW)
    sampler = RssSampler(proc.pid)
    sampler.start()
    stream = proc.stdout

    def reader_thread():
        with log_path.open('wb') as out:
            for raw in iter(stream.readline, b''):
                out.write(raw)
                out.flush()
                text = raw.decode('cp932', 'replace')
                if 'BM_PASS ' in text or 'CB_FRAME ' in text:
                    pass_rss.append((text.strip(), sampler.latest))

    thread = threading.Thread(target=reader_thread, daemon=True)
    thread.start()
    started = time.monotonic()
    timed_out = False
    try:
        wait_engine(proc, timeout)
    except subprocess.TimeoutExpired:
        timed_out = True
        proc.terminate()
        try:
            proc.wait(15)
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait(10)
    duration = time.monotonic() - started
    thread.join(timeout=10)
    sampler.stop()
    try:
        stream.close()
    except OSError:
        pass
    log_text = log_path.read_bytes().decode('cp932', errors='replace')
    proc_info = dict(label=label, pid=proc.pid,
                     command=[str(exe), '-readencoding=Shift_JIS', '-datapath=' + str(run_dir / 'userdata')],
                     cwd=str(run_dir), returncode=proc.returncode, timed_out=timed_out,
                     duration_s=round(duration, 3), log=str(log_path), log_sha256=sha256_path(log_path),
                     host_audio_muted=('HOST_AUDIO_MUTED' in log_text),
                     host_exception_count=log_text.count('An exception occured at'),
                     host_finalize_exception=('An exception occured at buttonlayer.tjs' in log_text),
                     peak_rss_kb=sampler.peak, rss_samples_kb=len(sampler.samples),
                     patch_sha256=patch_sha, payload_hashes=payload_hashes,
                     fixture_sha256=sha256_path(FIXTURE),
                     startup_patch='system/qlie_system.ks -> readiness eval before first [s]',
                     muted_line=next((line.strip() for line in log_text.splitlines() if 'SHAB_READY' in line), None))
    (run_dir / 'proc.json').write_text(json.dumps(proc_info, ensure_ascii=False, indent=2), encoding='utf8')
    for name in ('data.xp3', 'patch.xp3', 'shutterab.exe'):
        (run_dir / name).unlink(missing_ok=True)
    shutil.rmtree(run_dir / 'plugin', ignore_errors=True)
    return EngineRun(run_dir, proc, log_path, sampler, duration, timed_out, pass_rss), log_text, proc_info


# ------------------------------------------------------------------- parsing
def parse_fields(line):
    fields = {}
    duplicates = []
    for match in re.finditer(r'(\w+)=([^\s]*)', line):
        key = match.group(1)
        if key in fields:
            duplicates.append(key)
        fields[key] = match.group(2)
    return fields, duplicates


def lines_with(log, token):
    return [(index, line) for index, line in enumerate(log.splitlines()) if token in line]


def one_line(log, token, failures, code):
    hits = lines_with(log, token)
    if len(hits) != 1:
        failures.append(f'{code}: {token} count={len(hits)}')
        return None
    return hits[0]


def require_int(fields, key, failures, code, minimum=None):
    value = fields.get(key)
    if value is None or value == '':
        failures.append(f'{code}: missing {key}')
        return None
    try:
        number = int(value)
    except ValueError:
        failures.append(f'{code}: non-integer {key}={value}')
        return None
    if minimum is not None and number < minimum:
        failures.append(f'{code}: {key}={number} < {minimum}')
        return None
    return number


# ---------------------------------------------------------------- BMP / traces
def load_bmp32(path):
    raw = Path(path).read_bytes()
    if len(raw) < 54 or raw[:2] != b'BM':
        raise ValueError('not a BMP: ' + str(path))
    offset = struct.unpack_from('<I', raw, 10)[0]
    width, height = struct.unpack_from('<ii', raw, 18)
    planes, bpp = struct.unpack_from('<HH', raw, 26)
    compression = struct.unpack_from('<I', raw, 30)[0]
    if planes != 1 or bpp != 32 or compression != 0:
        raise ValueError(f'unsupported BMP32 {path}: planes={planes} bpp={bpp} compression={compression}')
    if width <= 0 or height == 0:
        raise ValueError('bad BMP dimensions')
    stride = ((width * 4 + 3) // 4) * 4
    rows = abs(height)
    if offset + stride * rows > len(raw):
        raise ValueError('truncated BMP32')
    arr = np.frombuffer(raw, dtype=np.uint8, count=rows * stride, offset=offset).reshape(rows, stride)
    arr = arr[:, :width * 4].reshape(rows, width, 4)
    if height > 0:
        arr = arr[::-1]
    return np.ascontiguousarray(arr[:, :, [2, 1, 0, 3]])


def write_bmp32(path, rgba):
    rgba = np.ascontiguousarray(rgba)
    rows, width = rgba.shape[:2]
    body = np.ascontiguousarray(rgba[::-1][:, :, [2, 1, 0, 3]]).tobytes()
    header = b'BM' + struct.pack('<IHHI', 54 + len(body), 0, 0, 54)
    header += struct.pack('<IiiHHIIiiII', 40, width, rows, 1, 32, 0, len(body), 2835, 2835, 0, 0)
    Path(path).write_bytes(header + body)


TRACE_ALPHA = ''.join(chr(c) for c in range(32, 127))


def _source_sha(name, refresh=False):
    if refresh or name not in _SOURCE_SHA:
        path = PC_DATA / name
        _SOURCE_SHA[name] = dict(path=str(path), bytes=path.stat().st_size, sha256=sha256_path(path))
    return _SOURCE_SHA[name]


def trace_hash(text):
    h = 5381
    for ch in text:
        code = TRACE_ALPHA.find(ch)
        if code < 0:
            code = 0
        h = (h * 33 + code) & 0x7fffffff
    return h


def write_trace_bmp(path, text):
    n = len(text)
    width = 256
    height = max(1, int(np.ceil(n / 3.0 / width)))
    pixels = np.zeros((height, width, 4), dtype=np.uint8)
    pixels[..., 3] = 255
    for index, ch in enumerate(text):
        code = TRACE_ALPHA.find(ch)
        if code < 0:
            code = 0
        pixel = index // 3
        y, x = divmod(pixel, width)
        pixels[y, x, index % 3] = code
    write_bmp32(path, pixels)


def decode_trace_file(path, nbytes, expected_hash):
    pixels = load_bmp32(path)
    raw = pixels[:, :, :3].tobytes()
    if nbytes < 0 or nbytes > len(raw):
        raise ValueError('trace byte count exceeds bitmap capacity')
    text = ''.join(TRACE_ALPHA[b] if b < len(TRACE_ALPHA) else ' ' for b in raw[:nbytes])
    if trace_hash(text) != expected_hash:
        raise ValueError('trace hash mismatch')
    return text


def parse_kv(item):
    out = {}
    for part in item.split(';'):
        if not part:
            continue
        if '=' not in part:
            raise ValueError(f'trace item field without =: {part}')
        key, value = part.split('=', 1)
        if key in out:
            raise ValueError(f'duplicate trace field {key}')
        out[key] = value
    return out


def parse_trace_text(text):
    sections = text.split('#')
    if len(sections) != 4:
        raise ValueError(f'trace sections {len(sections)}')
    tags = [s[:1] for s in sections]
    if tags != ['N', 'C', 'E', 'S']:
        raise ValueError(f'trace tags {tags}')
    def items(section):
        body = section[1:]
        return [x for x in body.split('|') if x] if body else []
    nodes = [parse_kv(x) for x in items(sections[0])]
    clocks = [parse_kv(x) for x in items(sections[1])]
    events = [parse_kv(x) for x in items(sections[2])]
    sounds = [parse_kv(x) for x in items(sections[3])]
    return nodes, clocks, events, sounds


def compare_rgba(a, b):
    if a.shape != b.shape:
        return dict(equal=False, reason='size', diff_pixels=None, max_rgba=None, first_diff_xy=None,
                    a_sha256=None, b_sha256=None)
    equal = np.array_equal(a, b)
    if equal:
        return dict(equal=True, diff_pixels=0, max_rgba=[0, 0, 0, 0], first_diff_xy=None,
                    a_value=None, b_value=None, a_sha256=sha256_bytes(a.tobytes()), b_sha256=sha256_bytes(b.tobytes()))
    delta = a.astype(np.int16) - b.astype(np.int16)
    mask = np.any(delta != 0, axis=2)
    diff_pixels = int(mask.sum())
    max_rgba = [int(np.abs(delta[..., c]).max()) for c in range(4)]
    ys, xs = np.nonzero(mask)
    x0, y0 = int(xs[0]), int(ys[0])
    return dict(equal=False, diff_pixels=diff_pixels, max_rgba=max_rgba, first_diff_xy=[x0, y0],
                a_value=[int(v) for v in a[y0, x0]], b_value=[int(v) for v in b[y0, x0]],
                a_sha256=sha256_bytes(np.ascontiguousarray(a).tobytes()),
                b_sha256=sha256_bytes(np.ascontiguousarray(b).tobytes()))


def _inside(base, relative):
    path = (Path(base) / relative).resolve()
    if not path.is_relative_to(Path(base).resolve()):
        raise ValueError(f'trace path escapes run dir: {relative}')
    return path


def _valid_sha(value):
    return isinstance(value, str) and bool(_HEX64.match(value))


def _count_value(value):
    return isinstance(value, int) and not isinstance(value, bool)


def _group_failures(record, key, code):
    """Shared constraint for clock/event/sound count groups."""
    failures = []
    group = record.get(key)
    if not isinstance(group, dict):
        return [f'{code}: {key} missing']
    for field in ('equal', 'count_a', 'count_b'):
        if field not in group:
            failures.append(f'{code}: {key}.{field} missing')
    if group.get('equal') is not True:
        failures.append(f'{code}: {key}.equal not true')
    ca, cb = group.get('count_a'), group.get('count_b')
    if not _count_value(ca) or not _count_value(cb):
        failures.append(f'{code}: {key} counts not integers')
    else:
        if ca < 0 or cb < 0:
            failures.append(f'{code}: {key} negative count')
        if ca != cb:
            failures.append(f'{code}: {key} counts differ {ca}/{cb}')
    return failures


def core_frame_failures(record, spec, case, code):
    """The single core-record contract used by both validator and gate.

    A frame is only acceptable when the semantic record itself is complete:
    full-screen RGBA equality with zero diff and non-empty equal hashes, node
    count/order/hash equality, explicit clock/event/sound counts that are equal,
    and a per-path trace receipt whose declared and parsed N/C/E/S counts agree.
    """
    failures = []
    if not isinstance(record, dict):
        return [f'{code}: frame record missing']

    diff = record.get('diff')
    if not isinstance(diff, dict):
        failures.append(f'{code}: diff missing')
    else:
        for field in ('equal', 'diff_pixels', 'max_rgba', 'first_diff_xy', 'a_sha256', 'b_sha256'):
            if field not in diff:
                failures.append(f'{code}: diff.{field} missing')
        if diff.get('equal') is not True:
            failures.append(f'{code}: diff.equal not true')
        dp = diff.get('diff_pixels')
        if not _count_value(dp) or dp != 0:
            failures.append(f'{code}: diff_pixels={dp!r} != 0')
        max_rgba = diff.get('max_rgba')
        if not (isinstance(max_rgba, list) and len(max_rgba) == 4
                and all(_count_value(v) and v == 0 for v in max_rgba)):
            failures.append(f'{code}: max_rgba={max_rgba!r} != [0,0,0,0]')
        if diff.get('first_diff_xy') is not None:
            failures.append(f'{code}: first_diff_xy not empty')
        a_sha, b_sha = diff.get('a_sha256'), diff.get('b_sha256')
        if not _valid_sha(a_sha) or not _valid_sha(b_sha):
            failures.append(f'{code}: diff image hashes missing/malformed')
        elif a_sha != b_sha:
            failures.append(f'{code}: diff image hashes differ')

    nodes = record.get('nodes')
    if not isinstance(nodes, dict):
        failures.append(f'{code}: nodes missing')
    else:
        for field in ('equal', 'count_a', 'count_b', 'sha256_a', 'sha256_b'):
            if field not in nodes:
                failures.append(f'{code}: nodes.{field} missing')
        if nodes.get('equal') is not True:
            failures.append(f'{code}: nodes.equal not true')
        ca, cb = nodes.get('count_a'), nodes.get('count_b')
        if not _count_value(ca) or not _count_value(cb):
            failures.append(f'{code}: node counts not integers')
        else:
            if ca < 0 or cb < 0:
                failures.append(f'{code}: node count negative')
            if ca != cb:
                failures.append(f'{code}: node counts differ {ca}/{cb}')
        ha, hb = nodes.get('sha256_a'), nodes.get('sha256_b')
        if not _valid_sha(ha) or not _valid_sha(hb):
            failures.append(f'{code}: node hashes missing/malformed')
        elif ha != hb:
            failures.append(f'{code}: node hashes differ')

    for key in ('clock', 'events', 'sounds'):
        failures.extend(_group_failures(record, key, code))

    traces = record.get('traces')
    if not isinstance(traces, dict):
        failures.append(f'{code}: traces missing')
    else:
        for path in ('A', 'B'):
            entry = traces.get(path)
            label = f'{code}/{path}'
            if not isinstance(entry, dict):
                failures.append(f'{label}: trace receipt missing')
                continue
            for field in ('nodes', 'clocks', 'events', 'sounds'):
                if not _count_value(entry.get(field)) or entry.get(field) < 0:
                    failures.append(f'{label}: trace {field} count missing/negative')
            if not _count_value(entry.get('bytes')) or entry.get('bytes') <= 0:
                failures.append(f'{label}: trace bytes missing/zero')
            if not _valid_sha(entry.get('text_sha256')):
                failures.append(f'{label}: trace text hash missing/malformed')
            declared = entry.get('declared')
            if not isinstance(declared, dict):
                failures.append(f'{label}: declared N/C/E/S missing')
            else:
                for field in ('nodes', 'clocks', 'events', 'sounds'):
                    if not _count_value(declared.get(field)):
                        failures.append(f'{label}: declared {field} missing')
                    elif declared.get(field) != entry.get(field):
                        failures.append(f'{label}: declared {field} {declared.get(field)} != parsed {entry.get(field)}')
            if isinstance(nodes, dict):
                if entry.get('nodes') != nodes.get(f'count_{"a" if path == "A" else "b"}'):
                    failures.append(f'{label}: trace nodes != frame nodes count')
            for key in ('clocks', 'events', 'sounds'):
                group = record.get('clock' if key == 'clocks' else key)
                if isinstance(group, dict) and entry.get(key) != group.get(f'count_{"a" if path == "A" else "b"}'):
                    failures.append(f'{label}: trace {key} != frame {key} count')

    planned_a = record.get('planned_a')
    planned_b = record.get('planned_b')
    if not _count_value(planned_a) or planned_a != 0:
        failures.append(f'{code}: planned_a={planned_a!r} != 0')
    if not _count_value(planned_b) or planned_b < 0:
        failures.append(f'{code}: planned_b missing/negative')

    if case.get('kind') == 'rebind' and spec.get('reenter') == 0:
        rebind = record.get('rebind')
        if not isinstance(rebind, dict):
            failures.append(f'{code}: rebind control result missing')
        else:
            for field in ('after', 'matches_expected_control', 'diff_pixels', 'first_diff_xy'):
                if field not in rebind:
                    failures.append(f'{code}: rebind.{field} missing')
            if rebind.get('matches_expected_control') is not True:
                failures.append(f'{code}: rebind control mismatch')
            if rebind.get('diff_pixels') != 0:
                failures.append(f'{code}: rebind diff_pixels={rebind.get("diff_pixels")!r}')
            if rebind.get('first_diff_xy') is not None:
                failures.append(f'{code}: rebind first_diff_xy not empty')
            expected_after = spec.get('revision', 0) >= 2
            if rebind.get('after') is not expected_after:
                failures.append(f'{code}: rebind after={rebind.get("after")!r} != {expected_after}')
    return failures


def write_trace_archive(run_dir, records):
    path = Path(run_dir) / 'trace-records.ndjson.gz'
    import gzip
    with gzip.open(path, 'wt', encoding='utf8') as handle:
        for item in records:
            handle.write(json.dumps(item, ensure_ascii=False, sort_keys=True) + '\n')
    return dict(file='trace-records.ndjson.gz', sha256=sha256_path(path), bytes=path.stat().st_size,
                records=len(records))


def verify_trace_archive(run_dir, archive, expected_frames, frames_by_id, failures, code):
    """Re-read the archived raw trace text and re-verify declared N/C/E/S."""
    if not isinstance(archive, dict):
        failures.append(f'{code}: trace archive receipt missing')
        return
    path = _inside(run_dir, archive.get('file', ''))
    if not path.is_file():
        failures.append(f'{code}: trace archive missing')
        return
    if sha256_path(path) != archive.get('sha256'):
        failures.append(f'{code}: trace archive hash mismatch')
    import gzip
    items = []
    try:
        with gzip.open(path, 'rt', encoding='utf8') as handle:
            for line in handle:
                if line.strip():
                    items.append(json.loads(line))
    except (OSError, ValueError) as exc:
        failures.append(f'{code}: trace archive unreadable {exc}')
        return
    wanted = [(f['sample_id'], p) for f in expected_frames for p in ('A', 'B')]
    if len(items) != len(wanted):
        failures.append(f'{code}: trace archive records {len(items)}/{len(wanted)}')
    index = {}
    for item in items:
        key = (item.get('sample'), item.get('path'))
        if key in index:
            failures.append(f'{code}: trace archive duplicate {key[0]}/{key[1]}')
        index[key] = item
    for frame in expected_frames:
        sample = frame['sample_id']
        a_item, b_item = index.get((sample, 'A')), index.get((sample, 'B'))
        if a_item is not None and b_item is not None and a_item.get('text') != b_item.get('text'):
            failures.append(f'{code}: trace archive A/B semantics differ {sample}')
        for path_name in ('A', 'B'):
            sample = frame['sample_id']
            item = index.get((sample, path_name))
            if item is None:
                failures.append(f'{code}: trace archive missing {sample}/{path_name}')
                continue
            record = frames_by_id.get(sample) or {}
            receipt = (record.get('traces') or {}).get(path_name) or {}
            if item.get('case') != frame.get('case_id') or str(item.get('idx')) != str(frame.get('idx')) \
                    or str(item.get('t')) != str(frame.get('time')) or str(item.get('reenter')) != str(frame.get('reenter')):
                failures.append(f'{code}: trace archive identity {sample}/{path_name}')
            for field in ('nodes', 'clocks', 'events', 'sounds'):
                if item.get(field) != receipt.get(field):
                    failures.append(f'{code}: trace archive {field} {sample}/{path_name}')
            text = item.get('text')
            if not isinstance(text, str):
                failures.append(f'{code}: trace archive text missing {sample}/{path_name}')
                continue
            if sha256_bytes(text.encode('utf8')) != receipt.get('text_sha256'):
                failures.append(f'{code}: trace archive text hash {sample}/{path_name}')
            try:
                nodes, clocks, events, sounds = parse_trace_text(text)
            except ValueError as exc:
                failures.append(f'{code}: trace archive parse {sample}/{path_name} {exc}')
                continue
            counts = dict(nodes=len(nodes), clocks=len(clocks), events=len(events), sounds=len(sounds))
            for field, value in counts.items():
                if value != receipt.get(field):
                    failures.append(f'{code}: trace archive parsed {field} {sample}/{path_name} {value}')
            declared = (receipt.get('declared') or {})
            for field, value in counts.items():
                if declared.get(field) != value:
                    failures.append(f'{code}: trace declared {field} {sample}/{path_name}')


def _validate_trace(trace, expected_frame, frame_fields, failures, code_prefix):
    sample = trace.get('sample')
    path = trace.get('path')
    if sample != expected_frame['sample_id'] or path not in ('A', 'B'):
        failures.append(f'{code_prefix}: wrong sample/path {sample}/{path}')
    expected_idx = expected_frame['idx']
    actual_idx = trace.get('idx')
    if str(expected_idx) != str(actual_idx):
        failures.append(f'{code_prefix}: idx {actual_idx} != {expected_idx}')
    if trace.get('case') != expected_frame.get('case_id'):
        failures.append(f'{code_prefix}: case {trace.get("case")}')
    if str(trace.get('t')) != str(expected_frame['time']):
        failures.append(f'{code_prefix}: t {trace.get("t")} != {expected_frame["time"]}')
    if str(trace.get('reenter')) != str(expected_frame['reenter']):
        failures.append(f'{code_prefix}: reenter {trace.get("reenter")}')
    node_count = int(trace.get('nodes', -1))
    frame_nodes = frame_fields.get('nodes_a' if path == 'A' else 'nodes_b')
    if frame_nodes is None or node_count != int(frame_nodes):
        failures.append(f'{code_prefix}: nodes {node_count} != frame {frame_nodes}')
    if trace.get('bytes') is None or trace.get('hash') is None or not trace.get('file'):
        failures.append(f'{code_prefix}: missing bytes/hash/file')
        return None
    trace_path = _inside(Path(trace['_run_dir']), trace['file'])
    if not trace_path.is_file():
        failures.append(f'{code_prefix}: missing trace file')
        return None
    try:
        text = decode_trace_file(trace_path, int(trace['bytes']), int(trace['hash']))
        nodes, clocks, events, sounds = parse_trace_text(text)
    except (ValueError, OSError) as exc:
        failures.append(f'{code_prefix}: trace decode {exc}')
        return None
    declared = {}
    for name, parsed in (('nodes', nodes), ('clocks', clocks), ('events', events), ('sounds', sounds)):
        if trace.get(name) is None:
            failures.append(f'{code_prefix}: CB_TRACE missing {name} count')
            declared[name] = None
            continue
        try:
            declared[name] = int(trace[name])
        except ValueError:
            failures.append(f'{code_prefix}: CB_TRACE non-integer {name}')
            declared[name] = None
            continue
        if declared[name] != len(parsed):
            failures.append(f'{code_prefix}: declared {name} {declared[name]} != parsed {len(parsed)}')
    if len(nodes) != node_count:
        failures.append(f'{code_prefix}: trace node count {len(nodes)} != {node_count}')
    for index, node in enumerate(nodes):
        for key in ('n', 'src', 'rev', 'w', 'h', 'rect', 'mat', 'o', 'b'):
            if key not in node:
                failures.append(f'{code_prefix}: node {index} missing {key}')
        if node.get('n') != str(index):
            failures.append(f'{code_prefix}: node order {node.get("n")} != {index}')
        src = node.get('src', '')
        if src == 'unknown' or not src:
            failures.append(f'{code_prefix}: node {index} unresolved source')
        else:
            kind, _, rest = src.partition(':')
            if kind not in ('image', 'paint', 'layer', 'test'):
                failures.append(f'{code_prefix}: node {index} unknown source kind {kind}')
            if kind in ('image', 'paint', 'layer'):
                segments = rest.split(':')
                decoded = [decode_source(part) for part in segments]
                if not decoded[0]:
                    failures.append(f'{code_prefix}: node {index} empty source identity')
                for part, value in zip(segments, decoded):
                    if value is None:
                        failures.append(f'{code_prefix}: node {index} malformed source identity')
        try:
            if int(node.get('rev', '-1')) < 0:
                failures.append(f'{code_prefix}: node {index} negative revision')
            if int(node.get('w', '0')) <= 0 or int(node.get('h', '0')) <= 0:
                failures.append(f'{code_prefix}: node {index} bad size')
            rect = [int(v) for v in node.get('rect', '').split(',')]
            if len(rect) != 4:
                failures.append(f'{code_prefix}: node {index} bad rect')
            mat = [float(v) for v in node.get('mat', '').split(',')]
            if len(mat) != 12:
                failures.append(f'{code_prefix}: node {index} bad matrix')
            int(node.get('o', '-1'))
            int(node.get('b', '-1'))
        except ValueError:
            failures.append(f'{code_prefix}: node {index} numeric field')
    trace_path.unlink(missing_ok=True)
    receipt = dict(nodes=len(nodes), clocks=len(clocks), events=len(events), sounds=len(sounds),
                   declared=declared, bytes=int(trace['bytes']),
                   text_sha256=sha256_bytes(text.encode('utf8')))
    payload = dict(sample=sample, path=path, case=expected_frame.get('case_id'), idx=expected_frame['idx'],
                   t=expected_frame['time'], reenter=expected_frame['reenter'], text=text, **receipt)
    return dict(nodes=nodes, clocks=clocks, events=events, sounds=sounds, receipt=receipt, archive=payload)


# ------------------------------------------------------------------ validators
def validate_correctness_run(run_dir, expected, log, proc_info):
    run_dir = Path(run_dir)
    failures = []
    checks = {}
    case = expected['case']

    def fail(code, detail):
        failures.append(f'{code}: {detail}')

    if proc_info.get('timed_out'):
        fail('timeout', 'engine timed out')
    if proc_info.get('returncode') != 0:
        fail('engine_exit', f"returncode={proc_info.get('returncode')}")
    if 'HOST_AUDIO_MUTED' not in log:
        fail('audio_mute', 'missing HOST_AUDIO_MUTED')
    if proc_info.get('host_exception_count', 0) != 0 or log.count('An exception occured at') != 0:
        fail('host_exception', f"count={max(proc_info.get('host_exception_count', 0), log.count('An exception occured at'))}")
    mode_line = one_line(log, 'SHAB_MODE ', failures, 'mode_marker')
    if mode_line:
        mode_fields, dups = parse_fields(mode_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_MODE ' + ','.join(dups))
        if mode_fields.get('case') != case['case_id']:
            fail('mode_case', str(mode_fields.get('case')))
        if mode_fields.get('muted') != '1':
            fail('audio_mute', 'SHAB_MODE muted!=1')
    ready_line = one_line(log, 'SHAB_READY ', failures, 'ready_marker')
    if ready_line:
        rf, dups = parse_fields(ready_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_READY')
        if rf.get('ready') != '1' or rf.get('system_ready') != '1' or rf.get('muted') != '1':
            fail('ready_state', ready_line[1][:200])
    begin_line = one_line(log, 'CB_BEGIN ', failures, 'begin_marker')
    if begin_line:
        bf, dups = parse_fields(begin_line[1])
        if dups:
            fail('duplicate_key', 'CB_BEGIN')
        if bf.get('case') != case['case_id']:
            fail('begin_case', str(bf.get('case')))
    if 'SHAB_FAIL' in log:
        fail('fail_marker', 'SHAB_FAIL present')
    clean_hits = lines_with(log, 'SHAB_CLEAN ')
    if len(clean_hits) > 1:
        fail('cleanup_duplicate', f'{len(clean_hits)} SHAB_CLEAN markers')
    clean_line = one_line(log, 'SHAB_CLEAN ', failures, 'cleanup_missing')
    clean_pos = None
    if clean_line:
        cf, dups = parse_fields(clean_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_CLEAN')
        if cf.get('ok') != '1':
            fail('cleanup_failed', clean_line[1][:240])
        if cf.get('owners') != '0':
            fail('cleanup_owners', str(cf.get('owners')))
        if cf.get('temps') != '0':
            fail('cleanup_temps', str(cf.get('temps')))
        if cf.get('planned') != '0':
            fail('planned_restore', str(cf.get('planned')))
        if cf.get('singles') != '0':
            fail('cleanup_singles', str(cf.get('singles')))
        if 'errors' not in cf:
            fail('cleanup_errors', 'errors field missing')
        elif cf.get('errors', '') != '':
            fail('cleanup_errors', cf.get('errors'))
        clean_pos = clean_line[0]
    done_line = one_line(log, 'CB_DONE ', failures, 'done_missing')
    done_pos = None
    if done_line:
        df, dups = parse_fields(done_line[1])
        if dups:
            fail('duplicate_key', 'CB_DONE')
        if df.get('muted') != '1':
            fail('audio_mute', 'CB_DONE muted!=1')
        if df.get('planned') != '0':
            fail('planned_restore', 'CB_DONE planned!=0')
        done_pos = done_line[0]
    exit_line = one_line(log, 'SHAB_EXIT ', failures, 'exit_marker')
    exit_pos = None
    if exit_line:
        ef, dups = parse_fields(exit_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_EXIT')
        if ef.get('requested') != '1' or ef.get('exit') != '0':
            fail('exit_state', exit_line[1][:200])
        exit_pos = exit_line[0]
    if clean_pos is not None and done_pos is not None and clean_pos > done_pos:
        fail('marker_order', 'SHAB_CLEAN after CB_DONE')
    if done_pos is not None and exit_pos is not None and done_pos > exit_pos:
        fail('marker_order', 'CB_DONE after SHAB_EXIT')

    frame_lines = lines_with(log, 'CB_FRAME ')
    frames = []
    seen = set()
    for index, line in frame_lines:
        fields, dups = parse_fields(line)
        if dups:
            fail('duplicate_key', 'CB_FRAME ' + ','.join(dups))
        sample = fields.get('sample')
        if not sample:
            fail('frame_malformed', line[:200])
            continue
        if sample in seen:
            fail('duplicate_sample', sample)
            continue
        seen.add(sample)
        frames.append(fields)
    expected_frames_list = expected['frames']
    expected_ids = [f['sample_id'] for f in expected_frames_list]
    actual_ids = [f['sample'] for f in frames]
    if actual_ids != expected_ids:
        missing = [s for s in expected_ids if s not in actual_ids]
        extra = [s for s in actual_ids if s not in expected_ids]
        if missing:
            fail('frame_missing', ','.join(missing))
        if extra:
            fail('frame_extra', ','.join(extra))
        if not missing and not extra:
            fail('frame_order', 'actual order differs from manifest')
    if not frames:
        fail('no_frames', 'no structured CB_FRAME lines')
    checks['expected_frames'] = len(expected_ids)
    checks['actual_frames'] = len(actual_ids)

    # Build the exact trace manifest before parsing traces.
    expected_trace_keys = []
    for frame in expected_frames_list:
        expected_trace_keys.extend([(frame['sample_id'], 'A'), (frame['sample_id'], 'B')])
    traces = {}
    trace_duplicates = []
    for _, line in lines_with(log, 'CB_TRACE '):
        fields, dups = parse_fields(line)
        if dups:
            fail('duplicate_key', 'CB_TRACE ' + ','.join(dups))
        key = (fields.get('sample'), fields.get('path'))
        if key in traces:
            trace_duplicates.append(key)
            fail('duplicate_trace', f'{key[0]}/{key[1]}')
            continue
        fields['_run_dir'] = str(run_dir)
        traces[key] = fields
    if trace_duplicates:
        checks['duplicate_traces'] = len(trace_duplicates)
    missing_traces = [key for key in expected_trace_keys if key not in traces]
    extra_traces = [key for key in traces if key not in expected_trace_keys]
    if missing_traces:
        fail('trace_missing', ','.join(f'{s}/{p}' for s, p in missing_traces))
    if extra_traces:
        fail('trace_extra', ','.join(f'{s}/{p}' for s, p in extra_traces))
    checks['expected_traces'] = len(expected_trace_keys)
    checks['actual_traces'] = len(traces)

    out_frames = []
    diff_dir = run_dir / 'diffs'
    kept_diffs = 0
    total_planned_b = 0
    total_node_records = 0
    total_event_records = 0
    total_sound_records = 0
    trace_archive_records = []
    for spec in expected_frames_list:
        sid = spec['sample_id']
        frame = next((f for f in frames if f.get('sample') == sid), None)
        record = dict(sample_id=sid, time=spec['time'], reenter=spec['reenter'], revision=spec['revision'])
        if frame is None:
            out_frames.append(record)
            continue
        frame['case_id'] = case['case_id']
        if frame.get('case') != case['case_id']:
            fail('frame_case', f'{sid} {frame.get("case")}')
        if str(frame.get('t')) != str(spec['time']):
            fail('frame_time', f'{sid} {frame.get("t")} != {spec["time"]}')
        if str(frame.get('idx')) != str(spec['idx']):
            fail('frame_idx', f'{sid} {frame.get("idx")} != {spec["idx"]}')
        if str(frame.get('reenter')) != str(spec['reenter']):
            fail('frame_reenter', f'{sid} {frame.get("reenter")}')
        if str(frame.get('kind')) != str(case['kind']):
            fail('frame_kind', f'{sid} {frame.get("kind")}')
        if str(frame.get('revision')) != str(spec['revision']):
            fail('frame_revision', f'{sid} {frame.get("revision")} != {spec["revision"]}')
        times = {}
        for key, code in (('render_a_ms', 'render_a'), ('snapshot_a_ms', 'snap_a'),
                          ('render_b_ms', 'render_b'), ('snapshot_b_ms', 'snap_b')):
            value = require_int(frame, key, failures, f'{code}:{sid}', minimum=0)
            times[key] = value
        record.update(times)
        planned_a = require_int(frame, 'planned_a', failures, f'planned_a:{sid}', minimum=0)
        planned_b = require_int(frame, 'planned_b', failures, f'planned_b:{sid}', minimum=0)
        if planned_a is None or planned_b is None:
            out_frames.append(record)
            continue
        if planned_a != 0:
            fail('planned_a', f'{sid} {planned_a}')
        record.update(dict(planned_a=planned_a, planned_b=planned_b))
        total_planned_b += planned_b
        nodes_a = require_int(frame, 'nodes_a', failures, f'nodes_a:{sid}', minimum=0)
        nodes_b = require_int(frame, 'nodes_b', failures, f'nodes_b:{sid}', minimum=0)
        record.update(dict(nodes_a=nodes_a, nodes_b=nodes_b))
        apath = _inside(run_dir, frame.get('a', ''))
        bpath = _inside(run_dir, frame.get('b', ''))
        if not apath.is_file():
            fail('image_missing', f'{sid} A')
            record['missing'] = 'A'
            out_frames.append(record)
            continue
        if not bpath.is_file():
            fail('image_missing', f'{sid} B')
            record['missing'] = 'B'
            out_frames.append(record)
            continue
        try:
            a = load_bmp32(apath)
            b = load_bmp32(bpath)
        except ValueError as exc:
            fail('image_decode', f'{sid} {exc}')
            out_frames.append(record)
            continue
        if a.shape != (720, 1280, 4):
            fail('image_size', f'{sid} A {a.shape}')
        if b.shape != (720, 1280, 4):
            fail('image_size', f'{sid} B {b.shape}')
        diff = compare_rgba(a, b)
        record['diff'] = {k: diff[k] for k in ('equal', 'diff_pixels', 'max_rgba', 'first_diff_xy',
                                               'a_value', 'b_value', 'a_sha256', 'b_sha256') if k in diff}
        if not diff['equal']:
            fail('pixel_diff', f'{sid} diff={diff.get("diff_pixels")} max={diff.get("max_rgba")} first={diff.get("first_diff_xy")}')
            if kept_diffs < 3:
                diff_dir.mkdir(exist_ok=True)
                shutil.copy2(apath, diff_dir / f'{sid}_A.bmp')
                shutil.copy2(bpath, diff_dir / f'{sid}_B.bmp')
                kept_diffs += 1
        else:
            apath.unlink(missing_ok=True)
            bpath.unlink(missing_ok=True)

        na_record = _validate_trace(traces.get((sid, 'A'), {}), spec, frame, failures, f'{sid}/A')
        nb_record = _validate_trace(traces.get((sid, 'B'), {}), spec, frame, failures, f'{sid}/B')
        na = na_record['nodes'] if na_record else []
        ca = na_record['clocks'] if na_record else []
        ea = na_record['events'] if na_record else []
        sa = na_record['sounds'] if na_record else []
        nb = nb_record['nodes'] if nb_record else []
        cb = nb_record['clocks'] if nb_record else []
        eb = nb_record['events'] if nb_record else []
        sb = nb_record['sounds'] if nb_record else []
        for item in (na_record, nb_record):
            if item:
                trace_archive_records.append(item['archive'])
        record['traces'] = dict(
            A=(na_record['receipt'] if na_record else None),
            B=(nb_record['receipt'] if nb_record else None))
        for path_name, node_list in (('A', na), ('B', nb)):
            images = []
            for node in node_list:
                src = node.get('src', '')
                if not src.startswith('image:'):
                    continue
                name = decode_source(src.split(':', 1)[1])
                if name is None:
                    continue
                images.append(name)
                path = PC_DATA / name
                if not path.is_file():
                    fail('source_file_missing', f'{sid}/{path_name} {name}')
                    continue
                sha = _source_sha(name)
                frame.setdefault('source_files', {})[name] = sha
            if case.get('replace_all'):
                expected_image = case['image_b'] if (case['kind'] == 'rebind' and int(frame.get('revision', 0)) >= 2 and case.get('image_b')) else case['image_a']
                if expected_image not in images:
                    fail('source_override_not_exercised', f'{sid}/{path_name} expected {expected_image}')
        total_node_records += len(na) + len(nb)
        total_event_records += len(ea) + len(eb)
        total_sound_records += len(sa) + len(sb)
        record['nodes'] = dict(count_a=len(na), count_b=len(nb), equal=na == nb,
                               sha256_a=sha256_bytes(json.dumps(na, sort_keys=True).encode('utf8')),
                               sha256_b=sha256_bytes(json.dumps(nb, sort_keys=True).encode('utf8')))
        if na != nb:
            fail('node_trace', f'{sid} nodes differ')
        record['clock'] = dict(equal=ca == cb, count_a=len(ca), count_b=len(cb))
        if ca != cb:
            fail('clock_state', sid)
        record['events'] = dict(equal=ea == eb, count_a=len(ea), count_b=len(eb))
        if ea != eb:
            fail('control_event', f'{sid} {len(ea)}/{len(eb)}')
        record['sounds'] = dict(equal=sa == sb, count_a=len(sa), count_b=len(sb))
        if sa != sb:
            fail('sound_event', sid)
        if expected.get('rebind') and spec['reenter'] == 0:
            c1p = run_dir / f'frames/{sid}_C1.bmp'
            c2p = run_dir / f'frames/{sid}_C2.bmp'
            if c1p.is_file() and c2p.is_file():
                c1 = load_bmp32(c1p)
                c2 = load_bmp32(c2p)
                after = int(frame.get('revision', 0)) >= 2
                ctrl = compare_rgba(a, c2 if after else c1)
                record['rebind'] = dict(after=after, matches_expected_control=ctrl['equal'],
                                        diff_pixels=ctrl.get('diff_pixels'),
                                        first_diff_xy=ctrl.get('first_diff_xy'))
                if not ctrl['equal']:
                    fail('rebind_control', f'{sid} after={after} diff={ctrl.get("diff_pixels")}')
                c1p.unlink(missing_ok=True)
                c2p.unlink(missing_ok=True)
            else:
                fail('rebind_image_missing', sid)
        core_failures = core_frame_failures(record, spec, case, sid)
        for detail in core_failures:
            fail('core_record', detail)
        record['ok'] = not core_failures
        out_frames.append(record)

    if expected.get('require_planned') and total_planned_b <= 0:
        fail('planned_not_exercised', 'planned particle container never hit')
    checks['planned_delta_total_b'] = total_planned_b
    checks['control_events_total'] = total_event_records
    checks['sound_events_total'] = total_sound_records
    checks['node_records_total'] = total_node_records
    checks['source_files'] = dict(_SOURCE_SHA)
    checks['trace_archive'] = write_trace_archive(run_dir, trace_archive_records)
    if case['kind'] == 'cancel':
        cancel_line = one_line(log, 'CB_CANCEL done=1', failures, 'cancel_missing')
        if cancel_line:
            cf, dups = parse_fields(cancel_line[1])
            if dups:
                fail('duplicate_key', 'CB_CANCEL')
            checks['cancel'] = dict(errors=cf.get('errors'), had_root=cf.get('had_root'), had_nodes=cf.get('had_nodes'))
            if cf.get('errors') != '0':
                fail('cancel_cleanup', str(cf.get('errors')))
            if cf.get('had_root') != '1':
                fail('cancel_no_root', 'owner root never allocated')
            if int(cf.get('had_nodes', '-1')) <= 0:
                fail('cancel_no_nodes', str(cf.get('had_nodes')))
    checks['host_buttonlayer_finalize_exception'] = 'An exception occured at buttonlayer.tjs' in log
    checks['host_exception_count'] = log.count('An exception occured at')
    checks['frames_ok'] = sum(1 for f in out_frames if f.get('ok') is True)
    checks['traces_ok'] = sum(1 for f in out_frames for p in ('A', 'B')
                              if isinstance((f.get('traces') or {}).get(p), dict))
    checks['cleanup_ok'] = not any(str(x).startswith(
        ('cleanup', 'fail_marker', 'exit_state', 'engine_exit', 'timeout', 'host_exception')) for x in failures)
    checks['render_ms_min'] = min((f.get('render_a_ms') for f in out_frames if isinstance(f.get('render_a_ms'), int)), default=None)
    return dict(ok=not failures, failures=failures, checks=checks, frames=out_frames)


def validate_benchmark_run(run_dir, expected, log, proc_info):
    failures = []
    checks = {}

    def fail(code, detail):
        failures.append(f'{code}: {detail}')

    if proc_info.get('timed_out'):
        fail('timeout', 'engine timed out')
    if proc_info.get('returncode') != 0:
        fail('engine_exit', f"returncode={proc_info.get('returncode')}")
    if 'HOST_AUDIO_MUTED' not in log:
        fail('audio_mute', 'missing HOST_AUDIO_MUTED')
    if proc_info.get('host_exception_count', 0) != 0 or log.count('An exception occured at') != 0:
        fail('host_exception', f"count={max(proc_info.get('host_exception_count', 0), log.count('An exception occured at'))}")

    mode_line = one_line(log, 'SHAB_MODE ', failures, 'mode_marker')
    mode_pos = None
    if mode_line:
        mf, dups = parse_fields(mode_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_MODE')
        if mf.get('muted') != '1':
            fail('audio_mute', 'SHAB_MODE muted!=1')
        if 'benchmark' not in mode_line[1].split() and mf.get('mode') != 'benchmark':
            fail('mode_value', str(mf.get('mode')))
        mode_pos = mode_line[0]

    ready_line = one_line(log, 'SHAB_READY ', failures, 'ready_marker')
    ready = {}
    ready_pos = None
    if ready_line:
        ready, dups = parse_fields(ready_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_READY')
        for key in ('ready', 'system_ready', 'qabmp', 'transitions', 'muted', 'buttons', 'memory_supported'):
            if key not in ready:
                fail('ready_field', f'{key} missing')
        for key in ('ready', 'system_ready', 'qabmp', 'transitions', 'muted'):
            if ready.get(key) != '1':
                fail('ready_state', f'{key}={ready.get(key)}')
        buttons = ready.get('buttons')
        if buttons is None or not re.fullmatch(r'-?\d+', buttons) or int(buttons) < 0:
            fail('ready_state', f'buttons={buttons}')
        if ready.get('memory_supported') not in ('0', '1'):
            fail('ready_state', f'memory_supported={ready.get("memory_supported")}')
        ready_pos = ready_line[0]

    begin_line = one_line(log, 'BM_BEGIN ', failures, 'begin_marker')
    begin_pos = None
    if begin_line:
        bf, dups = parse_fields(begin_line[1])
        if dups:
            fail('duplicate_key', 'BM_BEGIN')
        begin_pos = begin_line[0]
        for key, want in (('plan', len(expected['plan'])), ('frames', len(expected['times'])),
                          ('drift', len(expected['drift_times']))):
            value = bf.get(key)
            if value is None or not re.fullmatch(r'\d+', value):
                fail('begin_field', f'{key}={value}')
            elif int(value) != want:
                fail('begin_mismatch', f'{key}={value} != {want}')
    if ready_pos is not None and mode_pos is not None and not ready_pos < mode_pos:
        fail('marker_order', 'SHAB_READY not before SHAB_MODE')
    if mode_pos is not None and begin_pos is not None and not mode_pos < begin_pos:
        fail('marker_order', 'SHAB_MODE not before BM_BEGIN')

    if 'SHAB_FAIL' in log:
        fail('fail_marker', 'SHAB_FAIL present')
    clean_hits = lines_with(log, 'SHAB_CLEAN ')
    if len(clean_hits) > 1:
        fail('cleanup_duplicate', f'{len(clean_hits)} SHAB_CLEAN markers')
    clean_line = one_line(log, 'SHAB_CLEAN ', failures, 'cleanup_missing')
    clean_pos = None
    if clean_line:
        cf, dups = parse_fields(clean_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_CLEAN')
        if cf.get('ok') != '1':
            fail('cleanup_failed', clean_line[1][:240])
        if cf.get('owners') != '0':
            fail('cleanup_owners', str(cf.get('owners')))
        if cf.get('temps') != '0':
            fail('cleanup_temps', str(cf.get('temps')))
        if cf.get('planned') != '0':
            fail('planned_restore', str(cf.get('planned')))
        if cf.get('singles') != '0':
            fail('cleanup_singles', str(cf.get('singles')))
        if 'errors' not in cf:
            fail('cleanup_errors', 'errors field missing')
        elif cf.get('errors', '') != '':
            fail('cleanup_errors', cf.get('errors'))
        clean_pos = clean_line[0]
    done_line = one_line(log, 'BM_DONE ', failures, 'done_missing')
    done_pos = None
    if done_line:
        df, dups = parse_fields(done_line[1])
        if dups:
            fail('duplicate_key', 'BM_DONE')
        if df.get('muted') != '1':
            fail('audio_mute', 'BM_DONE muted!=1')
        if df.get('planned') != '0':
            fail('planned_restore', 'BM_DONE planned!=0')
        done_pos = done_line[0]
    exit_line = one_line(log, 'SHAB_EXIT ', failures, 'exit_marker')
    exit_pos = None
    if exit_line:
        ef, dups = parse_fields(exit_line[1])
        if dups:
            fail('duplicate_key', 'SHAB_EXIT')
        if ef.get('requested') != '1' or ef.get('exit') != '0':
            fail('exit_state', exit_line[1][:200])
        exit_pos = exit_line[0]
    if clean_pos is not None and done_pos is not None and not clean_pos < done_pos:
        fail('marker_order', 'SHAB_CLEAN not before BM_DONE')
    if done_pos is not None and exit_pos is not None and not done_pos < exit_pos:
        fail('marker_order', 'BM_DONE not before SHAB_EXIT')

    passes = []
    pass_positions = []
    for position, line in lines_with(log, 'BM_PASS '):
        fields, dups = parse_fields(line)
        if dups:
            fail('duplicate_key', 'BM_PASS ' + ','.join(sorted(set(dups))))
        frame_text = fields.get('frames', '')
        frames = []
        if not frame_text:
            fail('pass_frames', 'empty frame list')
        for item in frame_text.split(','):
            if ':' not in item:
                fail('pass_frame_malformed', item)
                continue
            t_text, ms_text = item.split(':', 1)
            if not re.fullmatch(r'-?\d+', t_text) or not re.fullmatch(r'-?\d+', ms_text):
                fail('pass_frame_numeric', item)
                continue
            frames.append((int(t_text), int(ms_text)))
        required = ('phase', 'pass', 'path', 'total_ms', 'zero_ms', 'wall_ms', 'raster', 'paint_ops',
                    'resize', 'loads', 'planned', 'pixels', 'shared', 'cache0', 'cache1', 'nodes',
                    'paint_entries', 'sounds', 'memory', 'muted')
        for key in required:
            if key not in fields:
                fail('pass_field', f'{key} missing')
        numeric = {}
        for key, minimum, allow_unsupported in (
                ('total_ms', 0, False), ('zero_ms', 0, False), ('wall_ms', 0, False),
                ('raster', 0, False), ('paint_ops', 0, False), ('resize', 0, False),
                ('loads', 0, False), ('planned', 0, False), ('pixels', 0, False), ('shared', 0, False),
                ('cache0', 0, False), ('cache1', 0, False), ('nodes', 0, False),
                ('paint_entries', 0, False), ('sounds', 0, False), ('memory', -1, True)):
            value = fields.get(key)
            if value is None or not re.fullmatch(r'-?\d+', value):
                fail('pass_numeric', f'{key}={value}')
                continue
            number = int(value)
            numeric[key] = number
            if allow_unsupported:
                if number < -1:
                    fail('pass_numeric', f'{key}={number}')
                if number == -1 and ready.get('memory_supported') != '0':
                    fail('memory_unsupported_unmarked', f'{key}=-1 without memory_supported=0')
            elif number < minimum:
                fail('negative_value', f'{key}={number}')
                if key in ('loads', 'cache0', 'cache1', 'raster', 'paint_ops', 'resize', 'pixels', 'shared'):
                    fail('negative_counter', f'{key}={number}')
        if frames:
            if numeric.get('total_ms') != sum(ms for _, ms in frames):
                fail('pass_total', f"{fields.get('phase')}/{fields.get('pass')}/{fields.get('path')}")
            if numeric.get('zero_ms') != sum(1 for _, ms in frames if ms == 0):
                fail('pass_zero', f"{fields.get('phase')}/{fields.get('pass')}/{fields.get('path')}")
            if numeric.get('wall_ms', 0) < numeric.get('total_ms', 0):
                fail('pass_wall', f"{fields.get('phase')}/{fields.get('pass')}/{fields.get('path')}")
            for _, ms in frames:
                if ms < 0:
                    fail('negative_ms', f"{fields.get('phase')}/{fields.get('pass')}/{fields.get('path')} ms={ms}")
        try:
            pass_no = int(fields.get('pass', ''))
        except (TypeError, ValueError):
            fail('pass_numeric', f"pass={fields.get('pass')}")
            pass_no = -1
        passes.append(dict(phase=fields.get('phase'), pass_=pass_no,
                           path=fields.get('path'), frames=frames, numeric=numeric,
                           total_ms=numeric.get('total_ms'), zero_ms=numeric.get('zero_ms'),
                           wall_ms=numeric.get('wall_ms'),
                           stats={k: numeric.get(k) for k in
                                  ('raster', 'paint_ops', 'resize', 'loads', 'planned', 'pixels', 'shared')},
                           cache0=numeric.get('cache0'), cache1=numeric.get('cache1'),
                           nodes=numeric.get('nodes'), paint_entries=numeric.get('paint_entries'),
                           sounds=numeric.get('sounds'), memory=numeric.get('memory'),
                           muted=fields.get('muted')))
        pass_positions.append(position)

    expected_plan = expected['plan']
    if len(passes) != len(expected_plan):
        fail('pass_missing', f'{len(passes)}/{len(expected_plan)}')
    else:
        for got, want in zip(passes, expected_plan):
            if (got['phase'], got['pass_'], got['path']) != (want['phase'], want['pass'], want['path']):
                fail('pass_order', f"{got['phase']}/{got['pass_']}/{got['path']} != {want['phase']}/{want['pass']}/{want['path']}")
    if begin_pos is not None and pass_positions and min(pass_positions) < begin_pos:
        fail('marker_order', 'BM_PASS before BM_BEGIN')
    if clean_pos is not None and pass_positions and max(pass_positions) > clean_pos:
        fail('marker_order', 'BM_PASS after SHAB_CLEAN')
    expected_count = len(expected['times'])
    expected_drift = len(expected['drift_times'])
    sample_points = []
    for got in passes:
        want = expected_drift if got['phase'] == 'drift' else expected_count
        if len(got['frames']) != want:
            fail('pass_frames', f"{got['phase']}/{got['pass_']}/{got['path']} {len(got['frames'])}/{want}")
        times = [t for t, _ in got['frames']]
        if times != (expected['drift_times'] if got['phase'] == 'drift' else expected['times']):
            fail('pass_times', f"{got['phase']}/{got['pass_']}/{got['path']}")
        sample_points.append(dict(phase=got['phase'], pass_=got['pass_'], path=got['path'],
                                  points=len(times),
                                  times_sha256=sha256_bytes(json.dumps(times).encode('utf8'))))
        if got['muted'] != '1':
            fail('pass_muted', f"{got['phase']}/{got['pass_']}/{got['path']}")
    checks['sample_plan'] = dict(
        times=expected['times'], drift_times=expected['drift_times'],
        times_sha256=sha256_bytes(json.dumps(expected['times']).encode('utf8')),
        drift_times_sha256=sha256_bytes(json.dumps(expected['drift_times']).encode('utf8')),
        points_per_pass=sample_points,
        policy='same fixed precomputed 0-3000ms array, one render per point, same order/table/image/owner reset')
    formal_hashes = {p['times_sha256'] for p in sample_points if p['phase'] == 'formal'}
    formal_points = {p['points'] for p in sample_points if p['phase'] == 'formal'}
    if len(formal_hashes) != 1 or len(formal_points) != 1:
        fail('sample_plan_mismatch', f'formal times hashes={len(formal_hashes)} counts={len(formal_points)}')

    formal = [p for p in passes if p['phase'] == 'formal']
    if len(formal) != 8:
        fail('formal_passes', str(len(formal)))
    for p in passes:
        planned = p['stats'].get('planned')
        if p['path'] == 'A' and planned != 0:
            fail('planned_a', f"{p['phase']}/{p['pass_']} {planned}")
        if p['path'] == 'B' and (planned is None or planned <= 0):
            fail('planned_b', f"{p['phase']}/{p['pass_']} {planned}")
    planned_total = sum(p['stats']['planned'] for p in passes
                        if isinstance(p['stats'].get('planned'), int))
    checks['planned_delta_total'] = planned_total
    formal_loads = [p['stats'].get('loads') for p in formal]
    if len(formal_loads) != 8 or any(v != 0 for v in formal_loads):
        fail('loads_unstable', str(formal_loads))
    checks['formal_loads'] = formal_loads
    formal_cache = [p['cache1'] for p in formal]
    if len(formal_cache) != 8 or any(not isinstance(v, int) or v <= 0 for v in formal_cache):
        fail('cache_missing', str(formal_cache))
        checks['cache_ok'] = False
    else:
        checks['cache_ok'] = max(formal_cache) <= min(formal_cache) * 1.10
    checks['memory_supported'] = (ready.get('memory_supported') == '1'
                                  and all(isinstance(p['memory'], int) and p['memory'] >= 0 for p in passes))
    checks['host_buttonlayer_finalize_exception'] = 'An exception occured at buttonlayer.tjs' in log
    checks['host_exception_count'] = log.count('An exception occured at')
    checks['frames_total'] = sum(len(p['frames']) for p in passes)
    checks['formal_passes'] = len(formal)
    checks['ready'] = ready
    return dict(ok=not failures, failures=failures, checks=checks, passes=passes)


# --------------------------------------------------------------------- reports
def profile_stub(round_dir, reason):
    source = Path(round_dir) / 'source-inputs.json'
    data = dict(status='not_run', reason=reason,
                next_step='Add a diag-only monotonic high-resolution timer and a mutually-exclusive stage stack; keep benchmark probe-free.',
                stages=[], production_probes_added=False,
                source_inputs=str(source), source_inputs_sha256=sha256_path(source) if source.is_file() else None,
                scope=dict(production_untouched=True, planned_default=False, apk_built=False,
                           android_device_tested=False, native_or_gpu_added=False),
                unsupported=['render_wall_subdivision', 'emit_inclusive', 'quad_native', 'affine_clear_resize',
                             'paint', 'resources_first_steady', 'snapshot_cost', 'residual'],
                note='No fake zeros: this round did not run a segmented profile.')
    (Path(round_dir) / 'profile.json').write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return data


def candidate_comparison(round_dir, mode):
    source = Path(round_dir) / 'source-inputs.json'
    data = dict(status='production_candidate_measured', production_candidate=True, mode=mode,
                source_inputs=str(source), source_inputs_sha256=sha256_path(source) if source.is_file() else None,
                production_files_changed=['krkr/system/qlie_abmp.ks'], production_sha256=sha256_path(PRODUCTION),
                production_sha256_expected=PRODUCTION_SHA,
                production_expected_source=PRODUCTION_EXPECTED_SOURCE,
                production_baseline_sha256=PRODUCTION_BASELINE_SHA,
                planned_default=False, planned_default_after=False, apk_built=False,
                android_device_tested=False, changed_files=[str(Path(__file__)), str(FIXTURE)],
                actual_changes=['production default-false global.TsukiShutterPlanned + unified QABMP.setPlannedEnabled',
                                'fixture A/B paths drive the same production setter (A=false/B=true)',
                                'c7-toggle case exercises planned-on/off alternation against the original path',
                                'planned function content fingerprints unchanged from source baseline',
                                'fixed 0-3000ms sample array hash/point-count receipt'],
                not_executed=['Android device measurement', 'full APK rebuild', 'native/GPU rewrite'])
    (Path(round_dir) / 'candidate-comparison.json').write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return data


def source_inputs(round_dir, extra=None):
    extra = extra or {}
    prior_path = Path(round_dir) / 'source-inputs.json'
    prior = json.loads(prior_path.read_text(encoding='utf8')) if prior_path.is_file() else {}
    commands = list(prior.get('commands') or [])
    if list(sys.argv) not in commands:
        commands.append(list(sys.argv))
    mode_runs = list(prior.get('mode_runs') or [])
    mode_runs.append(dict(mode=extra.get('mode'), command=list(sys.argv), started=extra.get('started'),
                          finished=now_bj(), exit_code=extra.get('exit_code')))
    state = json.loads(STATE_DOC.read_text(encoding='utf8')) if STATE_DOC.is_file() else {}
    rounds = state.get('rounds') or [{}]
    round_state = rounds[-1] if rounds else {}
    inputs = input_inputs(refresh=True)
    r003_report = R003_REPORT
    data = dict(
        round=Path(round_dir).name, generated=now_bj(), schema=SCHEMA,
        collaboration=dict(
            task_path=str(TASK_DOC),
            task_sha256=sha256_path(TASK_DOC) if TASK_DOC.is_file() else None,
            task_lines=len(TASK_DOC.read_text(encoding='utf8').splitlines()) if TASK_DOC.is_file() else None,
            r002_task=str(R002_TASK), r002_task_sha256=sha256_path(R002_TASK),
            r002_report=str(R002_REPORT), r002_report_sha256=sha256_path(R002_REPORT),
            r002_review=str(R002_REVIEW), r002_review_sha256=sha256_path(R002_REVIEW),
            r002_review_evidence=str(R002_REVIEW_EVIDENCE),
            r002_review_evidence_sha256=sha256_path(R002_REVIEW_EVIDENCE),
            guidance_path=str(AUDIT / 'docs/t3-collab/guidance-source-2026-11-26.md'),
            guidance_sha256=sha256_path(AUDIT / 'docs/t3-collab/guidance-source-2026-11-26.md'),
            guidance_section_read='8',
            r001_report=str(R001_REPORT), r001_review=str(R001_REVIEW),
            r001_original_evidence=str(R001_ZIP),
            r001_original_evidence_sha256=sha256_path(R001_ZIP) if R001_ZIP.is_file() else None,
            r001_original_evidence_expected=R001_ZIP_SHA,
            r002_original_evidence=str(R002_ZIP),
            r002_original_evidence_sha256=sha256_path(R002_ZIP) if R002_ZIP.is_file() else None,
            r002_original_evidence_expected=R002_ZIP_SHA,
            r003_report=str(r003_report),
            r003_report_sha256=sha256_path(r003_report) if r003_report.is_file() else None,
            provider_instance=PROVIDER, driver_kind=PERMISSION, requested_model=REQUESTED_MODEL,
            executed_model='unknown',
            executed_model_note='Runtime reports the requested label only; served weights are not observable.',
            task_id=round_state.get('task_id') or state.get('active_writer_task'),
            thread_id=round_state.get('thread_id') or state.get('active_writer_thread'),
            parent_thread_id=state.get('parent_thread_id'),
            session_start_beijing=SESSION_START,
            mode_started_beijing=extra.get('started'), finished_beijing=now_bj()),
        inputs=inputs,
        inputs_sha256=canonical_sha(inputs),
        scope=dict(production_module_untouched=False, production_candidate=True,
                   production_selector='global.TsukiShutterPlanned / global.QABMP.setPlannedEnabled',
                   production_scope_key='1be2e8efa5133184d067155f', planned_default=False,
                   planned_enabled_actual=False, profile='not_run', apk_built=False,
                   android_device_tested=False, native_or_gpu_added=False, full_regression=False,
                   untested=['Android device/APK', 'native/GPU S-R-C route', 'segmented production profile',
                             'full project regression']),
        archive_checks=dict(r001=dict(path=str(R001_ZIP), expected=R001_ZIP_SHA,
                                      actual=sha256_path(R001_ZIP) if R001_ZIP.is_file() else None),
                            r002=dict(path=str(R002_ZIP), expected=R002_ZIP_SHA,
                                      actual=sha256_path(R002_ZIP) if R002_ZIP.is_file() else None)),
        host=host_facts(),
        process=process_identity(),
        related_engine_instances_before=related_engines(),
        commands=commands, mode_runs=mode_runs, test_only=True,
    )
    (Path(round_dir) / 'source-inputs.json').write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return data


def host_facts():
    try:
        power = subprocess.check_output(['powercfg', '/getactivescheme'], text=True).strip()
    except (OSError, subprocess.CalledProcessError):
        power = 'unknown'
    return dict(os=os.name, platform=sys.platform, machine=os.environ.get('PROCESSOR_IDENTIFIER', ''),
                cores=os.cpu_count(), memory_bytes=psutil.virtual_memory().total, power_plan=power,
                test_resolution=[1280, 720], python_threads=threading.active_count())


def process_identity():
    return dict(pid=os.getpid(), python=sys.version.split()[0], executable=sys.executable,
                cwd=os.getcwd(), started=now_bj())


def related_engines():
    names = {'tvpwin32.exe', 'krkr.exe', 'tsuki-preview.exe', 'shutterab.exe'}
    found = []
    for proc in psutil.process_iter(['pid', 'name', 'cmdline']):
        try:
            name = (proc.info.get('name') or '').lower()
            if name in names:
                found.append(dict(pid=proc.info['pid'], name=proc.info['name'],
                                  cmdline=' '.join(proc.info.get('cmdline') or [])[:300]))
        except psutil.Error:
            continue
    return found


# ------------------------------------------------------------------- commands
def case_config(case):
    return dict(mode='correctness', case_id=case['case_id'], kind=case['kind'], table_id=case['table_id'],
                table=case['table'], image_a=case['image_a'], image_b=case['image_b'],
                times=case['times'], rebind_index=case['rebind_index'], seek=case['seek'],
                matrix=case['matrix'], rgba=case['rgba'], add=case['add'],
                replace_all=case.get('replace_all', False), alphabet=source_alphabet())


def run_correctness_case(round_dir, case, timeout, mode='correctness', inject=''):
    case_dir = Path(round_dir) / 'cases' / case['case_id']
    expected = dict(mode=mode, case=case, frames=expected_frames(case),
                    require_planned=(mode == 'correctness'), rebind=(case['kind'] == 'rebind'))
    (Path(round_dir) / 'expected').mkdir(parents=True, exist_ok=True)
    (Path(round_dir) / 'expected' / (case['case_id'] + '.json')).write_text(
        json.dumps(expected, ensure_ascii=False, indent=2), encoding='utf8')
    config = case_config(case)
    config['mode'] = mode
    if inject:
        config['inject'] = inject
    try:
        engine, log, proc_info = run_engine(round_dir, case_dir, config, timeout, case['case_id'])
    except (OSError, ValueError) as exc:
        return dict(ok=False, failures=[f'run_setup: {exc}'], checks={}, frames=[],
                    engine=dict(returncode=None, timed_out=False, host_exception_count=0,
                                host_audio_muted=False, log=None, payload_hashes={}))
    proc_info['pass_rss'] = getattr(engine, 'pass_rss', [])
    validation = validate_correctness_run(case_dir, expected, log, proc_info)
    validation['engine'] = proc_info
    return validation


def latest_round():
    if not CONTRACT.is_dir():
        return None
    rounds = []
    for path in CONTRACT.iterdir():
        marker = path / '.shutter-ab-round.json'
        if not path.is_dir() or not marker.is_file():
            continue
        try:
            data = json.loads(marker.read_text(encoding='utf8'))
        except ValueError:
            continue
        if data.get('schema') == SCHEMA:
            rounds.append((marker.stat().st_mtime, path))
    return max(rounds, key=lambda item: item[0])[1] if rounds else None


def cmd_correctness(args):
    started = now_bj()
    if args.round:
        round_dir, meta = read_round(args.round, role='correctness')
    else:
        round_dir = new_round('R003-correctness', 'correctness')
        meta = {}
    before_path, before = write_manifest(round_dir, refresh=True)
    all_cases, tables = cases()
    partial = False
    if args.only_case:
        partial = True
        all_cases = [c for c in all_cases if c['case_id'] == args.only_case]
        if not all_cases:
            print('unknown --only-case', file=sys.stderr)
            return 2
    results = []
    ok = True
    for case in all_cases:
        print(f"[correctness] {case['case_id']} ...", flush=True)
        result = run_correctness_case(round_dir, case, args.timeout)
        results.append(dict(case_id=case['case_id'], ok=result['ok'], failures=result['failures'],
                            checks=result['checks'], engine=result['engine'], frames=result['frames']))
        print(f"[correctness] {case['case_id']}: {'PASS' if result['ok'] else 'FAIL'} "
              f"frames={len(result['frames'])} {result['failures'][:3]}", flush=True)
        ok = ok and result['ok']
    before = load_manifest(round_dir)
    after_path, after = write_manifest(round_dir, 'input_manifest.after.json', refresh=True)
    inputs_same = before['inputs'] == after['inputs']
    if not inputs_same:
        ok = False
    expected_ids = [c['case_id'] for c in cases()[0]]
    actual_frames = sum(len(r['frames']) for r in results)
    frames_ok = sum(1 for r in results for f in r['frames'] if f.get('ok') is True)
    traces_actual = sum(1 for r in results for f in r['frames'] for p in ('A', 'B')
                        if isinstance((f.get('traces') or {}).get(p), dict))
    cleanup_ok = sum(1 for r in results if (r.get('checks') or {}).get('cleanup_ok') is True)
    aggregate = dict(frames_expected=sum(len(expected_frames(c)) for c in cases()[0]),
                     frames_actual=actual_frames,
                     frames_ok=frames_ok,
                     traces_expected=sum(len(expected_frames(c)) * 2 for c in cases()[0]),
                     traces_actual=traces_actual,
                     traces_ok=traces_actual,
                     host_exceptions=sum(r['engine'].get('host_exception_count', 0) for r in results),
                     cleanup_ok=cleanup_ok,
                     trace_archives=sum(1 for r in results if (r.get('checks') or {}).get('trace_archive')))
    report = dict(schema=SCHEMA, ok=ok and not partial and frames_ok == aggregate['frames_expected'],
                  complete=(not partial and ok and frames_ok == aggregate['frames_expected']),
                  partial=partial, generated=now_bj(), round=round_dir.name,
                  expected=dict(case_ids=expected_ids, frames=[
                      dict(case_id=c['case_id'], sample_id=f['sample_id'], idx=f['idx'], time=f['time'],
                           reenter=f['reenter'], revision=f['revision'], kind=f['kind'])
                      for c in cases()[0] for f in expected_frames(c)]),
                  cases=results, aggregate=aggregate,
                  inputs_sha256=canonical_sha(after['inputs']), input_manifest_sha256=sha256_path(before_path),
                  input_manifest_after_sha256=sha256_path(after_path), inputs_same_after=inputs_same,
                  production_sha256=sha256_path(PRODUCTION), planned_default=False,
                  host_audio_muted=all(r['engine'].get('host_audio_muted') for r in results),
                  host_exceptions=aggregate['host_exceptions'], android_device_verified=False,
                  trace_receipts=dict(
                      format='gzip NDJSON per case: trace-records.ndjson.gz',
                      records=traces_actual, frames=actual_frames,
                      note='Each line is the exact decoded N/C/E/S trace text plus declared and parsed counts; '
                           'the gate re-parses it and checks the per-frame receipt hash.'),
                  notes=['Complete 1280x720 RGBA compared byte-for-byte per frame',
                         'Every sample has exactly one A and one B structured trace',
                         'Every failure marker is sticky; later success cannot clear it',
                         'Temporary layers are registered before save and released after invalidate',
                         'Test-only host UI release before System.exit; production finalize untouched',
                         'Core frame-record constraints are shared by validator and benchmark gate'])
    (round_dir / 'correctness.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf8')
    source_inputs(round_dir, dict(mode='correctness', started=started, exit_code=0 if ok else 1))
    profile_stub(round_dir, 'R002 scope is comparator/lifecycle repair plus benchmark; no segmented probe added.')
    candidate_comparison(round_dir, 'correctness')
    removed = retain_rounds(2)
    print(json.dumps(dict(ok=ok and not partial, round=str(round_dir), removed=removed,
                          failures=[r['failures'] for r in results if not r['ok']]), ensure_ascii=False))
    return 0 if ok and not partial else 1


def percentile(values, q):
    if not values:
        return None
    ordered = sorted(values)
    index = min(len(ordered) - 1, max(0, int(round((len(ordered) - 1) * q))))
    return ordered[index]


def selftest_gate(path=None):
    path = Path(path) if path else (CONTRACT / 'selftest.json')
    reasons = []
    if not path.is_file():
        return False, ['selftest.json missing'], {}
    try:
        data = json.loads(path.read_text(encoding='utf8'))
    except ValueError as exc:
        return False, [f'selftest.json invalid: {exc}'], {}
    if data.get('schema') != SCHEMA:
        reasons.append('selftest schema mismatch')
    if data.get('ok') is not True:
        reasons.append('selftest not ok')
    if data.get('validator_sha256') != sha256_path(Path(__file__)):
        reasons.append('selftest validator hash mismatch')
    if data.get('fixture_sha256') != sha256_path(FIXTURE):
        reasons.append('selftest fixture hash mismatch')
    if data.get('inputs_sha256') != canonical_sha(input_inputs(refresh=True)):
        reasons.append('selftest inputs hash mismatch current')
    wanted = [('help', 0)] + [(c[0], c[1]) for c in SELFTEST_CASES]
    cases = data.get('cases')
    if not isinstance(cases, list) or not cases:
        reasons.append('selftest has no cases')
        return not reasons, reasons, data
    names = [c.get('case') if isinstance(c, dict) else None for c in cases]
    if names != [w[0] for w in wanted]:
        missing = [w[0] for w in wanted if w[0] not in names]
        extra = [n for n in names if n not in [w[0] for w in wanted]]
        if missing:
            reasons.append('selftest missing cases: ' + ','.join(missing))
        if extra:
            reasons.append('selftest extra cases: ' + ','.join(str(n) for n in extra))
        if not missing and not extra:
            reasons.append('selftest case order mismatch')
    if len(names) != len(set(names)):
        reasons.append('selftest duplicate cases')
    for case, (name, expected_exit) in zip(cases, wanted):
        if not isinstance(case, dict):
            reasons.append(f'selftest {name} malformed')
            continue
        if case.get('ok') is not True:
            reasons.append(f'selftest {name} failed')
        if case.get('expected_exit') != expected_exit:
            reasons.append(f'selftest {name} expected_exit mismatch')
        actual = case.get('actual_exit')
        if not isinstance(actual, int) or actual != expected_exit:
            reasons.append(f'selftest {name} actual_exit {actual!r} != {expected_exit}')
        if expected_exit != 0:
            if case.get('actual_exit') == 0:
                reasons.append(f'selftest {name} negative case exited 0')
            if not case.get('expected_reason'):
                reasons.append(f'selftest {name} expected reason missing')
        elif case.get('actual_exit') != 0:
            reasons.append(f'selftest {name} positive case non-zero')
    return not reasons, reasons, data


def correctness_gate(round_dir, check_selftest=True):
    reasons = []
    try:
        round_dir, meta = read_round(round_dir, role='correctness')
    except ValueError as exc:
        return False, [str(exc)], None
    path = round_dir / 'correctness.json'
    if not path.is_file():
        return False, ['correctness.json missing'], None
    try:
        report = json.loads(path.read_text(encoding='utf8'))
    except ValueError as exc:
        return False, [f'correctness.json invalid: {exc}'], None
    if report.get('schema') != SCHEMA:
        reasons.append('correctness schema mismatch')
    if report.get('ok') is not True:
        reasons.append('correctness ok is not true')
    if report.get('complete') is not True:
        reasons.append('correctness not complete')
    if report.get('partial') is not False:
        reasons.append('partial correctness result')
    if report.get('failures'):
        reasons.append('correctness has top-level failures')
    all_cases, _ = cases()
    expected_ids = [c['case_id'] for c in all_cases]
    got_cases = [c.get('case_id') for c in report.get('cases', [])]
    if got_cases != expected_ids:
        reasons.append('correctness case set/order mismatch')
    expected_manifest = report.get('expected') or {}
    manifest_frames = expected_manifest.get('frames') or []
    wanted_manifest = [dict(case_id=c['case_id'], sample_id=f['sample_id'], idx=f['idx'], time=f['time'],
                            reenter=f['reenter'], revision=f['revision'], kind=f['kind'])
                       for c in all_cases for f in expected_frames(c)]
    if len(manifest_frames) != len(wanted_manifest):
        reasons.append('correctness expected frame manifest incomplete')
    else:
        for got, want in zip(manifest_frames, wanted_manifest):
            if any(str(got.get(k)) != str(want[k]) for k in
                   ('case_id', 'sample_id', 'idx', 'time', 'reenter', 'revision')):
                reasons.append('correctness expected manifest mismatch')
                break
    by_case = {c.get('case_id'): c for c in report.get('cases', [])}
    current_payload = payload_info(refresh=True)['key_hashes']
    total_frames = 0
    frames_ok = 0
    total_traces = 0
    traces_ok = 0
    cleanup_ok = 0
    host_exceptions = 0
    for case in all_cases:
        case_id = case['case_id']
        got = by_case.get(case_id)
        if not got:
            reasons.append(f'{case_id} missing')
            continue
        if got.get('ok') is not True:
            reasons.append(f'{case_id} not ok')
        if got.get('failures'):
            reasons.append(f'{case_id} failures')
        engine = got.get('engine') or {}
        if engine.get('timed_out'):
            reasons.append(f'{case_id} timed out')
        if engine.get('returncode') != 0:
            reasons.append(f'{case_id} exit {engine.get("returncode")}')
        if engine.get('host_exception_count', 0) != 0:
            reasons.append(f'{case_id} host exception')
        if not engine.get('host_audio_muted'):
            reasons.append(f'{case_id} not muted')
        if engine.get('payload_hashes') != current_payload:
            reasons.append(f'{case_id} payload hash mismatch')
        host_exceptions += int(engine.get('host_exception_count', 0) or 0)
        checks = got.get('checks') or {}
        sources = checks.get('source_files') or {}
        for name, info in sources.items():
            try:
                current = _source_sha(name, refresh=True)
            except OSError:
                reasons.append(f'{case_id} source file missing {name}')
                continue
            if current['sha256'] != info.get('sha256'):
                reasons.append(f'{case_id} source file changed {name}')
        frames = got.get('frames') or []
        wanted = expected_frames(case)
        if [f.get('sample_id') for f in frames] != [f['sample_id'] for f in wanted]:
            reasons.append(f'{case_id} frame list mismatch')
            continue
        frames_by_id = {f.get('sample_id'): f for f in frames}
        case_frame_reasons = []
        planned_sum = 0
        for frame, want in zip(frames, wanted):
            total_frames += 1
            total_traces += 2
            code = f'{case_id}/{want["sample_id"]}'
            if str(frame.get('time')) != str(want['time']) or str(frame.get('reenter')) != str(want['reenter']) \
                    or str(frame.get('revision')) != str(want['revision']) or str(frame.get('idx', want['idx'])) != str(want['idx']):
                case_frame_reasons.append(f'{code} frame identity mismatch')
            core = core_frame_failures(frame, want, case, code)
            case_frame_reasons.extend(core)
            if not core:
                frames_ok += 1
            for path_name in ('A', 'B'):
                if isinstance((frame.get('traces') or {}).get(path_name), dict):
                    traces_ok += 1
            if isinstance(frame.get('planned_b'), int) and not isinstance(frame.get('planned_b'), bool):
                planned_sum += frame['planned_b']
        if planned_sum <= 0:
            case_frame_reasons.append(f'{case_id} planned path never hit')
        verify_trace_archive(round_dir / 'cases' / case_id, checks.get('trace_archive'), wanted,
                             frames_by_id, case_frame_reasons, case_id)
        if case['kind'] == 'cancel':
            cancel = checks.get('cancel') or {}
            if cancel.get('errors') != '0':
                case_frame_reasons.append(f'{case_id} cancel cleanup errors {cancel.get("errors")}')
            if cancel.get('had_root') != '1':
                case_frame_reasons.append(f'{case_id} cancel owner root missing')
            try:
                if int(cancel.get('had_nodes', -1)) <= 0:
                    case_frame_reasons.append(f'{case_id} cancel visible nodes missing')
            except (TypeError, ValueError):
                case_frame_reasons.append(f'{case_id} cancel node evidence malformed')
        if checks.get('cleanup_ok') is not True:
            case_frame_reasons.append(f'{case_id} cleanup not verified')
        else:
            cleanup_ok += 1
        reasons.extend(case_frame_reasons)
    aggregate = report.get('aggregate') or {}
    if aggregate.get('frames_expected') != total_frames:
        reasons.append('aggregate frame count mismatch')
    if aggregate.get('frames_actual') != total_frames:
        reasons.append('aggregate actual frame count mismatch')
    if aggregate.get('frames_ok') != frames_ok:
        reasons.append(f'aggregate frames_ok {aggregate.get("frames_ok")} != actual {frames_ok}')
    if frames_ok != total_frames:
        reasons.append('not every frame passed the core record contract')
    if aggregate.get('traces_expected') != total_traces:
        reasons.append('aggregate trace count mismatch')
    if aggregate.get('traces_ok') != traces_ok:
        reasons.append(f'aggregate traces_ok {aggregate.get("traces_ok")} != actual {traces_ok}')
    if traces_ok != total_traces:
        reasons.append('not every trace has a verified receipt')
    if aggregate.get('host_exceptions') != host_exceptions:
        reasons.append('aggregate host exception mismatch')
    if host_exceptions != 0:
        reasons.append('aggregate host exceptions')
    if aggregate.get('cleanup_ok') != cleanup_ok:
        reasons.append(f'aggregate cleanup_ok {aggregate.get("cleanup_ok")} != actual {cleanup_ok}')
    if cleanup_ok != len(all_cases):
        reasons.append('aggregate cleanup incomplete')
    if report.get('host_exceptions') not in (None, 0):
        reasons.append('correctness host exceptions')
    current_inputs = input_inputs(refresh=True)
    if report.get('inputs_sha256') != canonical_sha(current_inputs):
        reasons.append('correctness inputs hash mismatch current')
    try:
        before = load_manifest(round_dir)
        after = load_manifest(round_dir, 'input_manifest.after.json')
    except ValueError as exc:
        reasons.append(str(exc))
        before = after = None
    if before is not None:
        if before.get('inputs') != current_inputs:
            reasons.append('input manifest differs from current inputs')
        if after.get('inputs') != before.get('inputs'):
            reasons.append('inputs changed between correctness and after manifest')
        if report.get('input_manifest_sha256') != sha256_path(round_dir / 'input_manifest.json'):
            reasons.append('correctness does not bind input_manifest.json')
        if report.get('input_manifest_after_sha256') != sha256_path(round_dir / 'input_manifest.after.json'):
            reasons.append('correctness does not bind input_manifest.after.json')
    ok_selftest, selftest_reasons, _ = (selftest_gate() if check_selftest else (True, [], {}))
    if not ok_selftest:
        reasons.extend(selftest_reasons)
    return not reasons, reasons, report


def benchmark_gate(round_dir, selftest_path=None):
    ok, reasons, report = correctness_gate(round_dir, check_selftest=False)
    if not ok:
        return False, reasons, report
    ok_s, reasons_s, _ = selftest_gate(selftest_path)
    if not ok_s:
        return False, reasons_s, report
    return True, [], report


def cmd_benchmark(args):
    started = now_bj()
    round_dir = Path(args.round) if args.round else latest_round()
    if round_dir is None:
        print('benchmark requires a completed correctness round', file=sys.stderr)
        return 2
    gate_ok, reasons, report = benchmark_gate(round_dir, args.selftest_path)
    if not gate_ok:
        print(json.dumps(dict(ok=False, gate='rejected', reasons=reasons), ensure_ascii=False), file=sys.stderr)
        if args.gate_probe:
            print('GATE_PROBE launched=0')
        return 3
    users = related_engines()
    if users:
        print('user engine instance present; timing paused: ' + json.dumps(users, ensure_ascii=False), file=sys.stderr)
        return 3
    if getattr(args, 'gate_only', False):
        print(json.dumps(dict(ok=True, gate='accepted', round=str(round_dir)), ensure_ascii=False))
        return 0
    all_cases, tables = cases()
    config = dict(mode='benchmark', table=tables['T1'], table_id='T1', image=IMAGE_A,
                  times=bench_times(), drift_times=drift_times(), plan=bench_plan(),
                  alphabet=source_alphabet())
    expected = dict(mode='benchmark', plan=config['plan'], times=config['times'], drift_times=config['drift_times'])
    engine, log, proc_info = run_engine(round_dir, round_dir / 'benchmark', config, args.timeout, 'benchmark')
    proc_info['pass_rss'] = getattr(engine, 'pass_rss', [])
    validation = validate_benchmark_run(round_dir / 'benchmark', expected, log, proc_info)
    expected_payload = (report.get('cases') or [{}])[0].get('engine', {}).get('payload_hashes') or {}
    if not expected_payload or proc_info.get('payload_hashes') != expected_payload:
        validation['ok'] = False
        validation['failures'].append('payload_identity: benchmark patch payload differs from correctness')
    if proc_info.get('fixture_sha256') != sha256_path(FIXTURE):
        validation['ok'] = False
        validation['failures'].append('fixture_changed_during_benchmark')
    passes = validation['passes']
    rss_map = {}
    for text, rss in getattr(engine, 'pass_rss', []):
        fields, _ = parse_fields(text)
        key = (fields.get('phase'), int(fields.get('pass', -1)), fields.get('path'))
        rss_map[key] = rss
    for p in passes:
        p['rss_kb'] = rss_map.get((p['phase'], p['pass_'], p['path']))
    missing_rss = [f"{p['phase']}/{p['pass_']}/{p['path']}" for p in passes if not p.get('rss_kb')]
    if missing_rss:
        validation['ok'] = False
        validation['failures'].append('rss_missing: ' + ','.join(missing_rss))
    csv_path = round_dir / 'benchmark.csv'
    with csv_path.open('w', newline='', encoding='utf8') as handle:
        writer = csv.writer(handle)
        writer.writerow(['phase', 'pass', 'path', 'frame_index', 'time_ms', 'render_ms', 'zero_ms',
                         'raster', 'paint_ops', 'resize', 'loads', 'planned', 'pixels', 'shared',
                         'cache0', 'cache1', 'nodes', 'paint_entries', 'sounds', 'memory', 'rss_kb', 'muted'])
        for p in passes:
            for i, (t, ms) in enumerate(p['frames']):
                writer.writerow([p['phase'], p['pass_'], p['path'], i, t, ms, p['zero_ms'],
                                 p['stats']['raster'], p['stats']['paint_ops'], p['stats']['resize'],
                                 p['stats']['loads'], p['stats']['planned'], p['stats']['pixels'],
                                 p['stats']['shared'], p['cache0'], p['cache1'], p['nodes'],
                                 p['paint_entries'], p['sounds'], p['memory'], p['rss_kb'], p['muted']])
    by_pass = {p['pass_']: p for p in passes if p['phase'] == 'formal'}
    pair_stats = []
    for a_id, b_id in PAIRS:
        a, b = by_pass.get(a_id), by_pass.get(b_id)
        if not a or not b:
            continue
        pa = [ms for _, ms in a['frames']]
        pb = [ms for _, ms in b['frames']]
        pair_stats.append(dict(a_pass=a_id, b_pass=b_id, a_total=a['total_ms'], b_total=b['total_ms'],
                               ratio=b['total_ms'] / a['total_ms'] if a['total_ms'] else None,
                               improved=b['total_ms'] < a['total_ms'],
                               a_median=statistics.median(pa) if pa else None,
                               b_median=statistics.median(pb) if pb else None,
                               a_p95=percentile(pa, 0.95), b_p95=percentile(pb, 0.95),
                               a_max=max(pa) if pa else None, b_max=max(pb) if pb else None,
                               a_long=sum(1 for v in pa if v > LONG_FRAME_MS),
                               b_long=sum(1 for v in pb if v > LONG_FRAME_MS)))
    drift = [p for p in passes if p['phase'] == 'drift']
    drift_pre = drift[0] if len(drift) > 0 else None
    drift_post = drift[1] if len(drift) > 1 else None
    pre_median = statistics.median([ms for _, ms in drift_pre['frames']]) if drift_pre else None
    post_median = statistics.median([ms for _, ms in drift_post['frames']]) if drift_post else None
    drift_pct = abs(post_median - pre_median) / pre_median if pre_median and post_median is not None else None
    stable = drift_pct is not None and drift_pct <= 0.10
    improved = sum(1 for p in pair_stats if p['improved'])
    ratios = [p['ratio'] for p in pair_stats if p['ratio']]
    typical = (1 - statistics.geometric_mean(ratios)) if ratios else None
    p95_ratios = [p['b_p95'] / p['a_p95'] for p in pair_stats if p['a_p95'] and p['b_p95']]
    p95_regression = (statistics.median(p95_ratios) - 1) if p95_ratios else None
    rss_values = [p['rss_kb'] for p in passes if p['phase'] == 'formal']
    rss_complete = len(rss_values) == 8 and all(isinstance(v, int) and v > 0 for v in rss_values)
    rss_ok = rss_complete and statistics.median(rss_values[4:]) <= statistics.median(rss_values[:4]) * 1.10
    cache_values = [p['cache1'] for p in passes if p['phase'] == 'formal']
    cache_ok = bool(validation['checks'].get('cache_ok')) and len(cache_values) == 8 \
        and all(isinstance(v, int) and v > 0 for v in cache_values)
    memory_supported = bool(validation['checks'].get('memory_supported'))
    resource_ok = rss_ok and cache_ok
    validation['checks']['rss_values_kb'] = rss_values
    validation['checks']['rss_complete'] = rss_complete
    validation['checks']['rss_ok'] = rss_ok
    validation['checks']['cache_values'] = cache_values
    validation['checks']['cache_ok'] = cache_ok
    validation['checks']['resource_ok'] = resource_ok
    complete = (validation['ok'] and len(passes) == 12 and len(pair_stats) == 4 and stable and resource_ok)
    if not validation['ok']:
        decision = 'inconclusive'
        decision_reasons = validation['failures']
    elif not stable:
        decision = 'inconclusive'
        decision_reasons = [f'host drift {drift_pct:.3%} exceeds 10%; no retest run']
    elif not resource_ok:
        decision = 'inconclusive'
        decision_reasons = [f'resource evidence incomplete: rss_complete={rss_complete} rss_ok={rss_ok} '
                            f'cache_ok={cache_ok}', 'missing resource evidence cannot become host_candidate']
    elif improved >= 3 and typical is not None and typical >= 0.10 and \
            (p95_regression is None or p95_regression <= 0.05) and resource_ok:
        decision = 'host_candidate'
        decision_reasons = [f'{improved}/4 paired passes improved', f'typical reduction {typical:.3%}',
                            f'p95 regression {p95_regression}', f'rss_ok={rss_ok}', f'cache_ok={cache_ok}',
                            f'memory_supported={memory_supported}']
    else:
        decision = 'propose_reject_micro_optimization'
        decision_reasons = [f'{improved}/4 paired passes improved', f'typical reduction {typical}',
                            f'p95 regression {p95_regression}', f'rss_ok={rss_ok}', f'cache_ok={cache_ok}',
                            'no stable 10% benefit']
    after_path, after_manifest = write_manifest(round_dir, 'input_manifest.benchmark.json', refresh=True)
    before = load_manifest(round_dir)
    inputs_same = before['inputs'] == after_manifest['inputs']
    if not inputs_same:
        validation['ok'] = False
        validation['failures'].append('inputs_changed_during_benchmark')
        decision = 'inconclusive'
        complete = False
    decision_data = dict(
        schema=SCHEMA, decision=decision, reasons=decision_reasons, route=None, complete=complete,
        route_note='No segmented profile evidence; S/R/C cannot be selected from a single total.',
        planned_default_after=False, production_untouched=False, production_candidate=True,
        production_sha256=sha256_path(PRODUCTION), production_sha256_expected=PRODUCTION_SHA,
        production_expected_source=PRODUCTION_EXPECTED_SOURCE,
        sample_plan=validation['checks'].get('sample_plan'), gate_ok=True,
        drift=dict(pre_median_ms=pre_median, post_median_ms=post_median, percent=drift_pct, stable=stable,
                   policy='>10% marks unstable; no best-run selection; no automatic retest'),
        pairs=pair_stats, pairing=[list(p) for p in PAIRS], improved_pairs=improved, typical_reduction=typical,
        p95_regression=p95_regression, rss_trend=dict(values_kb=rss_values, complete=rss_complete, ok=rss_ok),
        cache_trend=dict(values=cache_values, ok=cache_ok),
        total_counts=dict(formal=len([p for p in passes if p['phase'] == 'formal']),
                          warmup=len([p for p in passes if p['phase'] == 'warmup']),
                          drift=len(drift), frames_per_pass=len(config['times'])),
        unsupported=dict(engine_private_memory=(not memory_supported),
                         note=('System.getMemoryUsage is unavailable; RSS sampled externally.'
                               if not memory_supported else
                               'System.getMemoryUsage supported; RSS sampled externally as an independent check.')),
        limits=([] if memory_supported else ['System.getMemoryUsage unsupported; private-memory conclusion limited']),
        host_audio_muted='HOST_AUDIO_MUTED' in log, host_exceptions=validation['checks'].get('host_exception_count'),
        android_device_verified=False,
        source=dict(round=round_dir.name, correctness_sha256=sha256_path(round_dir / 'correctness.json'),
                    benchmark_log=str(engine.log_path), benchmark_log_sha256=proc_info['log_sha256'],
                    runner_sha256=sha256_path(Path(__file__)), fixture_sha256=sha256_path(FIXTURE),
                    production_sha256=sha256_path(PRODUCTION), engine_sha256=sha256_path(ENGINE),
                    inputs_sha256=canonical_sha(after_manifest['inputs']),
                    payload_patch_sha256=proc_info.get('patch_sha256')))
    (round_dir / 'decision.json').write_text(json.dumps(decision_data, ensure_ascii=False, indent=2), encoding='utf8')
    (round_dir / 'benchmark-passes.json').write_text(json.dumps(
        dict(ok=validation['ok'], failures=validation['failures'], checks=validation['checks'], generated=now_bj(),
             engine=proc_info, passes=passes, pair_stats=pair_stats, expected=expected,
             inputs_same_after=inputs_same), ensure_ascii=False, indent=2), encoding='utf8')
    source_inputs(round_dir, dict(mode='benchmark', started=started, exit_code=0 if validation['ok'] else 1))
    source_path = round_dir / 'source-inputs.json'
    decision_data['source_inputs'] = str(source_path)
    decision_data['source_inputs_sha256'] = sha256_path(source_path)
    (round_dir / 'decision.json').write_text(json.dumps(decision_data, ensure_ascii=False, indent=2), encoding='utf8')
    profile_stub(round_dir, 'R003 scope is gate/lifecycle repair plus benchmark; no segmented probe added.')
    candidate_comparison(round_dir, 'benchmark')
    removed = retain_rounds(2, protect=round_dir)
    print(json.dumps(dict(ok=validation['ok'], decision=decision, round=str(round_dir), removed=removed,
                          improved=improved, typical=typical, drift=drift_pct,
                          failures=validation['failures']), ensure_ascii=False))
    return 0 if validation['ok'] else 1


def cmd_smoke(args):
    started = now_bj()
    round_dir = new_round('R003-smoke', 'smoke')
    write_manifest(round_dir, refresh=True)
    case = dict(case_id='smoke-2frame', kind='advance', table_id='T1', table=cases()[1]['T1'],
                image_a=IMAGE_A, image_b='', times=[0, 500], rebind_index=-1, seek=0,
                matrix=IDENTITY, rgba=[255, 255, 255, 255], add=[0, 0, 0])
    result = run_correctness_case(round_dir, case, args.timeout, mode='smoke', inject=args.inject)
    expected_fail = bool(args.inject)
    ok = (not expected_fail and result['ok']) or (expected_fail and not result['ok'])
    cleanup = result.get('checks') or {}
    report = dict(schema=SCHEMA, ok=ok, inject=args.inject or None, generated=now_bj(),
                  round=round_dir.name, result=result, normal_no_exception=(
                      result['engine'].get('host_exception_count') == 0),
                  injection=dict(mode=args.inject or None, expected_fail=expected_fail,
                                 helper_detected=(not result['ok']),
                                 cleanup_ok=cleanup.get('cleanup_ok'),
                                 trace_archive=cleanup.get('trace_archive')),
                  note=('Negative smoke is accepted only when the real fixture helper detected the failure; '
                        'an unconditional test-only fail cannot satisfy this path.'))
    (round_dir / 'smoke.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf8')
    source_inputs(round_dir, dict(mode='smoke', started=started, exit_code=0 if (ok and not expected_fail) else 1))
    removed = retain_rounds(2)
    print(json.dumps(dict(ok=ok, inject=args.inject or None, round=str(round_dir), removed=removed,
                          failures=result['failures'], host_exceptions=result['engine'].get('host_exception_count')),
                     ensure_ascii=False))
    return 0 if (ok and not expected_fail) else 1


def cmd_profile(args):
    round_dir = Path(args.round) if args.round else (latest_round() or new_round('R003-profile', 'profile'))
    data = profile_stub(round_dir, 'Not run in R003: no production probe or native interface added.')
    print(json.dumps(dict(status=data['status'], round=str(round_dir)), ensure_ascii=False))
    return 0


# ------------------------------------------------------------------- selftest
SELFTEST_CASES = [
    ('positive', 0, ''),
    ('r_plus_one', 1, 'pixel_diff'),
    ('alpha_plus_one', 1, 'pixel_diff'),
    ('missing_timepoint', 1, 'frame_missing'),
    ('missing_image', 1, 'image_missing'),
    ('forged_pass', 1, 'pixel_diff'),
    ('duplicate_sample', 1, 'duplicate_sample'),
    ('ab_pass_only', 1, 'mode_marker'),
    ('fail_then_pass', 1, 'fail_marker'),
    ('engine_exit', 1, 'engine_exit'),
    ('cleanup_missing', 1, 'cleanup_missing'),
    ('cleanup_ok_zero', 1, 'cleanup_failed'),
    ('cleanup_error_then_success', 1, 'cleanup_duplicate'),
    ('late_exception', 1, 'host_exception'),
    ('missing_all_trace', 1, 'trace_missing'),
    ('wrong_time', 1, 'frame_time'),
    ('duplicate_trace', 1, 'duplicate_trace'),
    ('wrong_trace_sample', 1, 'wrong sample/path'),
    ('trace_node_count', 1, 'nodes'),
    ('trace_declared_count', 1, 'declared clocks'),
    ('missing_trace_b', 1, 'trace_missing'),
    ('benchmark_positive', 0, ''),
    ('missing_pass', 1, 'pass_missing'),
    ('benchmark_negative_ms', 1, 'negative_ms'),
    ('benchmark_duplicate_key', 1, 'duplicate_key'),
    ('benchmark_ready_false', 1, 'ready_state'),
    ('benchmark_missing_begin', 1, 'begin_marker'),
    ('benchmark_cleanup_errors', 1, 'cleanup_errors'),
    ('benchmark_negative_cache', 1, 'negative_counter'),
    ('benchmark_negative_loads', 1, 'negative_counter'),
    ('benchmark_memory_unmarked', 1, 'memory_unsupported_unmarked'),
    ('benchmark_wrong_begin', 1, 'begin_mismatch'),
    ('gate_failed_correctness', 3, 'correctness ok is not true'),
    ('gate_partial_correctness', 3, 'correctness not complete'),
    ('gate_input_mismatch', 3, 'inputs hash mismatch'),
    ('gate_tampered_frame', 3, 'frame identity mismatch'),
    ('gate_clock_mismatch', 3, 'clock.equal not true'),
    ('gate_sound_mismatch', 3, 'sounds.equal not true'),
    ('gate_nonzero_diff', 3, 'diff_pixels'),
    ('gate_missing_counts', 3, 'nodes.count_a missing'),
    ('gate_rebind_control', 3, 'rebind control mismatch'),
    ('gate_payload_mismatch', 3, 'payload hash mismatch'),
    ('gate_trace_receipt_missing', 3, 'trace receipt missing'),
    ('gate_input_after_mismatch', 3, 'inputs changed between correctness and after manifest'),
    ('gate_stale_selftest', 3, 'selftest validator hash mismatch'),
    ('gate_selftest_child_failed', 3, 'selftest positive failed'),
    ('gate_selftest_missing_case', 3, 'selftest missing cases'),
    ('gate_selftest_duplicate_case', 3, 'selftest duplicate cases'),
    ('gate_clock_frame_mismatch', 3, 'trace clocks != frame clocks count'),
    ('gate_ab_semantics', 3, 'trace archive A/B semantics differ'),
    ('input_changed_midrun', 1, 'INPUTS_CHANGED_MIDRUN PASS'),
]


def encode_source(name, alphabet=None):
    alphabet = alphabet or source_alphabet()
    digits = '0123456789abcdefghijklmnopqrstuvwxyz'
    out = []
    for ch in name:
        index = alphabet.index(ch)
        out.append(digits[index // 1296] + digits[(index // 36) % 36] + digits[index % 36])
    return ''.join(out)


def _trace_text(nodes=1, clocks=1, events=1, sounds=1, tagged=True):
    node = 'n=0;src=image:' + encode_source(IMAGE_A) + ';rev=0;w=1280;h=720;rect=0,0,1280,720;' \
           'mat=1,0,0,0,1,0,0,0,1,0,0,0;o=255;b=0'
    text = 'N' + ('|' + node if nodes else '')
    text += '#C' + ('|k=726f6f74;m=616476;in=0;tr=0:0:0' if clocks else '')
    text += '#E' + ('|e=1;tr=0;t=0;key=0;st=61;v=0' if events else '')
    text += '#S' + ('|k=726f6f74;tr=0;st=61;v=256;t=0;played=1' if sounds else '')
    return text


def _write_synth_run(directory, variant, kind):
    directory = _ensure_selftest_child(directory)
    if directory.exists():
        shutil.rmtree(directory)
    (directory / 'frames').mkdir(parents=True)
    if kind == 'correctness':
        case = dict(case_id='selftest', kind='advance', table_id='S', image_a='synthetic', image_b='',
                    times=[0, 500], rebind_index=-1, seek=0, matrix=IDENTITY,
                    rgba=[255, 255, 255, 255], add=[0, 0, 0])
        expected = dict(mode='correctness', case=case,
                        frames=[dict(case_id='selftest', sample_id='s-00', idx=0, time=0, reenter=0, revision=0, kind='advance'),
                                dict(case_id='selftest', sample_id='s-01', idx=1, time=500, reenter=0, revision=0, kind='advance')],
                        require_planned=False, rebind=False)
        (directory / 'expected.json').write_text(json.dumps(expected, ensure_ascii=False, indent=2), encoding='utf8')
        base = np.zeros((720, 1280, 4), dtype=np.uint8)
        base[..., 0] = 12
        base[..., 1] = 34
        base[..., 2] = 56
        base[..., 3] = 255
        log = ['HOST_AUDIO_MUTED final mixer=0; decoding and channel volume unchanged',
               'SHAB_MODE correctness case=selftest table=S image=synthetic kind=advance seek=0 muted=1',
               'SHAB_READY ready=1 system_ready=1 qabmp=1 transitions=1 muted=1 buttons=0',
               'CB_BEGIN case=selftest frames=2 traces=4 startup=patched_first_ks muted=1']
        for spec in expected['frames']:
            sid = spec['sample_id']
            a = base.copy()
            b = base.copy()
            if variant == 'r_plus_one' and sid == 's-00':
                a[1, 1, 0] = (int(a[1, 1, 0]) + 1) % 256
            if variant == 'alpha_plus_one' and sid == 's-00':
                a[3, 2, 3] = 254
            if variant == 'forged_pass':
                a[7, 5, 1] = (int(a[7, 5, 1]) + 1) % 256
            write_bmp32(directory / 'frames' / f'{sid}_A.bmp', a)
            write_bmp32(directory / 'frames' / f'{sid}_B.bmp', b)
            text = _trace_text()
            for path in ('A', 'B'):
                name = f'{sid}_{path}_trace.bmp'
                write_trace_bmp(directory / 'frames' / name, text)
                log.append(f'CB_TRACE sample={sid} path={path} case=selftest idx={spec["idx"]} t={spec["time"]} '
                           f'reenter=0 file=frames/{name} bytes={len(text)} hash={trace_hash(text)} nodes=1 '
                           f'clocks=1 events=1 sounds=1')
            log.append(f'CB_FRAME sample={sid} idx={spec["idx"]} case=selftest t={spec["time"]} kind=advance '
                       f'reenter=0 revision=0 a=frames/{sid}_A.bmp b=frames/{sid}_B.bmp render_a_ms=1 '
                       f'snapshot_a_ms=1 render_b_ms=1 snapshot_b_ms=1 planned_a=0 planned_b=0 '
                       f'nodes_a=1 nodes_b=1 memory=-1')
        if variant == 'missing_timepoint':
            log = [line for line in log if 'sample=s-01' not in line]
            for name in ('s-01_A.bmp', 's-01_B.bmp'):
                (directory / 'frames' / name).unlink(missing_ok=True)
        if variant == 'missing_image':
            (directory / 'frames' / 's-00_B.bmp').unlink(missing_ok=True)
        if variant == 'duplicate_sample':
            dup = [line for line in log if 'CB_FRAME sample=s-00' in line][0]
            log.append(dup)
        if variant == 'missing_all_trace':
            log = [line for line in log if 'CB_TRACE ' not in line]
        if variant == 'wrong_time':
            log = [line.replace('t=500', 't=777') if 'sample=s-01' in line else line for line in log]
        if variant == 'duplicate_trace':
            dup = [line for line in log if 'CB_TRACE sample=s-00 path=A' in line][0]
            log.append(dup)
        if variant == 'wrong_trace_sample':
            log = [line.replace('CB_TRACE sample=s-00 path=A', 'CB_TRACE sample=s-99 path=A')
                   if 'CB_TRACE sample=s-00 path=A' in line else line for line in log]
        if variant == 'trace_node_count':
            log = [line.replace('nodes_a=1', 'nodes_a=2') if 'CB_FRAME sample=s-00' in line else line for line in log]
        if variant == 'trace_declared_count':
            log = [line.replace('clocks=1', 'clocks=2') if 'CB_TRACE sample=s-00 path=A' in line else line
                   for line in log]
        if variant == 'missing_trace_b':
            log = [line for line in log if 'CB_TRACE sample=s-00 path=B' not in line]
        if variant == 'ab_pass_only':
            log = ['HOST_AUDIO_MUTED final mixer=0', 'AB_PASS']
        if variant == 'fail_then_pass':
            log.append('SHAB_FAIL boom')
            log.append('AB_PASS')
        if variant == 'cleanup_missing':
            pass
        elif variant == 'cleanup_ok_zero':
            log.append('SHAB_CLEAN ok=0 errors=boom planned=0 owners=0 temps=0 singles=0')
        elif variant == 'cleanup_error_then_success':
            log.append('SHAB_CLEAN ok=0 errors=boom planned=0 owners=0 temps=0 singles=0')
            log.append('SHAB_CLEAN ok=1 errors= planned=0 owners=0 temps=0 singles=0')
        else:
            log.append('SHAB_CLEAN ok=1 errors= planned=0 owners=0 temps=0 singles=0')
        if variant != 'ab_pass_only':
            log.append('CB_DONE muted=1 planned=0 elapsed=10')
        log.append('SHAB_EXIT requested=1 exit=0')
        if variant == 'late_exception':
            log.append('==== An exception occured at buttonlayer.tjs(17)[(function) finalize] ====')
        if variant == 'forged_pass':
            log.append('AB_PASS')
        proc = dict(returncode=7 if variant == 'engine_exit' else 0, timed_out=False, duration_s=0.1,
                    log=str(directory / 'stdout.txt'), host_exception_count=0,
                    host_audio_muted=True, payload_hashes={})
        (directory / 'stdout.txt').write_text('\n'.join(log) + '\n', encoding='utf8')
        (directory / 'proc.json').write_text(json.dumps(proc), encoding='utf8')
        return expected
    plan = [dict(phase='warmup', **{'pass': 0}, path='A'), dict(phase='warmup', **{'pass': 0}, path='B')]
    plan += [dict(phase='formal', **{'pass': i}, path=p) for i, p in enumerate('ABBAABBA', start=1)]
    plan += [dict(phase='drift', **{'pass': 0}, path='A'), dict(phase='drift', **{'pass': 1}, path='A')]
    times = [0, 33, 67]
    drift = [0, 33]
    expected = dict(mode='benchmark', plan=plan, times=times, drift_times=drift)
    log = ['HOST_AUDIO_MUTED final mixer=0',
           'SHAB_READY ready=1 system_ready=1 qabmp=1 transitions=1 muted=1 buttons=9 memory_supported=1',
           'SHAB_MODE benchmark passes=12 image=x table=T1 muted=1',
           'BM_BEGIN plan=12 frames=3 drift=2']
    for entry in plan:
        n = 2 if entry['phase'] == 'drift' else 3
        base_times = drift if entry['phase'] == 'drift' else times
        frames = ','.join(f'{t}:{i + 1}' for i, t in enumerate(base_times))
        total = sum(i + 1 for i in range(n))
        planned = 1 if entry['path'] == 'B' else 0
        log.append(f"BM_PASS phase={entry['phase']} pass={entry['pass']} path={entry['path']} frames={frames} "
                   f"total_ms={total} zero_ms=0 wall_ms={total + 1} raster=1 paint_ops=0 resize=1 loads=0 "
                   f"planned={planned} pixels=1 shared=0 cache0=1 cache1=1 nodes=1 paint_entries=1 sounds=0 "
                   f"memory=48 muted=1")
    if variant == 'missing_pass':
        log = [line for line in log if 'pass=8 ' not in line]
    if variant == 'benchmark_negative_ms':
        log = [line.replace('frames=0:1,33:2,67:3', 'frames=0:-1,33:2,67:3').replace('total_ms=6', 'total_ms=4')
               if 'pass=1 ' in line else line for line in log]
    if variant == 'benchmark_duplicate_key':
        log = [line + ' paint_entries=1' if 'BM_PASS ' in line else line for line in log]
    if variant == 'benchmark_ready_false':
        log = [line.replace('ready=1 system_ready=1', 'ready=0 system_ready=0') for line in log]
    if variant == 'benchmark_missing_begin':
        log = [line for line in log if 'BM_BEGIN ' not in line]
    if variant == 'benchmark_negative_cache':
        log = [re.sub(r'cache[01]=\d+', lambda z: z.group(0).split('=')[0] + '=-1', line) for line in log]
    if variant == 'benchmark_negative_loads':
        log = [line.replace(' loads=0 ', ' loads=-1 ') for line in log]
    if variant == 'benchmark_memory_unmarked':
        log = [line.replace('memory=48', 'memory=-1') for line in log]
    if variant == 'benchmark_wrong_begin':
        log = [line.replace('BM_BEGIN plan=12', 'BM_BEGIN plan=11') for line in log]
    log.append('SHAB_CLEAN ok=1 errors= planned=0 owners=0 temps=0 singles=0')
    if variant == 'benchmark_cleanup_errors':
        log[-1] = 'SHAB_CLEAN ok=1 errors=release_failed planned=0 owners=0 temps=0 singles=0'
    log.append('BM_DONE muted=1 planned=0 elapsed=10')
    log.append('SHAB_EXIT requested=1 exit=0')
    proc = dict(returncode=0, timed_out=False, duration_s=0.1, log=str(directory / 'stdout.txt'),
                host_exception_count=0, host_audio_muted=True, payload_hashes={})
    (directory / 'stdout.txt').write_text('\n'.join(log) + '\n', encoding='utf8')
    (directory / 'proc.json').write_text(json.dumps(proc), encoding='utf8')
    return expected


def cmd_validate(args):
    directory = Path(args.validate_correctness or args.validate_benchmark)
    expected = json.loads((directory / 'expected.json').read_text(encoding='utf8'))
    log = (directory / 'stdout.txt').read_text(encoding='utf8')
    proc = json.loads((directory / 'proc.json').read_text(encoding='utf8'))
    if args.validate_correctness:
        result = validate_correctness_run(directory, expected, log, proc)
    else:
        result = validate_benchmark_run(directory, expected, log, proc)
    (directory / 'validation.json').write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf8')
    print(json.dumps(dict(ok=result['ok'], failures=result['failures']), ensure_ascii=False))
    return 0 if result['ok'] else 1


def _fake_selftest_report():
    cases = [dict(case='help', expected_exit=0, expected_reason='', actual_exit=0, ok=True, stdout='ok')]
    for name, expected_exit, expected_reason in SELFTEST_CASES:
        cases.append(dict(case=name, expected_exit=expected_exit, expected_reason=expected_reason,
                          actual_exit=expected_exit, ok=True, stdout='fixture'))
    return dict(schema=SCHEMA, ok=True, generated=now_bj(), mode='fixture',
                validator_sha256=sha256_path(Path(__file__)), fixture_sha256=sha256_path(FIXTURE),
                inputs_sha256=canonical_sha(input_inputs(refresh=True)), cases=cases)


def _fake_frame(case, spec):
    text = _trace_text()
    digest = sha256_bytes(text.encode('utf8'))
    receipt = dict(nodes=1, clocks=1, events=1, sounds=1,
                   declared=dict(nodes=1, clocks=1, events=1, sounds=1),
                   bytes=len(text), text_sha256=digest)
    record = dict(sample_id=spec['sample_id'], idx=spec['idx'], time=spec['time'],
                  reenter=spec['reenter'], revision=spec['revision'], kind=spec['kind'],
                  render_a_ms=1, snapshot_a_ms=1, render_b_ms=1, snapshot_b_ms=1,
                  planned_a=0, planned_b=1,
                  diff=dict(equal=True, diff_pixels=0, max_rgba=[0, 0, 0, 0], first_diff_xy=None,
                            a_value=None, b_value=None, a_sha256=digest, b_sha256=digest),
                  nodes=dict(equal=True, count_a=1, count_b=1,
                             sha256_a=sha256_bytes(b'nodes'), sha256_b=sha256_bytes(b'nodes')),
                  clock=dict(equal=True, count_a=1, count_b=1),
                  events=dict(equal=True, count_a=1, count_b=1),
                  sounds=dict(equal=True, count_a=1, count_b=1),
                  traces=dict(A=dict(receipt), B=dict(receipt)), ok=True)
    if case['kind'] == 'rebind' and spec['reenter'] == 0:
        record['rebind'] = dict(after=spec['revision'] >= 2, matches_expected_control=True,
                                diff_pixels=0, first_diff_xy=None)
    return record


def _fake_trace_records(case, frames):
    records = []
    for frame in frames:
        text = _trace_text()
        for path in ('A', 'B'):
            records.append(dict(sample=frame['sample_id'], path=path, case=case['case_id'],
                                idx=frame['idx'], t=frame['time'], reenter=frame['reenter'],
                                nodes=1, clocks=1, events=1, sounds=1,
                                declared=dict(nodes=1, clocks=1, events=1, sounds=1),
                                text=text))
    return records


def _fake_round(base, name, variant):
    path = _ensure_selftest_child(Path(base) / name)
    if path.exists():
        raise ValueError(f'refusing to remove unmarked selftest fixture: {path}')
    path.mkdir(parents=True)
    (path / '.shutter-ab-round.json').write_text(json.dumps(
        dict(schema=SCHEMA, round=name, role='correctness', created=now_bj()), ensure_ascii=False), encoding='utf8')
    write_manifest(path, refresh=True)
    write_manifest(path, 'input_manifest.after.json')
    all_cases, _ = cases()
    case_reports = []
    for case in all_cases:
        frames = []
        for f in expected_frames(case):
            frames.append(_fake_frame(case, f))
        case_dir = path / 'cases' / case['case_id']
        case_dir.mkdir(parents=True, exist_ok=True)
        checks = dict(source_files={}, cleanup_ok=True)
        checks['trace_archive'] = write_trace_archive(case_dir, _fake_trace_records(case, expected_frames(case)))
        if case['kind'] == 'cancel':
            checks['cancel'] = dict(errors='0', had_root='1', had_nodes='1')
        engine = dict(returncode=0, timed_out=False, host_exception_count=0, host_audio_muted=True,
                      payload_hashes=payload_info()['key_hashes'])
        case_reports.append(dict(case_id=case['case_id'], ok=True, failures=[], engine=engine,
                                 checks=checks, frames=frames))
    frames_expected = sum(len(expected_frames(c)) for c in all_cases)
    report = dict(schema=SCHEMA, ok=True, complete=True, partial=False, generated=now_bj(),
                  round=name, cases=case_reports,
                  expected=dict(case_ids=[c['case_id'] for c in all_cases],
                                frames=[dict(case_id=c['case_id'], sample_id=f['sample_id'], idx=f['idx'],
                                             time=f['time'], reenter=f['reenter'], revision=f['revision'],
                                             kind=f['kind'])
                                        for c in all_cases for f in expected_frames(c)]),
                  aggregate=dict(frames_expected=frames_expected, frames_actual=frames_expected,
                                 frames_ok=frames_expected, traces_expected=frames_expected * 2,
                                 traces_actual=frames_expected * 2, traces_ok=frames_expected * 2,
                                 host_exceptions=0, cleanup_ok=len(all_cases), trace_archives=len(all_cases)),
                  inputs_sha256=canonical_sha(input_inputs(refresh=True)),
                  input_manifest_sha256=sha256_path(path / 'input_manifest.json'),
                  input_manifest_after_sha256=sha256_path(path / 'input_manifest.after.json'),
                  inputs_same_after=True, host_audio_muted=True, host_exceptions=0,
                  production_sha256=sha256_path(PRODUCTION), planned_default=False)
    if variant == 'gate_failed_correctness':
        report['ok'] = False
        report['complete'] = False
    if variant == 'gate_partial_correctness':
        report['complete'] = False
        report['partial'] = True
    if variant == 'gate_input_mismatch':
        report['inputs_sha256'] = '0' * 64
    if variant == 'gate_tampered_frame':
        report['cases'][0]['frames'][0]['time'] = 777
    if variant == 'gate_clock_mismatch':
        report['cases'][0]['frames'][0]['clock']['equal'] = False
    if variant == 'gate_sound_mismatch':
        report['cases'][0]['frames'][0]['sounds']['equal'] = False
    if variant == 'gate_nonzero_diff':
        report['cases'][0]['frames'][0]['diff'].update(diff_pixels=1, max_rgba=[1, 0, 0, 0])
    if variant == 'gate_missing_counts':
        report['cases'][0]['frames'][0]['nodes'] = {'equal': True}
        report['cases'][0]['frames'][0]['clock'] = {'equal': True}
    if variant == 'gate_rebind_control':
        report['cases'][3]['frames'][0]['rebind']['matches_expected_control'] = False
    if variant == 'gate_payload_mismatch':
        report['cases'][0]['engine']['payload_hashes'] = {'inflated': 'payload'}
    if variant == 'gate_trace_receipt_missing':
        report['cases'][0]['frames'][0]['traces']['A'] = None
    if variant == 'gate_input_after_mismatch':
        after_path = path / 'input_manifest.after.json'
        after = json.loads(after_path.read_text(encoding='utf8'))
        after['inputs']['payload']['key_hashes']['scenario/first.ks'] = '0' * 64
        after_path.write_text(json.dumps(after, ensure_ascii=False, indent=2), encoding='utf8')
        report['input_manifest_after_sha256'] = sha256_path(after_path)
    if variant == 'gate_clock_frame_mismatch':
        # Summary says two clocks per path; each receipt and its archived raw text
        # still say one. Only the summary<->trace association can catch this; the
        # R003 defect read record['clocks'] (absent) and skipped the comparison.
        report['cases'][0]['frames'][0]['clock'] = dict(equal=True, count_a=2, count_b=2)
    if variant == 'gate_ab_semantics':
        # Keep every per-path receipt byte-for-byte consistent with its own raw
        # text and N/C/E/S counts; only the A/B semantic text differs.
        case_id = all_cases[0]['case_id']
        frames0 = expected_frames(all_cases[0])
        sample0 = frames0[0]['sample_id']
        records = _fake_trace_records(all_cases[0], frames0)
        changed_text = None
        for record in records:
            if record['sample'] == sample0 and record['path'] == 'B':
                record['text'] = record['text'].replace('v=0', 'v=1')
                changed_text = record['text']
        frame0 = report['cases'][0]['frames'][0]
        encoded = changed_text.encode('utf8')
        frame0['traces']['B'].update(bytes=len(encoded), text_sha256=sha256_bytes(encoded))
        report['cases'][0]['checks']['trace_archive'] = write_trace_archive(
            path / 'cases' / case_id, records)
    (path / 'correctness.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf8')
    return path


def _targeted_gate_isolation(variant, path):
    """Prove the two gate negatives fail only on their targeted association."""
    all_cases, _ = cases()
    case = all_cases[0]
    frames = expected_frames(case)
    report = json.loads((Path(path) / 'correctness.json').read_text(encoding='utf8'))
    case_report = report['cases'][0]
    frame0 = case_report['frames'][0]
    frames_by_id = {f['sample_id']: f for f in case_report['frames']}
    archive_failures = []
    verify_trace_archive(Path(path) / 'cases' / case['case_id'],
                         case_report['checks'].get('trace_archive'), frames,
                         frames_by_id, archive_failures, case['case_id'])
    core = core_frame_failures(frame0, frames[0], case, 'direct')
    detail = json.dumps(dict(core=core, archive=archive_failures), ensure_ascii=False)
    if variant == 'gate_clock_frame_mismatch':
        hits = [item for item in core if 'trace clocks != frame clocks count' in item]
        return len(hits) == 2 and len(core) == 2 and not archive_failures, detail
    hits = [item for item in archive_failures if 'trace archive A/B semantics differ' in item]
    return not core and len(hits) == 1 and len(archive_failures) == 1, detail


def _input_changed_midrun_child(base):
    """Zero-engine negative: an input changes after the before manifest is fixed."""
    base = _ensure_selftest_base(base)
    child = _ensure_selftest_child(Path(base) / 'input_changed_midrun')
    if child.exists():
        raise ValueError(f'refusing to remove unmarked input-change fixture: {child}')
    child.mkdir(parents=True)
    (child / '.shutter-ab-round.json').write_text(json.dumps(
        dict(schema=SCHEMA, round=child.name, role='correctness', created=now_bj()),
        ensure_ascii=False), encoding='utf8')
    task_copy = child / 'task-copy.md'
    shutil.copy2(TASK_DOC, task_copy)
    original = dict(TASK_DOC=TASK_DOC, run_correctness_case=globals()['run_correctness_case'],
                    retain_rounds=globals()['retain_rounds'])
    state = dict(captured=None, before_sha=None, calls=0)

    def fake_case(round_dir, case, timeout, mode='correctness', inject=''):
        if state['captured'] is None:
            manifest = Path(round_dir) / 'input_manifest.json'
            state['captured'] = sha256_path(manifest)
            state['before_sha'] = json.loads(
                manifest.read_text(encoding='utf8'))['inputs']['task']['sha256']
            task_copy.write_text(task_copy.read_text(encoding='utf8') + '\nmid-run input change\n',
                                 encoding='utf8')
        state['calls'] += 1
        frames = [dict(sample_id=f['sample_id'], ok=True, traces={'A': {}, 'B': {}})
                  for f in expected_frames(case)]
        return dict(ok=True, failures=[], checks={'cleanup_ok': True},
                    engine=dict(returncode=0, timed_out=False, host_exception_count=0,
                                host_audio_muted=True, log=None, payload_hashes={}),
                    frames=frames)

    globals()['TASK_DOC'] = task_copy
    globals()['run_correctness_case'] = fake_case
    globals()['retain_rounds'] = lambda keep=2, protect=None: []
    try:
        code = cmd_correctness(argparse.Namespace(round=str(child), timeout=1, only_case=None))
    finally:
        globals()['TASK_DOC'] = original['TASK_DOC']
        globals()['run_correctness_case'] = original['run_correctness_case']
        globals()['retain_rounds'] = original['retain_rounds']
    report = json.loads((child / 'correctness.json').read_text(encoding='utf8'))
    before = json.loads((child / 'input_manifest.json').read_text(encoding='utf8'))
    after = json.loads((child / 'input_manifest.after.json').read_text(encoding='utf8'))
    before_sha = before['inputs']['task']['sha256']
    after_sha = after['inputs']['task']['sha256']
    current_before_sha256 = sha256_path(child / 'input_manifest.json')
    facts = dict(
        cli_exit=code, report_ok=report.get('ok'), report_complete=report.get('complete'),
        partial=report.get('partial'), inputs_same_after=report.get('inputs_same_after'),
        fake_cases=state['calls'], before_sha256=before_sha[:16], after_sha256=after_sha[:16],
        before_file_unchanged=state['captured'] == current_before_sha256,
        before_input_preserved=before_sha == state['before_sha'],
        after_input_changed=after_sha != before_sha,
        report_binds_before_file=report.get('input_manifest_sha256') == current_before_sha256)
    passed = (code == 1 and facts['report_ok'] is False and facts['report_complete'] is False
              and facts['partial'] is False and facts['inputs_same_after'] is False
              and facts['before_file_unchanged'] and facts['before_input_preserved']
              and facts['after_input_changed'] and facts['report_binds_before_file'])
    print('INPUTS_CHANGED_MIDRUN ' + ('PASS ' if passed else 'FAIL ')
          + json.dumps(facts, ensure_ascii=False))
    return 1 if passed else 4


def _selftest_child(variant, base):
    base = _ensure_selftest_base(base)
    if variant == 'input_changed_midrun':
        return _input_changed_midrun_child(base)
    if variant.startswith('gate_'):
        path = _fake_round(base, variant, variant)
        report = _fake_selftest_report()
        if variant in ('gate_clock_frame_mismatch', 'gate_ab_semantics'):
            isolated, detail = _targeted_gate_isolation(variant, path)
            if not isolated:
                print('TARGET_NOT_ISOLATED ' + detail)
                return 4
        if variant == 'gate_stale_selftest':
            report['validator_sha256'] = '0' * 64
        if variant == 'gate_selftest_child_failed':
            for case in report['cases']:
                if case['case'] == 'positive':
                    case.update(ok=False, actual_exit=1, expected_exit=0)
        if variant == 'gate_selftest_missing_case':
            report['cases'] = [case for case in report['cases'] if case['case'] != 'alpha_plus_one']
        if variant == 'gate_selftest_duplicate_case':
            report['cases'].append(copy.deepcopy(report['cases'][1]))
        selftest_path = base / (variant + '-selftest.json')
        selftest_path.write_text(json.dumps(report, ensure_ascii=False), encoding='utf8')
        correctness_before = sha256_path(path / 'correctness.json')
        launched = []
        real_run_engine = globals()['run_engine']

        def blocked(*args, **kwargs):
            launched.append(1)
            raise RuntimeError('engine launch blocked by gate probe')

        globals()['run_engine'] = blocked
        try:
            code = cmd_benchmark(argparse.Namespace(round=str(path), timeout=30,
                                                    selftest_path=str(selftest_path),
                                                    gate_probe=True, gate_only=False))
        finally:
            globals()['run_engine'] = real_run_engine
        if launched:
            print('GATE_WRONG_LAUNCH engine_calls=' + str(len(launched)))
            return 4
        if (path / 'benchmark').exists() or (path / 'benchmark.csv').exists():
            print('GATE_WROTE_ARCHIVE')
            return 4
        if sha256_path(path / 'correctness.json') != correctness_before:
            print('GATE_OVERWROTE_CORRECTNESS')
            return 4
        if code != 3:
            print('GATE_WRONG_CODE ' + str(code))
            return 4
        print('GATE_REJECTED launched=0 engine_calls=0')
        return 3
    kind = 'benchmark' if variant.startswith('benchmark') or variant in ('missing_pass',) else 'correctness'
    directory = base / variant
    expected = _write_synth_run(directory, variant, kind)
    (directory / 'expected.json').write_text(json.dumps(expected, ensure_ascii=False, indent=2), encoding='utf8')
    if kind == 'correctness':
        code = main(['--validate-correctness', str(directory)])
    else:
        code = main(['--validate-benchmark', str(directory)])
    validation = json.loads((directory / 'validation.json').read_text(encoding='utf8'))
    expected_exit = next(c[1] for c in SELFTEST_CASES if c[0] == variant)
    if expected_exit == 0:
        return 0 if code == 0 else 4
    if code == 0:
        print('WRONGLY_ACCEPTED')
        return 4
    reason = next((c[2] for c in SELFTEST_CASES if c[0] == variant), '')
    joined = ' '.join(validation.get('failures', []))
    if reason and reason not in joined:
        print('WRONG_REASON ' + joined[:1000])
        return 5
    print('VALIDATOR_REJECTED ' + joined[:500])
    return code


def cmd_selftest(args):
    started = now_bj()
    base = CONTRACT / '_selftest' / uuid.uuid4().hex[:8]
    base.mkdir(parents=True)
    (base / '.shutter-ab-round.json').write_text(json.dumps(
        dict(schema=SCHEMA, round=base.name, role='selftest', created=now_bj()), ensure_ascii=False), encoding='utf8')
    base = _ensure_selftest_base(base)
    help_proc = subprocess.run([sys.executable, '-X', 'utf8', str(Path(__file__)), '--help'],
                               capture_output=True, text=True, encoding='utf8', errors='replace')
    results = []
    ok = help_proc.returncode == 0 and '--mode' in help_proc.stdout
    results.append(dict(case='help', expected_exit=0, actual_exit=help_proc.returncode, ok=ok,
                        stdout=help_proc.stdout[-500:]))
    for variant, expected_exit, expected_reason in SELFTEST_CASES:
        command = [sys.executable, '-X', 'utf8', str(Path(__file__)), '--selftest-child', variant,
                   '--selftest-dir', str(base)]
        proc = subprocess.run(command, capture_output=True, text=True, encoding='utf8', errors='replace')
        reason_ok = (expected_reason == '' or expected_reason in (proc.stdout + proc.stderr))
        case_ok = proc.returncode == expected_exit and reason_ok
        results.append(dict(case=variant, expected_exit=expected_exit, expected_reason=expected_reason,
                            actual_exit=proc.returncode, ok=case_ok,
                            stdout=proc.stdout.strip()[-2000:], stderr=proc.stderr.strip()[-1000:]))
        ok = ok and case_ok
        print(f"[selftest] {variant}: exit={proc.returncode} expected={expected_exit} "
              f"{'PASS' if case_ok else 'FAIL'} {proc.stdout.strip()[:140]}", flush=True)
    report = dict(schema=SCHEMA, ok=ok, generated=now_bj(), mode='cli-validator-and-gate',
                  validator_sha256=sha256_path(Path(__file__)), fixture_sha256=sha256_path(FIXTURE),
                  inputs_sha256=canonical_sha(input_inputs()), cases=results,
                  note='Each child invokes the real validator CLI or the real benchmark gate; negative cases return non-zero.')
    target = Path(args.selftest_out) if args.selftest_out else (CONTRACT / 'selftest.json')
    target.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf8')
    shutil.rmtree(_ensure_selftest_base(base), ignore_errors=True)
    print(json.dumps(dict(ok=ok, path=str(target), failed=[r['case'] for r in results if not r['ok']]),
                     ensure_ascii=False))
    return 0 if ok else 1


# ----------------------------------------------------------------------- main
def main(argv=None):
    parser = argparse.ArgumentParser(
        description='R003 shutter A/B measurement: selftest/smoke/correctness/benchmark/profile.')
    parser.add_argument('--selftest', action='store_true', help='run comparator, validator and gate controls')
    parser.add_argument('--selftest-child', choices=[c[0] for c in SELFTEST_CASES], help=argparse.SUPPRESS)
    parser.add_argument('--selftest-dir', help=argparse.SUPPRESS)
    parser.add_argument('--selftest-out', help='selftest report path (default D:/Dev/TsukiAndroid/shutter-ab-contract/selftest.json)')
    parser.add_argument('--mode', choices=['smoke', 'correctness', 'benchmark', 'profile'], help='isolated measurement mode')
    parser.add_argument('--round', help='round directory; benchmark continues a completed correctness round')
    parser.add_argument('--timeout', type=float, default=600.0, help='per-engine timeout seconds (default 600)')
    parser.add_argument('--only-case', help='debug only: run one correctness case; result is partial and gate-rejected')
    parser.add_argument('--inject', choices=['capture', 'trace', 'release-temp', 'single'],
                        help='smoke: real helper-level controlled cleanup failure injection')
    parser.add_argument('--gate-only', action='store_true', help='benchmark: evaluate the gate without launching an engine')
    parser.add_argument('--gate-probe', action='store_true', help='benchmark: print that no engine was launched on rejection')
    parser.add_argument('--selftest-path', dest='selftest_path', help='benchmark gate: selftest report override')
    parser.add_argument('--validate-correctness', help=argparse.SUPPRESS)
    parser.add_argument('--validate-benchmark', help=argparse.SUPPRESS)
    args = parser.parse_args(argv)
    if args.selftest_child:
        if not args.selftest_dir:
            parser.error('--selftest-dir is required with --selftest-child')
        return _selftest_child(args.selftest_child, args.selftest_dir)
    if args.validate_correctness or args.validate_benchmark:
        return cmd_validate(args)
    if args.selftest:
        return cmd_selftest(args)
    if args.mode == 'smoke':
        return cmd_smoke(args)
    if args.mode == 'correctness':
        return cmd_correctness(args)
    if args.mode == 'benchmark':
        return cmd_benchmark(args)
    if args.mode == 'profile':
        return cmd_profile(args)
    parser.print_help()
    return 2


if __name__ == '__main__':
    sys.exit(main())
