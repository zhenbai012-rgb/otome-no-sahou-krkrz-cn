import sys, re
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'pipeline'))
import r018_host as H
t = H.v34_scripts()['system/qlie_abmp_data.tjs'].decode('utf-16')
for m in re.finditer(r'"([^"]+)"\s*=>\s*"([0-9a-f]{24})"', t):
    print(repr(m.group(1)), m.group(2))
print('--- keys in shards/members mention ---')
for key in re.findall(r'"([0-9a-f]{24})"\s*=>', t):
    pass
# print head of pretty file
print(Path('r019-work/abmp_data_pretty.txt').read_text(encoding='utf-8')[:3000])