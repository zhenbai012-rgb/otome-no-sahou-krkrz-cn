"""R001 shutter reference/planned measurement runner.

Modes are isolated processes:
  --selftest            comparator and failure-path negative controls
  --mode correctness    full RGBA + events/clock/nodes on fixed cases
  --mode benchmark      render-only A-B-B-A passes with warmup and drift
  --mode profile        explicitly not_run in R001 (no production probes added)

correctness writes BMP32 frames per sample and compares complete 1280x720 RGBA
in Python after the engine exits. benchmark never captures, reads pixels or
writes images. All timings are render-call only; snapshots are timed apart.
"""
import argparse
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
from PIL import Image  # noqa: E402

CONTRACT = Path('D:/Dev/TsukiAndroid/shutter-ab-contract')
FIXTURE = AUDIT / 'android/probe/shutter_ab_fixture.tjs'
PRODUCTION = AUDIT / 'krkr/system/qlie_abmp.ks'
ABMP_SOURCE = AUDIT / 'build/fidelity/abmp-source.json'
ENGINE = ROOT / 'runtime/run/tvpwin32.exe'
RASTER = ROOT / 'runtime/run/plugin/qlieRaster.dll'
TASK_DOC = AUDIT / 'docs/t3-collab/R001-task-dsh-2026-11-26.md'
STATE_DOC = AUDIT / 'docs/t3-collab/state.json'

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
TASK_START_HINT = '2026-11-26T02:04:00+08:00'
BJT = timezone(timedelta(hours=8))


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


def random_table(seed):
    rng = random.Random(seed)
    return [rng.randrange(0, 1 << 24) for _ in range(1024)]


def table_sha(table):
    return sha256_bytes(b''.join(struct.pack('<I', v) for v in table))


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
    base = dict(matrix=IDENTITY, rgba=[255, 255, 255, 255], add=[0, 0, 0], image_b='', rebind_index=-1, seek=0)
    out = [
        dict(base, case_id='c1-advance-t1-ec01', kind='advance', table_id='T1', table=t1,
             image_a=IMAGE_A, times=list(TIMES)),
        dict(base, case_id='c2-advance-t2-idea', kind='advance', table_id='T2', table=t2,
             image_a=IMAGE_B, times=list(TIMES), matrix=MATRIX_TINT, rgba=TINT, add=ADD),
        dict(base, case_id='c3-seek-t2-ec01', kind='advance', table_id='T2', table=t2,
             image_a=IMAGE_A, times=[0, 500, 1500, 3000, 0, 250, 1250, 500, 3000, 16], seek=1),
        dict(base, case_id='c4-rebind-t1', kind='rebind', table_id='T1', table=t1,
             image_a=IMAGE_A, image_b=IMAGE_B, times=[0, 750, 1500, 750, 1500, 3000], rebind_index=2),
        dict(base, case_id='c5-cancel-t1', kind='cancel', table_id='T1', table=t1,
             image_a=IMAGE_A, times=[0, 300, 900]),
    ]
    return out, {'T1': t1, 'T2': t2}


def expected_frames(case):
    frames = []
    for i, t in enumerate(case['times']):
        frames.append(dict(sample_id=f"{case['case_id']}-{i:02d}", idx=i, time=t, reenter=0))
    if case['kind'] == 'cancel':
        frames.append(dict(sample_id=f"{case['case_id']}-reenter", idx='reenter', time=0, reenter=1))
    return frames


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


_PAYLOAD = None


def payload():
    global _PAYLOAD
    if _PAYLOAD is None:
        files = thin_host(collect(), prelude='global.TsukiSkipTitle=true;\n')
        first = files['scenario/first.ks'].decode('utf16')
        first = first.replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]', '[s]')
        first = first.replace('[eval exp="global.QTitle.open(true)"]', '[s]')
        files['scenario/first.ks'] = first.encode('utf8')
        _PAYLOAD = files
    return dict(_PAYLOAD)


def run_engine(run_dir, config, timeout, label):
    run_dir = Path(run_dir)
    if run_dir.exists():
        shutil.rmtree(run_dir)
    (run_dir / 'frames').mkdir(parents=True)
    (run_dir / 'userdata').mkdir()
    files = payload()
    files['AfterInit.tjs'] = b'global.SHAB=' + tjs(config).encode('utf8') + b';\n' + FIXTURE.read_bytes()
    encode_unicode_scripts(files)
    exe = run_dir / 'shutterab.exe'
    shutil.copy2(ENGINE, exe)
    shutil.copytree(ROOT / 'runtime/run/plugin', run_dir / 'plugin')
    write_split_test_xp3(run_dir / 'data.xp3', files)
    log_path = run_dir / 'stdout.txt'
    pass_rss = []
    proc = subprocess.Popen(
        [str(exe), '-readencoding=Shift_JIS', '-datapath=' + str(run_dir / 'userdata')],
        cwd=run_dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
        creationflags=subprocess.CREATE_NO_WINDOW)
    sampler = RssSampler(proc.pid)
    sampler.start()
    stream = proc.stdout

    def reader():
        with log_path.open('wb') as out:
            for raw in iter(stream.readline, b''):
                out.write(raw)
                out.flush()
                text = raw.decode('cp932', 'replace')
                if 'BM_PASS ' in text or 'CB_FRAME ' in text:
                    pass_rss.append((text.strip(), sampler.latest))

    thread = threading.Thread(target=reader, daemon=True)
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
    proc_info = dict(label=label, pid=proc.pid, command=[str(exe), '-readencoding=Shift_JIS', '-datapath=' + str(run_dir / 'userdata')],
                     cwd=str(run_dir), returncode=proc.returncode, timed_out=timed_out,
                     duration_s=round(duration, 3), log=str(log_path), log_sha256=sha256_path(log_path),
                     host_audio_muted=('HOST_AUDIO_MUTED' in log_text),
                     host_finalize_exception=('An exception occured at buttonlayer.tjs' in log_text),
                     peak_rss_kb=sampler.peak, rss_samples_kb=len(sampler.samples))
    (run_dir / 'proc.json').write_text(json.dumps(proc_info, ensure_ascii=False, indent=2), encoding='utf8')
    for name in ('data.xp3', 'patch.xp3', 'shutterab.exe'):
        (run_dir / name).unlink(missing_ok=True)
    shutil.rmtree(run_dir / 'plugin', ignore_errors=True)
    log = log_path.read_bytes().decode('cp932', errors='replace')
    return EngineRun(run_dir, proc, log_path, sampler, duration, timed_out, pass_rss), log, proc_info


def parse_fields(line):
    fields = {}
    for match in re.finditer(r'(\w+)=([^\s]*)', line):
        fields[match.group(1)] = match.group(2)
    return fields


def lines_with(log, token):
    return [line for line in log.splitlines() if token in line]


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
    rgba = np.ascontiguousarray(arr[:, :, [2, 1, 0, 3]])
    return rgba


TRACE_ALPHA = ''.join(chr(c) for c in range(32, 127))


def trace_hash(text):
    h = 5381
    for ch in text:
        code = TRACE_ALPHA.find(ch)
        if code < 0:
            code = 0
        h = (h * 33 + code) & 0x7fffffff
    return h


def decode_trace_file(path, nbytes, expected_hash):
    pixels = load_bmp32(path)
    raw = pixels[:, :, :3].tobytes()
    if nbytes < 0 or nbytes > len(raw):
        raise ValueError('trace byte count exceeds bitmap capacity')
    text = ''.join(TRACE_ALPHA[b] if b < len(TRACE_ALPHA) else ' ' for b in raw[:nbytes])
    if trace_hash(text) != expected_hash:
        raise ValueError('trace hash mismatch')
    return text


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
    nodes = items(sections[0])
    clocks = items(sections[1])
    events = [tuple(x.split('~')) for x in items(sections[2])]
    sounds = [tuple(x.split('~')) for x in items(sections[3])]
    return nodes, clocks, events, sounds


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


def compare_rgba(a, b):
    if a.shape != b.shape:
        return dict(equal=False, reason='size', diff_pixels=None, max_rgba=None, first_diff_xy=None)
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


def write_bmp32(path, rgba):
    rgba = np.ascontiguousarray(rgba)
    rows, width = rgba.shape[:2]
    body = np.ascontiguousarray(rgba[::-1][:, :, [2, 1, 0, 3]]).tobytes()
    header = b'BM' + struct.pack('<IHHI', 54 + len(body), 0, 0, 54)
    header += struct.pack('<IiiHHIIiiII', 40, width, rows, 1, 32, 0, len(body), 2835, 2835, 0, 0)
    Path(path).write_bytes(header + body)


def validate_correctness_run(run_dir, expected, log, proc_info):
    """The single validator used by correctness and by the selftest children."""
    run_dir = Path(run_dir)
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
    if 'SHAB_MODE correctness' not in log:
        fail('mode_marker', 'missing SHAB_MODE correctness')
    if 'SHAB_FAIL' in log:
        fail('fail_marker', 'SHAB_FAIL present')
    if 'AB_PASS' in log or 'AB_FAIL' in log:
        checks['legacy_ab_marker_present'] = True
    if 'SHAB_CLEAN ok=1' not in log:
        fail('cleanup_missing', 'SHAB_CLEAN ok=1 missing')
    if 'CB_DONE' not in log and 'BM_DONE' not in log:
        fail('done_missing', 'no DONE marker')
    if 'muted=1' not in ' '.join(lines_with(log, 'SHAB_MODE')):
        fail('audio_mute', 'fixture did not observe globalVolume=0')
    if 'planned=0' not in ' '.join(lines_with(log, 'CB_DONE')):
        fail('planned_restore', 'plannedEnabled not restored to false')

    frame_lines = lines_with(log, 'CB_FRAME ')
    frames = []
    seen = set()
    for line in frame_lines:
        f = parse_fields(line)
        sid = f.get('sample')
        if not sid:
            fail('frame_malformed', line[:200])
            continue
        if sid in seen:
            fail('duplicate_sample', sid)
            continue
        seen.add(sid)
        frames.append(f)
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

    nodes = {}
    clocks = {}
    sounds = {}
    events = {}
    for line in lines_with(log, 'CB_TRACE '):
        f = parse_fields(line)
        key = (f.get('sample'), f.get('path'))
        trace_path = run_dir / f.get('file', '')
        try:
            text = decode_trace_file(trace_path, int(f.get('bytes', -1)), int(f.get('hash', -1)))
            nodes[key], clocks[key], events[key], sounds[key] = parse_trace_text(text)
        except (ValueError, OSError) as exc:
            fail('trace_decode', f'{key} {exc}')
            nodes[key], clocks[key], events[key], sounds[key] = [], [], [], []
        if trace_path.is_file():
            trace_path.unlink(missing_ok=True)

    out_frames = []
    diff_dir = run_dir / 'diffs'
    kept_diffs = 0
    total_planned_b = 0
    for spec in expected_frames_list:
        sid = spec['sample_id']
        frame = next((f for f in frames if f.get('sample') == sid), None)
        record = dict(sample_id=sid, time=spec['time'], reenter=spec['reenter'])
        if frame is None:
            out_frames.append(record)
            continue
        record.update(dict(render_a_ms=frame.get('render_a_ms'), snapshot_a_ms=frame.get('snapshot_a_ms'),
                           render_b_ms=frame.get('render_b_ms'), snapshot_b_ms=frame.get('snapshot_b_ms'),
                           planned_a=int(frame.get('planned_a', 0)), planned_b=int(frame.get('planned_b', 0)),
                           nodes_a=frame.get('nodes_a'), nodes_b=frame.get('nodes_b')))
        total_planned_b += int(frame.get('planned_b', 0))
        apath = run_dir / frame.get('a', '')
        bpath = run_dir / frame.get('b', '')
        if not apath.is_file():
            fail('image_missing', f'{sid} A {apath.name}')
            record['missing'] = 'A'
            out_frames.append(record)
            continue
        if not bpath.is_file():
            fail('image_missing', f'{sid} B {bpath.name}')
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
        record['diff'] = {k: diff[k] for k in ('equal', 'diff_pixels', 'max_rgba', 'first_diff_xy', 'a_value', 'b_value', 'a_sha256', 'b_sha256') if k in diff}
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
        na = nodes.get((sid, 'A'), [])
        nb = nodes.get((sid, 'B'), [])
        record['nodes'] = dict(count_a=len(na), count_b=len(nb), equal=na == nb,
                               sha256_a=sha256_bytes('\n'.join(na).encode('utf8')),
                               sha256_b=sha256_bytes('\n'.join(nb).encode('utf8')),
                               a=na, b=nb)
        if na != nb:
            fail('node_trace', f'{sid} count {len(na)}/{len(nb)}')
        ca = clocks.get((sid, 'A'), [])
        cb = clocks.get((sid, 'B'), [])
        record['clock'] = dict(equal=ca == cb, a=ca, b=cb)
        if ca != cb:
            fail('clock_state', sid)
        ea = events.get((sid, 'A'), [])
        eb = events.get((sid, 'B'), [])
        record['events'] = dict(equal=ea == eb, count_a=len(ea), count_b=len(eb), a=[list(x) for x in ea], b=[list(x) for x in eb])
        if ea != eb:
            fail('control_event', f'{sid} {len(ea)}/{len(eb)}')
        sa = sounds.get((sid, 'A'), [])
        sb = sounds.get((sid, 'B'), [])
        record['sounds'] = dict(equal=sa == sb, a=[list(x) for x in sa], b=[list(x) for x in sb])
        if sa != sb:
            fail('sound_event', sid)
        if expected.get('rebind') and spec['reenter'] == 0:
            c1p = run_dir / f"frames/{sid}_C1.bmp"
            c2p = run_dir / f"frames/{sid}_C2.bmp"
            if c1p.is_file() and c2p.is_file():
                c1 = load_bmp32(c1p)
                c2 = load_bmp32(c2p)
                after = int(frame.get('rebind', 0)) == 1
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
        out_frames.append(record)

    if expected.get('require_planned') and total_planned_b <= 0:
        fail('planned_not_exercised', 'planned particle container never hit')
    checks['planned_delta_total_b'] = total_planned_b
    checks['control_events_total'] = sum(len(v) for v in events.values())
    checks['sound_events_total'] = sum(len(v) for v in sounds.values())
    checks['node_records_total'] = sum(len(v) for v in nodes.values())
    cancel_lines = lines_with(log, 'CB_CANCEL done=1')
    if expected['case']['kind'] == 'cancel':
        if not cancel_lines:
            fail('cancel_missing', 'CB_CANCEL done=1 missing')
        else:
            cf = parse_fields(cancel_lines[-1])
            checks['cancel'] = dict(errors=cf.get('errors'), had_root=cf.get('had_root'), had_nodes=cf.get('had_nodes'))
            if cf.get('errors') != '0':
                fail('cancel_cleanup', cf.get('errors'))
            if cf.get('had_root') != '1':
                fail('cancel_no_root', 'owner root never allocated')
    host_finalize = 'An exception occured at buttonlayer.tjs' in log
    checks['host_buttonlayer_finalize_exception'] = host_finalize
    checks['host_finalize_note'] = ('Known KAG ButtonLayer.finalize defect on this legacy Windows host after System.exit; '
                                    'outside fixture cleanup and outside render timing.')
    for frame in out_frames:
        if frame.get('render_a_ms') not in (None, '-1') and int(frame['render_a_ms']) < 0:
            fail('render_time', frame['sample_id'])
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
    if 'SHAB_MODE benchmark' not in log:
        fail('mode_marker', 'missing SHAB_MODE benchmark')
    if 'SHAB_FAIL' in log:
        fail('fail_marker', 'SHAB_FAIL present')
    if 'SHAB_CLEAN ok=1' not in log:
        fail('cleanup_missing', 'SHAB_CLEAN ok=1 missing')
    if 'BM_DONE' not in log:
        fail('done_missing', 'BM_DONE missing')
    if 'planned=0' not in ' '.join(lines_with(log, 'BM_DONE')):
        fail('planned_restore', 'plannedEnabled not restored')
    passes = []
    for line in lines_with(log, 'BM_PASS '):
        f = parse_fields(line)
        frames_text = f.get('frames', '')
        frames = []
        if frames_text:
            for item in frames_text.split(','):
                t, ms = item.split(':')
                frames.append((int(t), int(ms)))
        passes.append(dict(phase=f.get('phase'), pass_=int(f.get('pass', -1)), path=f.get('path'),
                           frames=frames, total_ms=int(f.get('total_ms', -1)), zero_ms=int(f.get('zero_ms', -1)),
                           wall_ms=int(f.get('wall_ms', -1)), stats={k: int(f.get(k, 0)) for k in
                                                                      ('raster', 'paint', 'resize', 'loads', 'planned', 'pixels', 'shared')},
                           cache0=int(f.get('cache0', -1)), cache1=int(f.get('cache1', -1)),
                           nodes=int(f.get('nodes', -1)), paint=int(f.get('paint', -1)),
                           sounds=int(f.get('sounds', -1)), memory=int(f.get('memory', -1)),
                           rss_kb=None))
    rss_by_line = {}
    for text, rss in (proc_info.get('pass_rss') or []):
        rss_by_line.setdefault(text, rss)
    expected_plan = expected['plan']
    if len(passes) != len(expected_plan):
        fail('pass_missing', f'{len(passes)}/{len(expected_plan)}')
    else:
        for got, want in zip(passes, expected_plan):
            if (got['phase'], got['pass_'], got['path']) != (want['phase'], want['pass'], want['path']):
                fail('pass_order', f"{got['phase']}/{got['pass_']}/{got['path']} != {want['phase']}/{want['pass']}/{want['path']}")
    expected_count = len(expected['times'])
    expected_drift = len(expected['drift_times'])
    for got in passes:
        want = expected_drift if got['phase'] == 'drift' else expected_count
        if len(got['frames']) != want:
            fail('pass_frames', f"{got['phase']}/{got['pass_']}/{got['path']} {len(got['frames'])}/{want}")
        if got['total_ms'] != sum(ms for _, ms in got['frames']):
            fail('pass_total', f"{got['phase']}/{got['pass_']}/{got['path']}")
        times = [t for t, _ in got['frames']]
        if times != (expected['drift_times'] if got['phase'] == 'drift' else expected['times']):
            fail('pass_times', f"{got['phase']}/{got['pass_']}/{got['path']}")
    if len([p for p in passes if p['phase'] == 'formal']) != 8:
        fail('formal_passes', str(len([p for p in passes if p['phase'] == 'formal'])))
    planned_total = sum(p['stats']['planned'] for p in passes)
    if planned_total <= 0:
        fail('planned_not_exercised', 'planned particle container never hit')
    checks['planned_delta_total'] = planned_total
    checks['host_buttonlayer_finalize_exception'] = 'An exception occured at buttonlayer.tjs' in log
    checks['host_finalize_note'] = ('Known KAG ButtonLayer.finalize defect on this legacy Windows host after System.exit; '
                                    'outside fixture cleanup and outside render timing.')
    return dict(ok=not failures, failures=failures, checks=checks, passes=passes)


def case_config(case):
    return dict(mode='correctness', case_id=case['case_id'], kind=case['kind'], table_id=case['table_id'],
                table=case['table'], image_a=case['image_a'], image_b=case['image_b'],
                times=case['times'], rebind_index=case['rebind_index'], seek=case['seek'],
                matrix=case['matrix'], rgba=case['rgba'], add=case['add'])


def run_correctness_case(round_dir, case, timeout):
    case_dir = round_dir / 'cases' / case['case_id']
    expected = dict(mode='correctness', case=case, frames=expected_frames(case),
                    require_planned=(case['kind'] != 'cancel'), rebind=(case['kind'] == 'rebind'))
    (round_dir / 'expected').mkdir(parents=True, exist_ok=True)
    (round_dir / 'expected' / (case['case_id'] + '.json')).write_text(
        json.dumps(expected, ensure_ascii=False, indent=2), encoding='utf8')
    engine, log, proc_info = run_engine(case_dir, case_config(case), timeout, case['case_id'])
    proc_info['pass_rss'] = getattr(engine, 'pass_rss', [])
    validation = validate_correctness_run(case_dir, expected, log, proc_info)
    validation['engine'] = proc_info
    return validation


def latest_round():
    if not CONTRACT.is_dir():
        return None
    rounds = [p for p in CONTRACT.iterdir() if p.is_dir() and (p / '.shutter-ab-round.json').is_file()]
    return max(rounds, key=lambda p: (p / '.shutter-ab-round.json').stat().st_mtime) if rounds else None


def new_round(prefix='R001'):
    round_id = f"{prefix}-{datetime.now(BJT).strftime('%Y%m%d-%H%M%S')}-{uuid.uuid4().hex[:8]}"
    path = CONTRACT / round_id
    path.mkdir(parents=True)
    (path / '.shutter-ab-round.json').write_text(json.dumps(
        dict(round=round_id, created=now_bj(), task=str(TASK_DOC)), ensure_ascii=False), encoding='utf8')
    return path


def retain_rounds(keep=2):
    rounds = [p for p in CONTRACT.iterdir() if p.is_dir() and (p / '.shutter-ab-round.json').is_file()]
    rounds.sort(key=lambda p: (p / '.shutter-ab-round.json').stat().st_mtime, reverse=True)
    removed = []
    for old in rounds[keep:]:
        resolved = old.resolve()
        if resolved.is_relative_to(CONTRACT.resolve()) and old.name != CONTRACT.name:
            shutil.rmtree(old)
            removed.append(str(old))
    return removed


def git(*args):
    return subprocess.check_output(['git', '-C', str(AUDIT.parent), *args], text=True).strip()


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


def image_info(storage):
    path = PC_DATA / storage
    with Image.open(path) as image:
        size = list(image.size)
    return dict(storage=storage, path=str(path), bytes=path.stat().st_size,
                sha256=sha256_path(path), decoded_size=size)


def host_facts():
    try:
        power = subprocess.check_output(['powercfg', '/getactivescheme'], text=True).strip()
    except (OSError, subprocess.CalledProcessError):
        power = 'unknown'
    return dict(os=os.name, platform=sys.platform, machine=os.environ.get('PROCESSOR_IDENTIFIER', ''),
                cores=os.cpu_count(), memory_bytes=psutil.virtual_memory().total,
                power_plan=power, test_resolution=[1280, 720],
                python_threads=threading.active_count())


def source_inputs(round_dir, tables, extra=None):
    extra = extra or {}
    task_text = TASK_DOC.read_text(encoding='utf8') if TASK_DOC.is_file() else ''
    state = json.loads(STATE_DOC.read_text(encoding='utf8')) if STATE_DOC.is_file() else {}
    rounds = state.get('rounds') or [{}]
    round_state = rounds[-1] if rounds else {}
    prior = {}
    prior_path = round_dir / 'source-inputs.json'
    if prior_path.is_file():
        try:
            prior = json.loads(prior_path.read_text(encoding='utf8'))
        except ValueError:
            prior = {}
    commands = list(prior.get('commands') or [])
    if list(sys.argv) not in commands:
        commands.append(list(sys.argv))
    mode_runs = list(prior.get('mode_runs') or [])
    mode_runs.append(dict(mode=extra.get('mode'), command=list(sys.argv),
                          started=extra.get('started'), finished=now_bj()))
    data = dict(
        round=round_dir.name, generated=now_bj(),
        collaboration=dict(
            task_path=str(TASK_DOC), task_sha256=sha256_bytes(task_text.encode('utf8')),
            task_sha256_initial=None,
            task_sha256_note=('Initial read (before the section 6 supplement) had 94 lines without section 6; '
                              'that exact byte version was not saved. git commit c549bd2 contains an earlier 55-line draft. '
                              'The current working-tree file including section 6 is hashed above.'),
            guidance_path=str(AUDIT / 'docs/t3-collab/guidance-source-2026-11-26.md'),
            guidance_sha256='71a823ea09157c5d5f04a7acc06d3110518cb8cfb2a3954dcdba70bc6aecd183',
            guidance_section_read='8',
            provider_instance=PROVIDER, driver_kind=PERMISSION, requested_model=REQUESTED_MODEL,
            executed_model='unknown', executed_model_note='Runtime reports the requested model label only; actual served weights are not observable from this session.',
            task_id=round_state.get('task_id'), thread_id=round_state.get('thread_id'),
            parent_thread_id=state.get('parent_thread_id'), session_start_hint=TASK_START_HINT,
            mode_started_beijing=extra.get('started'), finished_beijing=now_bj()),
        source=dict(git_head=git('rev-parse', 'HEAD'), git_branch=git('rev-parse', '--abbrev-ref', 'HEAD'),
                    git_status=git('status', '--short'),
                    runner=str(Path(__file__)), runner_sha256=sha256_path(Path(__file__)),
                    fixture=str(FIXTURE), fixture_sha256=sha256_path(FIXTURE),
                    production=str(PRODUCTION), production_sha256=sha256_path(PRODUCTION),
                    production_unchanged=(sha256_path(PRODUCTION) == '0cf64c6f80e492ea712de548a63952d642f8fd67c664ad48631c8139569666a5'),
                    abmp_source=str(ABMP_SOURCE), abmp_source_sha256=sha256_path(ABMP_SOURCE),
                    engine=str(ENGINE), engine_sha256=sha256_path(ENGINE),
                    raster=str(RASTER), raster_sha256=sha256_path(RASTER)),
        host=host_facts(),
        random_tables={name: dict(seed=hex(seed), count=len(table), sha256=table_sha(table),
                                  generator='python random.Random(seed).randrange(0,1<<24) mirroring int(Math.random()*16777216)')
                       for (name, seed), table in zip([('T1', 0x5A17E001), ('T2', 0x5A17E002)], tables)},
        images={k: image_info(v) for k, v in [('A', IMAGE_A), ('B', IMAGE_B)]},
        image_revision_cases=[dict(case_id='c4-rebind-t1', same_instance=True, revision_from=1, revision_to=2,
                                   image_from=IMAGE_A, image_to=IMAGE_B)],
        process=process_identity(),
        related_engine_instances_before=related_engines(),
        scope=dict(production_module_untouched=True, planned_default=False, apk_built=False,
                   android_device_tested=False, native_or_gpu_added=False,
                   correctness_cases=[c['case_id'] for c in cases()[0]],
                   correctness_times=TIMES, benchmark_times=bench_times(), drift_times=drift_times(),
                   benchmark_plan=bench_plan(), long_frame_threshold_ms=LONG_FRAME_MS,
                   correctness_timing_boundary='t0=now; render; t1=now; snapshot; t2=now; render_ms=t1-t0; snapshot_ms=t2-t1',
                   benchmark_timing_boundary='t0=now; render; t1=now; no capture/pixels/images',
                   owner_policy='per-path retained live owner; clocks cleared outside timing each pass; paint/image caches retained and equally warm after warmup',
                   warmup_policy='one full sequence per path before any recorded pass',
                   cleanup_policy='timer off, release owners/roots/nodes/paint/sounds, invalidate snapshots; explicit catch paths; TJS has no finally',
                   host_shutdown_exception='Known KAG ButtonLayer.finalize exception after System.exit on this legacy Windows host; recorded, outside fixture cleanup and render timing.'),
        commands=commands,
        mode_runs=mode_runs,
        test_only=True,
    )
    (round_dir / 'source-inputs.json').write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return data


def profile_stub(round_dir, reason):
    data = dict(status='not_run', reason=reason,
                next_step='Add a diag-only monotonic high-resolution timer and a mutually-exclusive stage stack in correctness/profile runs; keep benchmark probe-free.',
                stages=[], unsupported=['render_wall_subdivision', 'emit_inclusive', 'quad_native', 'affine_clear_resize', 'paint', 'resources_first_steady', 'snapshot_cost', 'residual'],
                production_probes_added=False, note='No fake zeros: this round did not run a segmented profile.')
    (round_dir / 'profile.json').write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return data


def candidate_comparison(round_dir):
    files = [str(Path(__file__)), str(FIXTURE)]
    data = dict(status='measurement_only', production_candidate=False,
                production_files_changed=[], production_sha256=sha256_path(PRODUCTION),
                production_sha256_expected='0cf64c6f80e492ea712de548a63952d642f8fd67c664ad48631c8139569666a5',
                planned_default=False, apk_built=False, android_device_tested=False,
                changed_files=files,
                actual_changes=['comparator failure decision in Python', 'BMP32 export and complete RGBA comparison',
                                'per-pair snapshot release and void placeholders', 'argparse mode isolation',
                                'two random tables, two images, revision rebind, 19 boundary times, seek/reenter/cancel',
                                'warmup + 8 A-B-B-A passes + A->A drift'],
                not_executed=['segmented profile', 'native/GPU route S/R/C', 'Android device measurement', 'full APK rebuild'])
    (round_dir / 'candidate-comparison.json').write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding='utf8')
    return data


def cmd_correctness(args):
    started = now_bj()
    round_dir = Path(args.round) if args.round else new_round('R001-correctness')
    round_dir.mkdir(parents=True, exist_ok=True)
    all_cases, tables = cases()
    if args.only_case:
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
    report = dict(ok=ok, generated=now_bj(), round=round_dir.name, cases=results,
                  production_sha256=sha256_path(PRODUCTION), planned_default=False,
                  host_audio_muted=all(r['engine'].get('host_audio_muted') for r in results),
                  android_device_verified=False,
                  notes=['Complete 1280x720 RGBA compared byte-for-byte per frame',
                         'Snapshots are released after each pair and bitmap files of equal frames are deleted',
                         'Host ButtonLayer.finalize exception after exit is recorded separately, not treated as fixture cleanup success'])
    (round_dir / 'correctness.json').write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf8')
    source_inputs(round_dir, [tables['T1'], tables['T2']], dict(mode='correctness', started=started))
    profile_stub(round_dir, 'R001 scope is comparator/lifecycle repair plus benchmark; no segmented probe was added to production.')
    candidate_comparison(round_dir)
    removed = retain_rounds(2)
    print(json.dumps(dict(ok=ok, round=str(round_dir), removed=removed,
                          failures=[r['failures'] for r in results if not r['ok']]), ensure_ascii=False))
    return 0 if ok else 1


def percentile(values, q):
    if not values:
        return None
    ordered = sorted(values)
    index = min(len(ordered) - 1, max(0, int(round((len(ordered) - 1) * q))))
    return ordered[index]


def cmd_benchmark(args):
    round_dir = Path(args.round) if args.round else latest_round()
    if round_dir is None:
        print('benchmark requires --round of a completed correctness round', file=sys.stderr)
        return 2
    round_dir = Path(round_dir)
    if not (round_dir / 'correctness.json').is_file():
        print('benchmark requires correctness.json in the round', file=sys.stderr)
        return 2
    users = related_engines()
    if users:
        print('user engine instance present; timing paused: ' + json.dumps(users, ensure_ascii=False), file=sys.stderr)
        return 3
    started = now_bj()
    all_cases, tables = cases()
    config = dict(mode='benchmark', table=tables['T1'], image=IMAGE_A, times=bench_times(),
                  drift_times=drift_times(), plan=bench_plan())
    expected = dict(mode='benchmark', plan=config['plan'], times=config['times'], drift_times=config['drift_times'])
    engine, log, proc_info = run_engine(round_dir / 'benchmark', config, args.timeout, 'benchmark')
    proc_info['pass_rss'] = getattr(engine, 'pass_rss', [])
    validation = validate_benchmark_run(round_dir / 'benchmark', expected, log, proc_info)
    passes = validation['passes']
    rss_map = {}
    for text, rss in getattr(engine, 'pass_rss', []):
        f = parse_fields(text)
        key = (f.get('phase'), int(f.get('pass', -1)), f.get('path'))
        rss_map[key] = rss
    for p in passes:
        p['rss_kb'] = rss_map.get((p['phase'], p['pass_'], p['path']))
    import csv
    csv_path = round_dir / 'benchmark.csv'
    with csv_path.open('w', newline='', encoding='utf8') as handle:
        writer = csv.writer(handle)
        writer.writerow(['phase', 'pass', 'path', 'frame_index', 'time_ms', 'render_ms', 'zero_ms',
                         'raster', 'paint', 'resize', 'loads', 'planned', 'pixels', 'shared',
                         'cache0', 'cache1', 'nodes', 'paint_entries', 'sounds', 'memory', 'rss_kb'])
        for p in passes:
            for i, (t, ms) in enumerate(p['frames']):
                writer.writerow([p['phase'], p['pass_'], p['path'], i, t, ms, p['zero_ms'],
                                 p['stats']['raster'], p['stats']['paint'], p['stats']['resize'],
                                 p['stats']['loads'], p['stats']['planned'], p['stats']['pixels'],
                                 p['stats']['shared'], p['cache0'], p['cache1'], p['nodes'],
                                 p['paint'], p['sounds'], p['memory'], p['rss_kb']])
    formal = [p for p in passes if p['phase'] == 'formal']
    a_passes = [p for p in formal if p['path'] == 'A']
    b_passes = [p for p in formal if p['path'] == 'B']
    pairs = list(zip(a_passes, b_passes)) if len(a_passes) == 4 and len(b_passes) == 4 else []
    pair_stats = []
    for a, b in pairs:
        pa = [ms for _, ms in a['frames']]
        pb = [ms for _, ms in b['frames']]
        pair_stats.append(dict(a_pass=a['pass_'], b_pass=b['pass_'], a_total=a['total_ms'], b_total=b['total_ms'],
                               ratio=b['total_ms'] / a['total_ms'] if a['total_ms'] else None,
                               improved=b['total_ms'] < a['total_ms'],
                               a_median=statistics.median(pa) if pa else None, b_median=statistics.median(pb) if pb else None,
                               a_p95=percentile(pa, 0.95), b_p95=percentile(pb, 0.95),
                               a_max=max(pa) if pa else None, b_max=max(pb) if pb else None,
                               a_long=sum(1 for v in pa if v > LONG_FRAME_MS), b_long=sum(1 for v in pb if v > LONG_FRAME_MS)))
    drift = [p for p in passes if p['phase'] == 'drift']
    drift_pre = drift[0] if len(drift) > 0 else None
    drift_post = drift[1] if len(drift) > 1 else None
    pre_median = statistics.median([ms for _, ms in drift_pre['frames']]) if drift_pre else None
    post_median = statistics.median([ms for _, ms in drift_post['frames']]) if drift_post else None
    drift_pct = abs(post_median - pre_median) / pre_median if pre_median and post_median is not None else None
    stable = drift_pct is not None and drift_pct <= 0.10
    improved = sum(1 for p in pair_stats if p['improved'])
    ratios = [p['ratio'] for p in pair_stats if p['ratio']]
    typical = None
    if ratios:
        typical = 1 - (statistics.geometric_mean(ratios) if hasattr(statistics, 'geometric_mean') else
                       float(np.exp(np.mean(np.log(ratios)))))
    p95_ratios = [p['b_p95'] / p['a_p95'] for p in pair_stats if p['a_p95'] and p['b_p95']]
    p95_regression = (statistics.median(p95_ratios) - 1) if p95_ratios else None
    rss_values = [p['rss_kb'] for p in formal if p['rss_kb']]
    rss_ok = True
    if len(rss_values) >= 4:
        first_half = statistics.median(rss_values[:4])
        second_half = statistics.median(rss_values[4:])
        rss_ok = second_half <= first_half * 1.10
    cache_values = [p['cache1'] for p in formal if p['cache1'] and p['cache1'] > 0]
    cache_ok = True
    if cache_values:
        cache_ok = max(cache_values) <= min(cache_values) * 1.10
    boot_ratios = []
    rng = random.Random(12345)
    frames_a = [(t, ms) for p in pairs for t, ms in p[0]['frames']]
    frames_b = [(t, ms) for p in pairs for t, ms in p[1]['frames']]
    if frames_a and len(frames_a) == len(frames_b):
        for _ in range(4000):
            idx = [rng.randrange(len(frames_a)) for _ in range(len(frames_a))]
            ta = sum(frames_a[i][1] for i in idx)
            tb = sum(frames_b[i][1] for i in idx)
            if ta:
                boot_ratios.append(tb / ta)
    ci = [percentile(boot_ratios, 0.025), percentile(boot_ratios, 0.975)] if boot_ratios else None
    if not validation['ok']:
        decision = 'inconclusive'
        reasons = validation['failures']
    elif not stable:
        decision = 'inconclusive'
        reasons = [f'host drift {drift_pct:.3%} exceeds 10%; no retest run']
    elif improved >= 3 and typical is not None and typical >= 0.10 and (p95_regression is None or p95_regression <= 0.05) and rss_ok and cache_ok:
        decision = 'host_candidate'
        reasons = [f'{improved}/4 paired passes improved', f'typical reduction {typical:.3%}',
                   f'p95 regression {p95_regression}', f'rss_ok={rss_ok}', f'cache_ok={cache_ok}']
    else:
        decision = 'propose_reject_micro_optimization'
        reasons = [f'{improved}/4 paired passes improved', f'typical reduction {typical}', f'p95 regression {p95_regression}',
                   f'rss_ok={rss_ok}', f'cache_ok={cache_ok}', 'no stable 10% benefit']
    decision_data = dict(
        decision=decision, reasons=reasons, route=None,
        route_note='No segmented profile evidence in R001; S/R/C cannot be selected from a single total.',
        planned_default_after=False, production_untouched=True,
        drift=dict(pre_median_ms=pre_median, post_median_ms=post_median, percent=drift_pct, stable=stable,
                   policy='>10% marks unstable; no best-run selection; no automatic retest'),
        pairs=pair_stats, improved_pairs=improved, typical_reduction=typical,
        p95_regression=p95_regression, bootstrap_95_ci_ratio=ci,
        rss_trend=dict(values_kb=rss_values, ok=rss_ok, policy='second half of formal passes must stay within 10% of first half'),
        cache_trend=dict(values=cache_values, ok=cache_ok),
        total_counts=dict(formal=len(formal), warmup=len([p for p in passes if p['phase'] == 'warmup']),
                          drift=len(drift), frames_per_pass=len(config['times'])),
        unsupported=dict(engine_private_memory=(passes[0]['memory'] == -1) if passes else None,
                         note='System.getMemoryUsage is unavailable; RSS sampled externally at pass boundaries.'),
        host_audio_muted='HOST_AUDIO_MUTED' in log, android_device_verified=False,
        source=dict(round=round_dir.name, correctness_sha256=sha256_path(round_dir / 'correctness.json'),
                    benchmark_log=str(engine.log_path), benchmark_log_sha256=proc_info['log_sha256'],
                    runner_sha256=sha256_path(Path(__file__)), fixture_sha256=sha256_path(FIXTURE),
                    production_sha256=sha256_path(PRODUCTION), engine_sha256=sha256_path(ENGINE)))
    (round_dir / 'decision.json').write_text(json.dumps(decision_data, ensure_ascii=False, indent=2), encoding='utf8')
    (round_dir / 'benchmark-passes.json').write_text(json.dumps(
        dict(ok=validation['ok'], failures=validation['failures'], checks=validation['checks'], generated=now_bj(),
             engine=proc_info, passes=passes, pair_stats=pair_stats, expected=expected), ensure_ascii=False, indent=2), encoding='utf8')
    source_inputs(round_dir, [tables['T1'], tables['T2']], dict(mode='benchmark', started=started))
    removed = retain_rounds(2)
    print(json.dumps(dict(ok=validation['ok'], decision=decision, round=str(round_dir), removed=removed,
                          improved=improved, typical=typical, drift=drift_pct, ci=ci), ensure_ascii=False))
    return 0 if validation['ok'] else 1


def synthetic_run(base, variant):
    """Build a full-size synthetic correctness run used by selftest children."""
    directory = Path(base) / variant
    if directory.exists():
        shutil.rmtree(directory)
    (directory / 'frames').mkdir(parents=True)
    case = dict(case_id='selftest', kind='advance', table_id='S', image_a='synthetic', image_b='',
                times=[0, 500], rebind_index=-1, seek=0, matrix=IDENTITY, rgba=[255, 255, 255, 255], add=[0, 0, 0])
    expected = dict(mode='correctness', case=case,
                    frames=[dict(sample_id='s-00', idx=0, time=0, reenter=0),
                            dict(sample_id='s-01', idx=1, time=500, reenter=0)],
                    require_planned=False, rebind=False)
    (directory / 'expected.json').write_text(json.dumps(expected, ensure_ascii=False, indent=2), encoding='utf8')
    base_pixels = np.zeros((720, 1280, 4), dtype=np.uint8)
    base_pixels[..., 0] = 12
    base_pixels[..., 1] = 34
    base_pixels[..., 2] = 56
    base_pixels[..., 3] = 255
    log = ['HOST_AUDIO_MUTED final mixer=0; decoding and channel volume unchanged',
           'SHAB_MODE correctness case=selftest table=S image=synthetic kind=advance seek=0 muted=1']
    for spec in expected['frames']:
        sid = spec['sample_id']
        a = base_pixels.copy()
        b = base_pixels.copy()
        if variant == 'r_plus_one' and sid == 's-00':
            a[1, 1, 0] = (int(a[1, 1, 0]) + 1) % 256
        if variant == 'alpha_plus_one' and sid == 's-00':
            a[3, 2, 3] = 254
        if variant == 'forged_pass' and sid == 's-00':
            a[7, 5, 1] = (int(a[7, 5, 1]) + 1) % 256
        write_bmp32(directory / 'frames' / f'{sid}_A.bmp', a)
        write_bmp32(directory / 'frames' / f'{sid}_B.bmp', b)
        trace_text = ('N|n=0,sid=1,src=1280x720:1,1,rect=0,0,1280,720,mat=1,0,0,0,1,0,0,0,1,0,0,0,o=255,b=0'
                      '#C|root@0@0:0:-1#E#S')
        for path in ('A', 'B'):
            trace_name = f'{sid}_{path}_trace.bmp'
            write_trace_bmp(directory / 'frames' / trace_name, trace_text)
            log.append(f'CB_TRACE sample={sid} path={path} file=frames/{trace_name} '
                       f'bytes={len(trace_text)} hash={trace_hash(trace_text)}')
        log.append(f'CB_FRAME sample={sid} idx={spec["idx"]} case=selftest t={spec["time"]} kind=advance '
                   f'a=frames/{sid}_A.bmp b=frames/{sid}_B.bmp render_a_ms=1 snapshot_a_ms=1 render_b_ms=1 '
                   f'snapshot_b_ms=1 planned_a=0 planned_b=0 nodes_a=1 nodes_b=1 memory=-1')
    if variant == 'missing_timepoint':
        log = [line for line in log if 'sample=s-01' not in line]
        for name in ('s-01_A.bmp', 's-01_B.bmp'):
            (directory / 'frames' / name).unlink(missing_ok=True)
    if variant == 'missing_image':
        (directory / 'frames' / 's-00_B.bmp').unlink(missing_ok=True)
    if variant == 'duplicate_sample':
        dup = [line for line in log if 'CB_FRAME sample=s-00' in line][0]
        log.append(dup)
    if variant == 'cleanup_missing':
        log.append('CB_DONE muted=1 planned=0 elapsed=10')
    else:
        log.append('SHAB_CLEAN ok=1 errors=none planned=0 owners=0')
        log.append('CB_DONE muted=1 planned=0 elapsed=10')
    if variant == 'forged_pass':
        log.append('AB_PASS')
    if variant == 'ab_pass_only':
        log = ['HOST_AUDIO_MUTED final mixer=0', 'AB_PASS']
    if variant == 'fail_then_pass':
        log.append('SHAB_FAIL boom')
        log.append('AB_PASS')
    (directory / 'stdout.txt').write_text('\n'.join(log) + '\n', encoding='utf8')
    proc = dict(returncode=7 if variant == 'engine_exit' else 0, timed_out=False, duration_s=0.1,
                log=str(directory / 'stdout.txt'), log_sha256=sha256_bytes(('\n'.join(log) + '\n').encode('utf8')))
    (directory / 'proc.json').write_text(json.dumps(proc), encoding='utf8')
    return directory, expected, '\n'.join(log), proc


def benchmark_synthetic(base, variant):
    directory = Path(base) / variant
    directory.mkdir(parents=True, exist_ok=True)
    plan = [dict(phase='warmup', **{'pass': 0}, path='A'), dict(phase='warmup', **{'pass': 0}, path='B')]
    plan += [dict(phase='formal', **{'pass': i}, path=p) for i, p in enumerate('ABBAABBA', start=1)]
    plan += [dict(phase='drift', **{'pass': 0}, path='A'), dict(phase='drift', **{'pass': 1}, path='A')]
    expected = dict(mode='benchmark', plan=plan, times=[0, 33, 67], drift_times=[0, 33])
    log = ['HOST_AUDIO_MUTED final mixer=0', 'SHAB_MODE benchmark passes=12 image=x muted=1']
    for entry in plan:
        n = 2 if entry['phase'] == 'drift' else 3
        frames = ','.join(f'{t}:{i + 1}' for i, t in enumerate(([0, 33] if n == 2 else [0, 33, 67])))
        total = sum(i + 1 for i in range(n))
        log.append(f"BM_PASS phase={entry['phase']} pass={entry['pass']} path={entry['path']} frames={frames} "
                   f"total_ms={total} zero_ms=0 wall_ms={total + 1} raster=1 paint=0 resize=1 loads=0 planned=1 "
                   f"pixels=1 shared=0 cache0=1 cache1=1 nodes=1 paint=0 sounds=0 memory=-1")
    if variant == 'missing_pass':
        log = [line for line in log if 'pass=8 ' not in line]
    log += ['SHAB_CLEAN ok=1 errors=none planned=0 owners=0', 'BM_DONE muted=1 planned=0 elapsed=10']
    (directory / 'stdout.txt').write_text('\n'.join(log) + '\n', encoding='utf8')
    proc = dict(returncode=0, timed_out=False, duration_s=0.1,
                log=str(directory / 'stdout.txt'), log_sha256=sha256_bytes(('\n'.join(log) + '\n').encode('utf8')))
    (directory / 'proc.json').write_text(json.dumps(proc), encoding='utf8')
    return directory, expected, '\n'.join(log), proc


SELFTEST_CASES = [
    ('positive', True, ''),
    ('r_plus_one', False, 'pixel_diff'),
    ('alpha_plus_one', False, 'pixel_diff'),
    ('missing_timepoint', False, 'frame_missing'),
    ('missing_image', False, 'image_missing'),
    ('forged_pass', False, 'pixel_diff'),
    ('duplicate_sample', False, 'duplicate_sample'),
    ('ab_pass_only', False, 'mode_marker'),
    ('fail_then_pass', False, 'fail_marker'),
    ('engine_exit', False, 'engine_exit'),
    ('cleanup_missing', False, 'cleanup_missing'),
    ('missing_pass', False, 'pass_missing'),
]


def selftest_child(variant, base):
    if variant == 'missing_pass':
        directory, expected, log, proc = benchmark_synthetic(base, variant)
        result = validate_benchmark_run(directory, expected, log, proc)
    else:
        directory, expected, log, proc = synthetic_run(base, variant)
        result = validate_correctness_run(directory, expected, log, proc)
    expect_ok = next(c[1] for c in SELFTEST_CASES if c[0] == variant)
    expected_reason = next(c[2] for c in SELFTEST_CASES if c[0] == variant)
    if expect_ok:
        if result['ok']:
            print('ACCEPTED_AS_EXPECTED')
            return 0
        print('WRONGLY_REJECTED ' + json.dumps(result['failures'], ensure_ascii=False))
        return 3
    if result['ok']:
        print('WRONGLY_ACCEPTED')
        return 4
    joined = ' '.join(result['failures'])
    if expected_reason not in joined:
        print('WRONG_REASON ' + json.dumps(result['failures'], ensure_ascii=False))
        return 5
    print('REJECTED_AS_EXPECTED ' + joined)
    return 0


def cmd_selftest(args):
    base = CONTRACT / '_selftest' / uuid.uuid4().hex[:8]
    base.mkdir(parents=True)
    results = []
    ok = True
    for variant, expect_ok, reason in SELFTEST_CASES:
        command = [sys.executable, '-X', 'utf8', str(Path(__file__)), '--selftest-child', variant, '--selftest-dir', str(base)]
        proc = subprocess.run(command, capture_output=True, text=True, encoding='utf8', errors='replace')
        entry = dict(case=variant, expect_ok=expect_ok, expected_reason=reason, command=command,
                     exit_code=proc.returncode, stdout=proc.stdout.strip()[-1000:], stderr=proc.stderr.strip()[-1000:],
                     ok=(proc.returncode == 0))
        results.append(entry)
        ok = ok and entry['ok']
        print(f"[selftest] {variant}: exit={proc.returncode} {'PASS' if entry['ok'] else 'FAIL'} {entry['stdout'][:160]}", flush=True)
    report = dict(ok=ok, generated=now_bj(), cases=results,
                  note='Each child invokes the same validator used by --mode correctness/benchmark; '
                       'forged AB_PASS and diff>0 are rejected by the runner, not by a separate test-only comparator.')
    target = Path(args.selftest_out) if args.selftest_out else (CONTRACT / 'selftest.json')
    target.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding='utf8')
    print(json.dumps(dict(ok=ok, path=str(target), failed=[r['case'] for r in results if not r['ok']]), ensure_ascii=False))
    return 0 if ok else 1


def cmd_profile(args):
    round_dir = Path(args.round) if args.round else (latest_round() or new_round('R001-profile'))
    data = profile_stub(round_dir, 'Not run in R001: no production probe or native interface was added; '
                                   'the round scope is comparator repair and benchmark only.')
    print(json.dumps(dict(status=data['status'], round=str(round_dir)), ensure_ascii=False))
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(
        description='R001 shutter A/B measurement: independent selftest/correctness/benchmark/profile modes.')
    parser.add_argument('--selftest', action='store_true', help='run comparator positive and negative controls')
    parser.add_argument('--selftest-child', choices=[c[0] for c in SELFTEST_CASES], help=argparse.SUPPRESS)
    parser.add_argument('--selftest-dir', help=argparse.SUPPRESS)
    parser.add_argument('--selftest-out', help='selftest report path (default D:/Dev/TsukiAndroid/shutter-ab-contract/selftest.json)')
    parser.add_argument('--mode', choices=['correctness', 'benchmark', 'profile'], help='isolated measurement mode')
    parser.add_argument('--round', help='round directory; benchmark continues a completed correctness round')
    parser.add_argument('--timeout', type=float, default=600.0, help='per-engine timeout seconds (default 600)')
    parser.add_argument('--only-case', help='debug: run only this correctness case id')
    args = parser.parse_args(argv)
    if args.selftest_child:
        if not args.selftest_dir:
            parser.error('--selftest-dir is required with --selftest-child')
        return selftest_child(args.selftest_child, args.selftest_dir)
    if args.selftest:
        return cmd_selftest(args)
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