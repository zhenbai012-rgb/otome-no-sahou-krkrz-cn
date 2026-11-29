import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import r019_host as H
fixture = (Path(__file__).resolve().parents[1] / 'fixtures/smoke.tjs').read_text(encoding='utf-8')
meta = H.prepare('smoke', fixture)
print('prepared', meta['patch'], meta['data']['media_files'])
code, log, result = H.run('smoke', timeout=40)
print('exit', code)
print(log[-6000:])