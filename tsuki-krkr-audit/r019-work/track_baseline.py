import sys, hashlib
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'pipeline'))
import r018_host as H

files = H.v34_scripts()
raw = files['system/qlie_abmp.ks']
text = raw.decode('utf-16')
dest = Path('krkr/system/baseline/qlie_abmp_v34_cpu.ks')
dest.parent.mkdir(parents=True, exist_ok=True)
with dest.open('w', encoding='utf-8', newline='') as f:
    f.write(text)
back = b'\xff\xfe' + dest.read_text(encoding='utf-8').encode('utf-16-le')
print('dest', dest, dest.stat().st_size)
print('roundtrip equal', back == raw, hashlib.sha256(back).hexdigest(), hashlib.sha256(raw).hexdigest())
print('crlf', text.count('\r\n'), 'lf', text.count('\n'))