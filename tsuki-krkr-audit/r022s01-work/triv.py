import sys
sys.path.insert(0, 'r022s01-work')
sys.path.insert(0, 'r019-work/pipeline')
sys.path.insert(0, 'r018-work/pipeline')
sys.path.insert(0, 'pipeline')
import run_contract as R
import r019_host as H19
R.H19.PATCH = R.patch_for(R.NEW_SRC, 'triv')
fixture = 'kag.visible=false;global.Debug.message("TRIVIAL");global.System.exit();'
meta = H19.prepare('r022s01-triv', fixture)
code, log, res = H19.run('r022s01-triv', timeout=30)
print('exit', code)
for line in log.splitlines():
    if 'TRIVIAL' in line or 'exception' in line.lower() or 'trace' in line.lower():
        print(line)