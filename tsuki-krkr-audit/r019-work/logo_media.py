import sys
from pathlib import Path
sys.path.insert(0, 'pipeline')
import r018_host as H
recs = H._index(H.V34_DATA)
names = [n for n in recs if 'movie_db62bf21bc745254' in n]
print('count', len(names))
for n in names[:10]:
    print(n, recs[n]['size'])
tot = sum(recs[n]['size'] for n in names)
print('total bytes', tot)
# logo bundle shards
files = H.v34_scripts()
for n in files:
    if n.startswith('system/abmp-logo-4133965d'):
        t = files[n].decode('utf-16')
        print('---', n, len(t))
        print(t[:1200])