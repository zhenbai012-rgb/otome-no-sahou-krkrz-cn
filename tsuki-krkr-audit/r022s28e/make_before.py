import hashlib
from pathlib import Path
p = Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core/sdl3/visual/SDLOGLDrawDevice.cpp')
b = p.read_bytes()
before = b.replace(b'#include "tsuki_title_root_replay.h"\r\n', b'', 1)
out = Path('D:/Projects/tsuki-otome/.local/r022s28e')
(out / 'SDLOGLDrawDevice.before.cpp').write_bytes(before)
(out / 'SDLOGLDrawDevice.after.cpp').write_bytes(b)
print('before', len(before), hashlib.sha256(before).hexdigest())
print('after', len(b), hashlib.sha256(b).hexdigest())