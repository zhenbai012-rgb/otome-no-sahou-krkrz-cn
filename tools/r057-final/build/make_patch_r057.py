"""r057: make the title video mandatory (no ABMP fallback) and repack patch.xp3."""
import subprocess
import sys
from pathlib import Path

SRC_KS = Path(r'C:\Users\27828\patch_extract\system\qlie_title.ks')
OUT_KS = Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct\_work\patch-src\system\qlie_title.ks')
REPACK = Path(r'D:\Projects\tsuki-otome\HANDOFF-2026-11-29-mobile-test\11-credits-link\build\xp3_repack.py')
SRC_XP3 = Path(r'D:\Projects\tsuki-otome\RELEASE-r056\patch.xp3')
DST_XP3 = Path(r'D:\Projects\tsuki-otome\RELEASE-r056-direct\_work\patch-r057.xp3')

text = SRC_KS.read_bytes().decode('utf-16-le').lstrip('\ufeff')
text = text.replace('\r\n', '\n')

old_call = '  q.noVideo=!global.QTitle.startVideo(movieStorage);\n'
assert text.count(old_call) == 1, 'startVideo call'
new_call = (
    '  // r057: the title movie is mandatory.  If it cannot be opened the script\n'
    '  // fails loudly instead of silently falling back to the ABMP background.\n'
    '  if(!global.QTitle.startVideo(movieStorage)){\n'
    '   global.Debug.message("TSR_VIDEO_HARD_FAIL movie="+movieStorage+" placed="+global.Storages.getPlacedPath(movieStorage));\n'
    '   throw new Exception("title video unavailable: "+movieStorage);\n'
    '  }\n'
    '  q.noVideo=false;\n'
)
text = text.replace(old_call, new_call, 1)

# remove the "else if(q.noVideo){...}" ABMP-background fallback branch
start = text.index(' else if(q.noVideo){')
end = text.index('\n else{', start)
removed = text[start:end]
assert 'QABMPData' in removed and len(removed) < 2000, 'fallback branch'
text = text[:start] + text[end + 1:]   # keep the leading newline of the next line

header_old = '; Scope: only the main-menu background becomes the title movie (looping).\n'
assert header_old in text
text = text.replace(header_old,
                    header_old +
                    '; r057: no ABMP fallback - a failed video open throws (hard stop).\n', 1)

OUT_KS.parent.mkdir(parents=True, exist_ok=True)
OUT_KS.write_bytes(b'\xff\xfe' + text.encode('utf-16-le'))
print('ks', OUT_KS.stat().st_size, 'bytes')

for p in (REPACK, SRC_XP3):
    assert p.is_file(), p
if DST_XP3.exists():
    DST_XP3.unlink()
cmd = [sys.executable, '-X', 'utf8', str(REPACK), '--src', str(SRC_XP3), '--dst', str(DST_XP3),
       '--replace', 'system/qlie_title.ks=' + str(OUT_KS),
       '--verify', 'system/qlie_title.ks', '--verify', 'system/title_main.mp4']
print(' '.join(cmd))
subprocess.run(cmd, check=True)
print('patch', DST_XP3.stat().st_size, 'bytes')