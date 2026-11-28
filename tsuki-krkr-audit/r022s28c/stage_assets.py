import hashlib, json, shutil, sys, zipfile
from pathlib import Path

ROOT = Path(r'D:/Projects/tsuki-otome')
AUDIT = ROOT / 'tsuki-krkr-audit'
PROJ = ROOT / '.local/r022s28c-project'
BASE = Path(r'E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk')
sys.path.insert(0, str(AUDIT / 'r019-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'r018-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'pipeline'))
import r018_host as H
from xp3_reader import XP3Reader
from stage_integrated import write_compact

work = ROOT / '.local/r022s28c-work'
work.mkdir(parents=True, exist_ok=True)
with zipfile.ZipFile(BASE) as z:
    old = z.read('assets/tsuki/part00.bin')
oldp = work / 'patch-v35.xp3'
oldp.write_bytes(old)
reader = XP3Reader(old)
files = {n: reader.read(n) for n in reader.files}
for name, src in [
    ('system/qlie_abmp.ks', AUDIT / 'krkr/system/qlie_abmp.ks'),
    ('system/qlie_title.ks', AUDIT / 'krkr/system/qlie_title.ks'),
    ('system/qlie_runtime_config.ks', AUDIT / 'krkr/system/qlie_runtime_config.ks'),
    ('first.ks', AUDIT / 'krkr/first.ks'),
]:
    files[name] = H.utf16(src.read_text(encoding='utf-8'))
outp = work / 'patch-s28c.xp3'
write_compact(outp, files, compress_scripts=True)
new = outp.read_bytes()
assert len(new) > 1000000
p = PROJ / 'app/src/main/assets/tsuki/part00.bin'
p.write_bytes(new)

def sha(b): return hashlib.sha256(b).hexdigest()
manifest = json.loads((PROJ / 'app/src/main/assets/tsuki/manifest.json').read_text())
manifest['archives'][1]['bytes'] = len(new)
manifest['archives'][1]['sha256'] = sha(new)
(PROJ / 'app/src/main/assets/tsuki/manifest.json').write_text(json.dumps(manifest, indent=2), encoding='utf-8')
bi = json.loads((PROJ / 'app/src/main/assets/build-info.json').read_text())
bi['version'] = '0.3.5-r022-s28c'
bi['version_code'] = 37
bi['candidate'] = 'R022-S28C-title-gpu-upgrade'
bi['title_gpu_default'] = False
bi['patch']['bytes'] = len(new)
bi['patch']['sha256'] = sha(new)
(PROJ / 'app/src/main/assets/build-info.json').write_text(json.dumps(bi, indent=2), encoding='utf-8')
print(json.dumps(dict(patch_bytes=len(new), patch_sha256=sha(new), files=len(files)), indent=1))