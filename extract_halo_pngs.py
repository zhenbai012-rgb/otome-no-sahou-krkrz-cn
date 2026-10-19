import sys, os
sys.path.insert(0, r'C:\Users\27828\Desktop\woork')
from isaac_unpack import Archive, load_names
archive = r'E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed\afterbirthp.a'
filelist = r'E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt'
outdir = r'C:\Users\27828\Desktop\woork\halo_extract2'
os.makedirs(outdir, exist_ok=True)
arch = Archive(archive)
names = load_names(filelist)
written = 0
for e in arch.entries:
    name = names.get(e.hash_a) or names.get(e.hash_b)
    if not name:
        continue
    if not name.lower().endswith('.png'):
        continue
    if not any(k in name.lower() for k in ['halo', 'tearhalo']):
        continue
    data = arch.read_entry(e)
    rel = name.replace('/', os.sep)
    dest = os.path.join(outdir, rel)
    os.makedirs(os.path.dirname(dest), exist_ok=True)
    with open(dest, 'wb') as f:
        f.write(data)
    print('wrote', rel, len(data))
    written += 1
print('done', written)
