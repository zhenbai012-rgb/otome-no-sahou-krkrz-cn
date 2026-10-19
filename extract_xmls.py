import sys, os
sys.path.insert(0, r'C:\Users\27828\Desktop\woork')
from isaac_unpack import Archive, load_names
archive = r'E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\resources\packed\afterbirthp.a'
filelist = r'E:\app\steam\steamapps\common\The Binding of Isaac Rebirth\tools\ResourceExtractor\filelist.txt'
outdir = r'C:\Users\27828\Desktop\woork\abp_extract'
os.makedirs(outdir, exist_ok=True)
arch = Archive(archive)
names = load_names(filelist)
for e in arch.entries:
    name = names.get(e.hash_a) or names.get(e.hash_b)
    if not name:
        continue
    low = name.lower()
    if low.endswith('entities2.xml') or low.endswith('items.xml') or low.endswith('players.xml'):
        data = arch.read_entry(e)
        dest = os.path.join(outdir, name.replace('/', os.sep))
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        with open(dest, 'wb') as f:
            f.write(data)
        print('wrote', name, len(data))
