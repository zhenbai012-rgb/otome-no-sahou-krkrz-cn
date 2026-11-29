import sys, re
sys.path.insert(0, 'pipeline')
import r018_host as H
t = H.v34_scripts()['system/qlie_title_data.tjs'].decode('utf-16')
for m in re.finditer(r'"([a-z_]+)"\s*=>\s*([0-9.]+)', t):
    if any(k in m.group(1) for k in ('logo', 'intro', 'button_step', 'new_delay', 'fade')):
        print(m.group(1), m.group(2))