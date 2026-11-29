import sys, re
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'pipeline'))
import r018_host as H

files = H.v34_scripts()
t = files['system/qlie_abmp_data.tjs'].decode('utf-16')
print('len', len(t))
Path('r019-work/abmp_data_pretty.txt').write_text(
    t.replace('], "', '],\n"').replace(', "', ',\n"'), encoding='utf-8')

# aliases: "name" => "key"
aliases = dict(re.findall(r'"([^"]+)"\s*=>\s*"([0-9a-f]{24})"', t))
print('aliases', len(aliases))
for k, v in aliases.items():
    if v == '1be2e8efa5133184d067155f':
        print('SHUTTER ALIAS', repr(k))

for pat in ('shutter', 'motion', 'light', 'sakura', 'title', 'logo'):
    hits = [k for k in aliases if pat in k.lower()]
    print(pat, len(hits), hits[:20])