"""Export the exact R044 DSH native patch from the verified before-copies.

The before-copies are the R044 GPT WIP snapshot; the current files are what was
compiled, packaged into code61 and installed.  The patch is emitted with the
core-root relative paths so it applies inside
D:/Dev/TsukiAndroid/krkrz_dev/src/core.
"""
from pathlib import Path
import difflib
import hashlib
import json

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]          # D:/Projects/tsuki-otome
AUDIT = HERE.parents[1]         # D:/Projects/tsuki-otome/tsuki-krkr-audit
CORE = Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
BEFORE = ROOT / '.local/r044-gpt-before'

# core-relative path -> before copy (None for a file added by R044)
FILES = [
    ('common/visual/tsuki_title_gpu.h', 'common/visual/tsuki_title_gpu.h'),
    ('common/visual/LayerIntf.h', 'common/visual/LayerIntf.h'),
    ('common/visual/LayerIntf.cpp', 'common/visual/LayerIntf.cpp'),
    ('common/visual/tsuki_title_projected_destination.h', None),
    ('common/visual/tsuki_title_projected_lease.h', None),
    ('sdl3/visual/SDLOGLDrawDevice.cpp', 'sdl3/visual/SDLOGLDrawDevice.cpp'),
]
# R044 added these two headers; the GPT WIP copy of the destination adapter is
# kept at docs/t3-collab/r044-native/ for comparison.
ADDED_NOTES = {
    'common/visual/tsuki_title_projected_destination.h':
        'added by R044; GPT WIP copy at docs/t3-collab/r044-native/tsuki_title_projected_destination.h',
    'common/visual/tsuki_title_projected_lease.h':
        'added by DSH during R044 handoff; pure lease predicates used by the adapter and the host check',
}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def text(path):
    return path.read_bytes().decode('utf-8').splitlines(keepends=True)


def emit_diff(before, after, fromfile, tofile):
    """Unified diff whose every line ends with a newline (git apply safe)."""
    lines = list(difflib.unified_diff(before, after, fromfile=fromfile, tofile=tofile, n=6))
    out = []
    for line in lines:
        out.append(line if line.endswith('\n') else line + '\n')
    return out


def main():
    chunks = []
    manifest = []
    for rel, before_rel in FILES:
        after_path = CORE / rel
        after = text(after_path)
        entry = {'relative_path': rel, 'path': str(after_path), 'after_sha256': sha(after_path.read_bytes())}
        if before_rel is None:
            fromfile = '/dev/null'
            before = []
            entry['state'] = 'added'
            entry['note'] = ADDED_NOTES.get(rel, '')
        else:
            before_path = BEFORE / before_rel
            before = text(before_path)
            fromfile = 'a/' + rel
            entry.update(before_copy=str(before_path), before_sha256=sha(before_path.read_bytes()),
                         state='modified')
        chunks.extend(emit_diff(
            before, after, fromfile=fromfile, tofile='b/' + rel))
        manifest.append(entry)
    patch = ''.join(chunks)
    out = HERE / 'R044-DSH-native.patch'
    # write_bytes: Path.write_text would translate LF to CRLF and make every
    # context line unmatchable by git apply.
    out.write_bytes(patch.encode('utf8'))
    meta = {
        'patch': str(out),
        'patch_sha256': sha(patch.encode('utf8')),
        'patch_bytes': len(patch.encode('utf8')),
        'applies_to': str(CORE),
        'before_snapshot': str(BEFORE),
        'files': manifest,
        'build': {
            'ninja_log': str(ROOT / '.local/r043-gpu-device/r044-dsh-native-build.log'),
            'compile_link_exit': 0,
        },
        'candidate_apk': str(AUDIT / 'deliver/r044-gpu/TsukiOtome-Android-0.3.29-r044-gpu-Upgrade.apk'),
    }
    (HERE / 'R044-DSH-native-manifest.json').write_text(
        json.dumps(meta, ensure_ascii=False, indent=2) + '\n', 'utf8')
    print(json.dumps({k: meta[k] for k in ('patch', 'patch_sha256', 'patch_bytes')}, indent=2))
    for f in manifest:
        print(f"{f['state']:8s} {f['relative_path']} {f['after_sha256'][:16]}")


if __name__ == '__main__':
    main()