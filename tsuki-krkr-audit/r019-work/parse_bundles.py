import sys, re, json
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'pipeline'))
import r018_host as H

files = H.v34_scripts()
data_text = files['system/qlie_abmp_data.tjs'].decode('utf-16')
aliases = dict(re.findall(r'"([^"]+)"\s*=>\s*"([0-9a-f]{24})"', data_text))
shards = {}
m = re.search(r'"shards"\s*=>\s*%\[(.*?)\]\s*,\s*"', data_text, re.S)
# fallback: find shards block manually
start = data_text.index('"shards"')
block = data_text[start:]
for sm in re.finditer(r'"([0-9a-f]{24})"\s*=>\s*\[([^\]]*)\]', block):
    key = sm.group(1)
    shards[key] = re.findall(r'"([^"]+\.tjs)"', sm.group(2))
print('shards', len(shards))

def members(key):
    result = []
    for path in shards.get(key, []):
        t = files['system/' + path].decode('utf-16')
        for mm in re.finditer(r'%\["name"\s*=>\s*"([^"]*)",\s*"kind"\s*=>\s*(\d+),\s*"flags"\s*=>\s*"([^"]*)"(.*?)\]', t, re.S):
            body = mm.group(4)
            storage = re.search(r'"storage"\s*=>\s*"([^"]+)"', body)
            nested = re.search(r'"nested"\s*=>\s*"([0-9a-f]{24})"', body)
            size = re.search(r'"size"\s*=>\s*\[(\d+),\s*(\d+)\]', body)
            result.append(dict(name=mm.group(1), kind=int(mm.group(2)), flags=mm.group(3),
                               storage=storage.group(1) if storage else None,
                               nested=nested.group(1) if nested else None,
                               size=[int(size.group(1)), int(size.group(2))] if size else None))
    return result

def closure(key, seen=None, skip_rep=True):
    if seen is None: seen = set()
    if key in seen: return []
    seen.add(key)
    out = []
    for mb in members(key):
        if mb['storage']:
            out.append((key, mb['name'], mb['storage'], mb['size']))
        if mb['nested']:
            out.extend(closure(mb['nested'], seen))
    return out

for label, key in [('title/back', aliases['script/title/back.b']),
                   ('title/button', aliases['script/title/button.b']),
                   ('title/new', aliases['script/title/new.b']),
                   ('logo', aliases['script/logo/logo.b']),
                   ('shutter', '1be2e8efa5133184d067155f')]:
    print('\n==', label, key)
    ms = members(key)
    for i, mb in enumerate(ms):
        print(' ', i, mb)
    cl = closure(key)
    uniq = {}
    for owner, name, st, size in cl:
        uniq[st] = (size, owner, name)
    total = sum((s[0][0]*s[0][1]*4 if s[0] else 0) for s in uniq.values())
    print('  closure storages', len(uniq), 'est bytes', total, '%.1f MiB' % (total/1048576))
    for st, (size, owner, name) in sorted(uniq.items()):
        print('   ', st, size, 'from', owner, name)

print('\n== shutter nested members ==')
for nk in ('f26c28b89bbc24e4f0ac6f8d', '1667d1381d436983ac061d6a'):
    print('nested', nk, 'shards', shards.get(nk))
    for mb in members(nk): print('  ', mb)