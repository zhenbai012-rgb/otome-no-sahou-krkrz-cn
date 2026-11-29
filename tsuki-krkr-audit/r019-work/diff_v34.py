import subprocess, sys, difflib
sys.path.insert(0, 'pipeline')
import r018_host as H
v34 = H.v34_scripts()['system/qlie_abmp.ks'].decode('utf-16')
raw = subprocess.check_output(['git', 'show', '27c00dc:tsuki-krkr-audit/krkr/system/qlie_abmp.ks'], cwd='D:/Projects/tsuki-otome')
old = raw.decode('utf-8-sig')
print('v34 lines', v34.count('\n'), 'old lines', old.count('\n'))
diff = list(difflib.unified_diff(old.splitlines(), v34.splitlines(), 'commit27c00dc', 'v34', lineterm=''))
print('\n'.join(diff[:120]))
print('diff lines', len(diff))