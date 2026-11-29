import sys, hashlib, json
from pathlib import Path
import numpy as np
from PIL import Image
AUDIT = Path(__file__).resolve().parents[1]
RUN = AUDIT / 'r019-work' / 'run'
OUT = AUDIT / 'r019-work' / 'evidence'
OUT.mkdir(exist_ok=True)
rows = []
for t in (0, 1500, 3500, 5200, 6000):
    a = np.array(Image.open(RUN / 'title-on' / f'px_{t}.bmp').convert('RGBA'))
    b = np.array(Image.open(RUN / 'title-off' / f'px_{t}.bmp').convert('RGBA'))
    d = np.abs(a.astype(int) - b.astype(int))
    changed = d.sum(axis=2) > 0
    rows.append(dict(time_ms=t, w=int(a.shape[1]), h=int(a.shape[0]),
                     diff_pixels=int(changed.sum()), max_channel=int(d.max()),
                     on_sha=hashlib.sha256(a.tobytes()).hexdigest(),
                     off_sha=hashlib.sha256(b.tobytes()).hexdigest()))
print(json.dumps(rows, indent=2))
(OUT / 'title_rgba_compare.json').write_text(json.dumps(rows, indent=2), encoding='utf8')