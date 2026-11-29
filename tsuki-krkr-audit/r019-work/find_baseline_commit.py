import subprocess, hashlib, sys
from pathlib import Path
sys.path.insert(0, 'pipeline')
import r018_host as H
v34 = H.v34_scripts()['system/qlie_abmp.ks']
print('v34', len(v34), hashlib.sha256(v34).hexdigest())
for commit in ['27c00dc', '0b4d640', 'ba0d253', '775b86f', 'edbeea7']:
    try:
        raw = subprocess.check_output(['git', 'show', f'{commit}:tsuki-krkr-audit/krkr/system/qlie_abmp.ks'], cwd='D:/Projects/tsuki-otome')
    except subprocess.CalledProcessError as e:
        print(commit, 'missing'); continue
    text = raw.decode('utf-8-sig')
    enc = b'\xff\xfe' + text.encode('utf-16-le')
    print(commit, len(raw), len(enc), hashlib.sha256(enc).hexdigest(), 'MATCH' if enc == v34 else 'diff')