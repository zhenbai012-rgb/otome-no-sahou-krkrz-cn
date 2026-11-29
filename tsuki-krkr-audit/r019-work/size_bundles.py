import sys, re, struct
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'pipeline'))
import r018_host as H

files = H.v34_scripts()
data_text = files['system/qlie_abmp_data.tjs'].decode('utf-16')
aliases = dict(re.findall(r'"([^"]+)"\s*=>\s*"([0-9a-f]{24})"', data_text))
shards = {}
block = data_text[data_text.index('"shards"'):]
for sm in re.finditer(r'"([0-9a-f]{24})"\s*=>\s*\[([^\]]*)\]', block):
    shards[sm.group(1)] = re.findall(r'"([^"]+\.tjs)"', sm.group(2))

def members(key):
    result = []
    for path in shards.get(key, []):
        t = files['system/' + path].decode('utf-16')
        for mm in re.finditer(r'%\["name"\s*=>\s*"([^"]*)",\s*"kind"\s*=>\s*(\d+),\s*"flags"\s*=>\s*"([^"]*)"(.*?)(?=%\["name"|\];|\]\);|$)', t, re.S):
            body = mm.group(4)
            storage = re.search(r'"storage"\s*=>\s*"([^"]+)"', body)
            nested = re.search(r'"nested"\s*=>\s*"([0-9a-f]{24})"', body)
            result.append(dict(name=mm.group(1), kind=int(mm.group(2)),
                               storage=storage.group(1) if storage else None,
                               nested=nested.group(1) if nested else None))
    return result

def closure(key, seen=None, out=None):
    if seen is None: seen = set()
    if out is None: out = []
    if key in seen: return out
    seen.add(key)
    for mb in members(key):
        if mb['storage']: out.append((key, mb['name'], mb['storage']))
        if mb['nested']: closure(mb['nested'], seen, out)
    return out

records = H._index(H.V34_DATA)
def png_size(name):
    if name not in records: return None
    b = H._read(H.V34_DATA, records[name]) if not (H.RUNTIME_DATA / name).is_file() else (H.RUNTIME_DATA / name).read_bytes()
    if b[:8] != b'\x89PNG\r\n\x1a\n': return ('notpng', b[:8].hex())
    w, h = struct.unpack('>II', b[16:24])
    return (w, h, len(b))

for label, key in [('title/back', aliases['script/title/back.b']),
                   ('title/button', aliases['script/title/button.b']),
                   ('title/new', aliases['script/title/new.b']),
                   ('logo', aliases['script/logo/logo.b']),
                   ('shutter', '1be2e8efa5133184d067155f')]:
    cl = closure(key)
    uniq = {}
    for owner, name, st in cl:
        uniq[st] = (owner, name)
    total = 0
    print('\n==', label, 'unique', len(uniq))
    for st, (owner, name) in sorted(uniq.items()):
        sz = png_size(st)
        print('  ', sz, st.split('/')[-1][:16], 'from', owner[:8], name)
        if sz and sz[0] != 'notpng':
            total += sz[0] * sz[1] * 4
    print('  resident est %.2f MiB' % (total / 1048576))