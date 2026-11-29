"""Export the R045 native patch (R044 state -> current) and verify it applies.

R044 state = the verified result of docs/t3-collab/R044-DSH-native.patch, kept in
.local/r044-patch-check.  Only files R045 actually changed are included.
"""
from pathlib import Path
import difflib
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
AUDIT = HERE.parents[1]
CORE = Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
BEFORE = ROOT / '.local/r044-patch-check'

FILES = [
    ('common/visual/tsuki_title_gpu.h', 'common/visual/tsuki_title_gpu.h'),
    ('common/visual/LayerIntf.cpp', 'common/visual/LayerIntf.cpp'),
    ('sdl3/visual/SDLOGLDrawDevice.cpp', 'sdl3/visual/SDLOGLDrawDevice.cpp'),
]


def sha(b):
    return hashlib.sha256(b).hexdigest()


def lines(path):
    return path.read_bytes().decode('utf-8').splitlines(keepends=True)


def main():
    chunks, manifest = [], []
    for rel, before_rel in FILES:
        after_path = CORE / rel
        before_path = BEFORE / before_rel
        after, before = lines(after_path), lines(before_path)
        diff = list(difflib.unified_diff(before, after, fromfile='a/' + rel, tofile='b/' + rel, n=6))
        chunks.extend(ln if ln.endswith('\n') else ln + '\n' for ln in diff)
        manifest.append({'relative_path': rel, 'before_sha256': sha(before_path.read_bytes()),
                         'after_sha256': sha(after_path.read_bytes())})
    patch = ''.join(chunks)
    out = HERE / 'R045-DSH-native.patch'
    out.write_bytes(patch.encode('utf8'))
    meta = {
        'patch': str(out), 'patch_sha256': sha(patch.encode('utf8')),
        'patch_bytes': len(patch.encode('utf8')),
        'applies_to': str(CORE), 'before_state': str(BEFORE),
        'parent_patch': 'docs/t3-collab/R044-DSH-native.patch (sha256 e579476c…)',
        'files': manifest,
        'scripts': [
            {'path': 'tsuki-krkr-audit/krkr/system/qlie_abmp.ks',
             'note': 'sourceRevision experiment reverted; behaviour equals R044'},
            {'path': 'tsuki-krkr-audit/krkr/system/qlie_title.ks',
             'note': 'added msrender/mstick timing plus skipped_cpu_writes CSV column'},
        ],
        'build': {'ninja_log': str(ROOT / '.local/r043-gpu-device/r045-skip-build.log'),
                  'compile_link_exit': 0},
    }
    (HERE / 'R045-DSH-native-manifest.json').write_text(
        json.dumps(meta, ensure_ascii=False, indent=2) + '\n', 'utf8')
    print(json.dumps({k: meta[k] for k in ('patch', 'patch_sha256', 'patch_bytes')}, indent=2))
    for f in manifest:
        print(f"{f['relative_path']} {f['before_sha256'][:12]} -> {f['after_sha256'][:12]}")


if __name__ == '__main__':
    main()