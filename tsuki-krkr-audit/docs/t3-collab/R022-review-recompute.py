"""Read-only R022 evidence audit. Does not execute GL, engine, or builds.

GPU files were alpha-overwritten by the original harness. Four-byte comparison
below diagnoses the SAVED artifacts; it cannot recover original GPU alpha or
establish a full RGBA acceptance result.
"""
import datetime
import hashlib
import json
import pathlib
import re
import struct
import subprocess

ROOT = pathlib.Path('D:/Projects/tsuki-otome')
AUDIT = ROOT / 'tsuki-krkr-audit'
COLLAB = AUDIT / 'docs/t3-collab'
CORE = pathlib.Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
BASE = ROOT / '.local/r022-oracle'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def bmp(path):
    data = path.read_bytes()
    assert data[:2] == b'BM'
    offset = struct.unpack_from('<I', data, 10)[0]
    w, signed_h = struct.unpack_from('<ii', data, 18)
    assert w > 0 and signed_h and struct.unpack_from('<H', data, 28)[0] == 32
    h = abs(signed_h)
    stride = w * 4
    assert offset + stride * h <= len(data)
    pixels = b''.join(data[offset + (y if signed_h < 0 else h - 1 - y) * stride:
                           offset + (y if signed_h < 0 else h - 1 - y) * stride + stride]
                      for y in range(h))
    return w, h, pixels


def main():
    manifest = json.loads((COLLAB / 'R022-artifacts.json').read_text(encoding='utf8'))
    compare_source = (COLLAB / 'r022/r022_op_compare.py').read_text(encoding='utf8')
    harness_source = (COLLAB / 'r022/r022_op_harness.cpp').read_text(encoding='utf8')
    assert 'raw[(size_t)i*4+3]=255' in harness_source
    assert 'abs(cb - gb)' in compare_source and 'abs(cg_ - gg)' in compare_source
    result = {
        'schema': 'R022-gpt-review-evidence-1',
        'generated_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
        'candidate_commit': '6e6115377263b694d78097e5753af5b3ad80a056',
        'production_changed': False,
        'engine_or_gl_or_build_executed': False,
        'original_comparison': 'RGB only, despite full-RGBA report wording',
        'gpu_alpha_overwritten_before_save': True,
        'original_gpu_alpha_recoverable_from_saved_files': False,
        'strict_gpu_rgba_accepted_cases': [],
        'four_byte_counts_below_are_postprocessed_artifacts_not_original_gpu_rgba': True,
        'cases': [],
        'hash_checks': [],
    }
    for case in manifest['g1_real_engine_oracle']['cases']:
        name = case['name']
        cpu_path = BASE / 'cap' / (name + '.bmp')
        gpu_path = BASE / 'gpu' / (name + '.rgba')
        w, h, cpu = bmp(cpu_path)
        gpu = gpu_path.read_bytes()
        assert (w, h) == (200, 160) and len(cpu) == len(gpu) == w * h * 4
        rgb_n = alpha_n = saved_four_n = 0
        maxima = [0, 0, 0, 0]
        first_rgb = first_alpha = None
        for i in range(w * h):
            off = i * 4
            a = [cpu[off + j] for j in (2, 1, 0, 3)]
            b = [gpu[off + j] for j in (2, 1, 0, 3)]
            delta = [abs(x - y) for x, y in zip(a, b)]
            maxima = [max(x, y) for x, y in zip(maxima, delta)]
            if any(delta[:3]):
                rgb_n += 1
                if first_rgb is None:
                    first_rgb = {'xy': [i % w, i // w], 'cpu_rgba': a, 'saved_gpu_rgba': b}
            if delta[3]:
                alpha_n += 1
                if first_alpha is None:
                    first_alpha = {'xy': [i % w, i // w], 'cpu_rgba': a, 'saved_gpu_rgba': b}
            saved_four_n += bool(any(delta))
        assert rgb_n == case['diff_pixels']
        assert sha(cpu_path) == case['oracle_sha256'].lower()
        result['cases'].append({
            'name': name, 'size': [w, h], 'rgb_diff_pixels': rgb_n,
            'saved_alpha_diff_pixels': alpha_n, 'saved_four_channel_diff_pixels': saved_four_n,
            'saved_max_rgba': maxima, 'first_rgb_difference': first_rgb,
            'first_saved_alpha_difference': first_alpha,
            'cpu_alpha_unique_count': len(set(cpu[3::4])),
            'saved_gpu_alpha_values': sorted(set(gpu[3::4])),
            'cpu_sha256': sha(cpu_path), 'saved_gpu_sha256': sha(gpu_path),
            'strict_gpu_rgba_verdict': 'unverified_alpha_destroyed',
        })
    result['rgb_exact_cases'] = [c['name'] for c in result['cases'] if not c['rgb_diff_pixels']]
    checks = [
        (pathlib.Path(manifest['production_diff']['before_path']), manifest['production_diff']['before_sha256']),
        (pathlib.Path(manifest['production_diff']['file']), manifest['production_diff']['after_sha256']),
        (pathlib.Path(manifest['production_diff']['patch']), manifest['production_diff']['patch_sha256']),
        (pathlib.Path(manifest['android_incremental_build']['so']), manifest['android_incremental_build']['so_sha256']),
        (pathlib.Path(manifest['g1_real_engine_oracle']['harness']), manifest['g1_real_engine_oracle']['harness_sha256']),
        (BASE / 'r022_op_harness_final.exe', manifest['g1_real_engine_oracle']['harness_exe_sha256']),
    ]
    for path, expected in checks:
        actual = sha(path)
        result['hash_checks'].append({'path': str(path), 'bytes': path.stat().st_size,
                                      'sha256': actual, 'matches_manifest': actual == expected.lower()})
        assert actual == expected.lower(), str(path)
    preparation = json.loads((COLLAB / 'night-preparation-audit-2026-11-27.json').read_text(encoding='utf8'))
    result['native_changes_since_preparation'] = []
    for f in preparation['native_files']:
        p = pathlib.Path(f['path'])
        if f['exists'] and sha(p) != f['sha256']:
            result['native_changes_since_preparation'].append(str(p))
    result['tjs_changes_from_task_baseline'] = subprocess.check_output([
        'git', '-C', str(ROOT), 'diff', '4b2d042', '--',
        'tsuki-krkr-audit/krkr/system/qlie_abmp.ks',
        'tsuki-krkr-audit/krkr/system/qlie_title.ks'], text=True, encoding='utf8')
    result['opaque_presentation_only_would_not_verify_internal_alpha_contract'] = True
    output = COLLAB / 'R022-review-evidence.json'
    final_exe = BASE / 'r022_op_harness_final.exe'
    shader_source = (CORE / 'common/visual/tsuki_title_gpu_gl.h').read_bytes().replace(b'\r\n', b'\n')
    literals = re.findall(rb'R"GLSL\((.*?)\)GLSL"', shader_source, re.S)
    present = [body in final_exe.read_bytes() for body in literals]
    assert literals and all(present)
    result['compiled_harness_check'] = {
        'path': str(final_exe), 'sha256': sha(final_exe),
        'matches_manifest_exe_sha256': True, 'glsl_literal_count': len(literals),
        'current_glsl_literals_present': present,
        'all_current_glsl_literals_present_in_executable': True,
        'note': 'Use _final.exe bound by manifest hash; unqualified exe is a different experiment. Static identity only, not a new GPU execution.',
    }
    if output.exists():
        previous = json.loads(output.read_text(encoding='utf8'))
        # Supplemental independently inspected receipts, not re-executed here.
        for key in ('patch_reproduction', 'environment_check', 'task_timeline_from_t3',
                    'review_verdict', 'R023_dispatch_allowed', 'full_title_gpu_hit',
                    'cpu_failure_replay', 'android_performance'):
            if key in previous:
                result[key] = previous[key]
    output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf8')
    print(json.dumps({'rgb_exact': len(result['rgb_exact_cases']),
                      'strict_rgba_accepted': 0,
                      'native_changed_files': result['native_changes_since_preparation'],
                      'hash_checks': len(result['hash_checks']),
                      'tjs_diff_empty': not result['tjs_changes_from_task_baseline'],
                      'output': str(output)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
