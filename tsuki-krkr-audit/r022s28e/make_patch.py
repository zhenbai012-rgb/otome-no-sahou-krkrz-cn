from pathlib import Path
import difflib
root = Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core')
before = Path('D:/Projects/tsuki-otome/.local/r022s28e/SDLOGLDrawDevice.before.cpp').read_text(encoding='utf-8', errors='replace').splitlines(keepends=True)
after = (root / 'sdl3/visual/SDLOGLDrawDevice.cpp').read_text(encoding='utf-8', errors='replace').splitlines(keepends=True)
hdr = (root / 'common/visual/tsuki_title_root_replay.h').read_text(encoding='utf-8')
lines = hdr.splitlines(keepends=True)
patch = []
patch.append('diff --git a/common/visual/tsuki_title_root_replay.h b/common/visual/tsuki_title_root_replay.h\n')
patch.append('new file mode 100644\n')
patch.append('--- /dev/null\n')
patch.append('+++ b/common/visual/tsuki_title_root_replay.h\n')
patch.append('@@ -0,0 +1,%d @@\n' % len(lines))
for ln in lines:
    patch.append('+' + ln)
patch.append('diff --git a/sdl3/visual/SDLOGLDrawDevice.cpp b/sdl3/visual/SDLOGLDrawDevice.cpp\n')
patch.append(''.join(difflib.unified_diff(before, after,
    fromfile='a/sdl3/visual/SDLOGLDrawDevice.cpp',
    tofile='b/sdl3/visual/SDLOGLDrawDevice.cpp', n=3)))
out = Path('D:/Projects/tsuki-otome/tsuki-krkr-audit/docs/t3-collab/R022-S28E-native.patch')
out.write_bytes(''.join(patch).encode('utf-8'))
print(out.stat().st_size)