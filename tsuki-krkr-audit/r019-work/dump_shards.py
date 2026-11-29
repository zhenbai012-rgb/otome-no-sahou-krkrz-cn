import sys, re
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'pipeline'))
import r018_host as H

files = H.v34_scripts()
out = Path('r019-work/shards')
out.mkdir(parents=True, exist_ok=True)
for n in sorted(files):
    if n.startswith('system/abmp-story00-1be2e8ef') or n.startswith('system/abmp-alias-story') or n.startswith('system/abmp-filters'):
        t = files[n].decode('utf-16')
        (out / n.replace('/', '_')).write_text(t, encoding='utf-8')
        print(n, len(files[n]), len(t), t.count('\n'))
        print(t[:600].replace('\n', ' | '))
        print('---')