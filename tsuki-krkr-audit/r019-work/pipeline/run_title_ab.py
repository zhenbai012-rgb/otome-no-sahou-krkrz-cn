import sys, re, json
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import r019_host as H

base = (Path(__file__).resolve().parents[1] / 'fixtures/title_ab.tjs').read_text(encoding='utf-8')
for mode in ('on', 'off'):
    fixture = base.replace('global.TsukiTestPreload=true;',
                           'global.TsukiTestPreload=%s;' % ('true' if mode == 'on' else 'false'))
    meta = H.prepare('title-' + mode, fixture)
    code, log, _ = H.run('title-' + mode, timeout=45)
    print('=====', mode, 'exit', code, 'patch', meta['patch']['bytes'])
    lines = [l for l in log.splitlines() if 'R019RESULT' in l or 'QPRELOAD_STATUS' in l or 'R019_FAIL' in l]
    for l in lines:
        print(l)
    (Path(__file__).resolve().parents[1] / ('title-%s.log' % mode)).write_text(log, encoding='utf-8')