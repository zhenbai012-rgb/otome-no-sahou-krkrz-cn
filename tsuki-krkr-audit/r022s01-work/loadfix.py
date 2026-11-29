import sys
sys.path.insert(0, 'r022s01-work')
sys.path.insert(0, 'r019-work/pipeline')
sys.path.insert(0, 'r018-work/pipeline')
sys.path.insert(0, 'pipeline')
import run_contract as R
import r019_host as H19
R.H19.PATCH = R.patch_for(R.NEW_SRC, 'loadfix')
fixture = R.FIXTURE.replace('__MODE__', 'off').replace('__POSE__', '4500')
fixture = fixture.replace('global.AB.timer=new global.Timer(global.AB.tick,"");global.AB.timer.interval=20;global.AB.timer.enabled=true;',
                          'global.Debug.message("FIXTURE_LOADED");global.System.exit();')
meta = H19.prepare('r022s01-loadfix', fixture)
code, log, res = H19.run('r022s01-loadfix', timeout=30)
print('exit', code)
for line in log.splitlines():
    if 'FIXTURE_LOADED' in line or 'S01_FAIL' in line or 'exception' in line.lower() or 'trace' in line.lower():
        print(line)