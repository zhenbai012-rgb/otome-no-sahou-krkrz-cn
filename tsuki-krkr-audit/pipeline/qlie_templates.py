"""Expand original Imo templates and retain the source of every definition."""
from functools import lru_cache
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parents[1]
TOKEN=re.compile(r'\$[A-Za-z_]\w*')

def driver(text):
    return 'avg2' if re.search(r'@@@!?\s*avg2[\\/]',text,re.I) else 'avg'

@lru_cache(maxsize=1)
def virtual_roots():
    packs=sorted((p for p in (ROOT/'extracted').glob('data*') if re.fullmatch(r'data\d+',p.name)),
                 key=lambda p:int(p.name[4:]),reverse=True)
    return [ROOT/'extracted_cn',*packs]

def virtual_file(relative):
    return next((base/relative for base in virtual_roots() if (base/relative).is_file()),None)

@lru_cache(maxsize=2)
def include_files(flavor='avg'):
    files={};folder='include2' if flavor=='avg2' else 'include'
    for base in virtual_roots():
        directory=base/folder
        if directory.is_dir():
            for p in directory.rglob('*.txt'):
                files.setdefault(p.relative_to(directory).with_suffix('').as_posix().lower(),p)
    return files

@lru_cache(maxsize=None)
def definitions(kind,flavor='avg'):
    # AVG and AVG2 are distinct virtual directories. Never merge their tables.
    table={}
    path=virtual_file(f'{flavor}/imoscripter_template_{kind}.txt')
    if path is not None:
        raw=path.read_bytes()
        try:text=raw.decode('utf-8-sig')
        except UnicodeDecodeError:text=raw.decode('cp932')
        for number,line in enumerate(re.sub(r'\r+\n','\n',text).splitlines(),1):
            if line.startswith('$') and '=' in line:
                name,value=line.split('=',1)
                table[name]=dict(value=value,source=path.relative_to(ROOT).as_posix(),line=number)
    return table

def expand(kind,text,flavor='avg'):
    table=definitions(kind,flavor);used={}
    for _ in range(16):
        def replace(match):
            name=match[0]
            if name not in table:return name
            used[name]=table[name]
            return table[name]['value']
        updated=TOKEN.sub(replace,text)
        if updated==text:return text,used
        text=updated
    raise ValueError('Cyclic QLIE template: '+kind+':'+text)
