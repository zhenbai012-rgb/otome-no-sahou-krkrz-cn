import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import r019_host as H
fixture = (Path(__file__).resolve().parents[1] / 'fixtures/preload_logic.tjs').read_text(encoding='utf-8')
meta = H.prepare('logic', fixture)
code, log, _ = H.run('logic', timeout=60)
print('exit', code, 'patch', meta['patch']['bytes'])
for line in log.splitlines():
    if 'R019RESULT' in line or 'QPRELOAD_STATUS' in line or 'R019_FAIL' in line:
        print(line)