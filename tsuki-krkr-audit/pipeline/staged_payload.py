"""Overlay current staged runtime for tests, instead of mixing old APK modules."""
from pathlib import Path
from stage_android_probe import scoped_reader_files,CHAPTERS,END_BOUNDARY,end_script,chapter_resource_paths
ROOT=Path(__file__).resolve().parents[1]
def overlay(files):
    data=ROOT/'runtime/run/data'
    for p in (data/'system').rglob('*'):
        if p.is_file() and (p.suffix=='.ks' or p.name.startswith(('qlie_','source_config_'))):files[p.relative_to(data).as_posix()]=p.read_bytes()
    for n in ['scenario/first.ks','scenario/ui_init.ks',*CHAPTERS]:files[n]=(data/n).read_bytes()
    files.update(scoped_reader_files())
    files[END_BOUNDARY]=end_script()
    for n in chapter_resource_paths('\n'.join((data/n).read_text(encoding='utf8') for n in CHAPTERS)):
        files[n]=(data/n).read_bytes()
    for p in (data/'image').glob('sl_*.png'):files[p.relative_to(data).as_posix()]=p.read_bytes()
    for folder in ('qreader','qcfg','qcfg_extra','qtitle','qabmp','message-window','portraits'):
        for p in (data/'image'/folder).rglob('*.png'):files[p.relative_to(data).as_posix()]=p.read_bytes()
    for p in (data/'sound/qabmp').rglob('*'):
        if p.is_file():files[p.relative_to(data).as_posix()]=p.read_bytes()
    import re
    for p in (data/'system').glob('qlie_*data.tjs'):
        for n in re.findall(r'"((?:data\d+|dpng_fixed)/[^"\n]+\.(?:ogg|png|jpg))"',p.read_text(encoding='utf-8')):
            if (data/n).is_file():files[n]=(data/n).read_bytes()
    return files
