"""Overlay current staged runtime for tests, instead of mixing old APK modules."""
from pathlib import Path
from stage_android_probe import scoped_reader_files,CHAPTERS
ROOT=Path(__file__).resolve().parents[1]
def overlay(files):
    data=ROOT/'runtime/run/data'
    for p in (data/'system').rglob('*'):
        if p.is_file() and (p.suffix=='.ks' or p.name.startswith(('qlie_','source_config_'))):files[p.relative_to(data).as_posix()]=p.read_bytes()
    for n in ['scenario/first.ks','scenario/ui_init.ks',*CHAPTERS]:files[n]=(data/n).read_bytes()
    files.update(scoped_reader_files())
    for p in (data/'image/qreader').glob('*.png'):files[p.relative_to(data).as_posix()]=p.read_bytes()
    return files
