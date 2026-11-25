"""Audit real layer hit selection and production reader strings, without claiming Android verification."""
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess

from host_process import write_silent_xp3 as write_xp3

ROOT=Path(__file__).resolve().parents[1]
WORK=Path(r'D:/Dev/TsukiAndroid/interaction-audit')
DATA=ROOT/'runtime/run/data'

SCRIPT=r'''
[iscript]
(global.Dictionary.assign incontextof global.CFG.vals)(global.SourceConfig.defaults);
global.CFG.voiceScroll=0;global.CFG.scrollFrom=0;global.CFG.scrollTime=0;
global.CFG.open();
var pages=["basic","text","sound","voice"];
for(var pi=0;pi<pages.count;pi++){
 global.CFG.page=pages[pi];global.CFG.refresh();
 for(var i=0;i<global.CFG.buttons.count+global.CFG.sliders.count;i++){
  var button=i<global.CFG.buttons.count;
  var a=button?global.CFG.buttons[i]:global.CFG.sliders[i-global.CFG.buttons.count];
  var o=a.source,l=button?a.layer:a.hit;
  if(o.page!="common" && o.page!=global.CFG.page)continue;
  var enabled=global.CFG.canOperate(o),found=false,front="none";
  var lx=l.left,ly=l.top;
  if(l.parent===global.CFG.voiceRoot){lx+=global.CFG.voiceRoot.left;ly+=global.CFG.voiceRoot.top;}
  for(var yy=1;yy<=3;yy++)for(var xx=1;xx<=3;xx++){
   var x=int(lx+l.width*xx/4),y=int(ly+l.height*yy/4);
   if(x<0 || x>=1280 || y<0 || y>=720)continue;
   var h=global.kag.primaryLayer.getLayerAt(x,y);
   if(h===l)found=true;
   if(h instanceof "SourceConfigButton")front="button";
   else if(h instanceof "SourceConfigSlider")front="slider";
   else if(h instanceof "MessageLayer")front="message";
   else if(h!==null)front="art";
  }
  var id=global.SourceConfig.controls.find(o);
  global.Debug.message("HIT_AUDIT "+id+" "+global.CFG.page+" "+o.action+" enabled="+int(enabled)+" hit="+int(found)+" front="+front+" x="+lx+" y="+ly);
 }
}
global.CFG.close();
var units=global.QReaderUnits["本編/c00_01a"];
if(units===void || units.count<20)throw "production reader metadata not loaded";
var s=units[1].text,codes=[];
for(var i=0;i<s.length;i++)codes.push(#s.charAt(i));
global.Debug.message("READER_CODEPOINTS "+codes.join(","));
global.QReader.unit("本編/c00_01a",1);global.QReader.logOpen();
global.Debug.message("READER_FONTS requested="+global.CFG.fontFace()+" row="+global.QReader.logRows[0].fontFace+" actual="+global.QReader.logRows[0].lineLayer.font.face);
global.QReader.logClose();
global.Debug.message("INTERACTION_AUDIT_DONE");global.System.exit();
[endscript]
[s]
'''

def main():
    WORK.mkdir(parents=True,exist_ok=True)
    engine=WORK/'audit.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    files={}
    for folder in ('system','image','rule','others','sound'):
        for p in (DATA/folder).rglob('*'):
            if p.is_file() and not p.name.startswith('cfg_'):files[p.relative_to(DATA).as_posix()]=p.read_bytes()
    for n in ('scenario/first.ks','scenario/ui_init.ks','startup.tjs'):files[n]=(DATA/n).read_bytes()
    files['AfterInit.tjs']=b'kag.visible=false;System.exceptionHandler=function(e){Debug.message("AUDIT_FAIL "+e);System.exit();return true;};'
    files['scenario/first.ks']=files['scenario/first.ks'].decode('utf-8').replace(
        '[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/audit.ks"]').encode('utf-8')
    files['scenario/audit.ks']=SCRIPT.encode('utf-8')
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine)],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:p.wait(timeout=25)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    if 'INTERACTION_AUDIT_DONE' not in log:
        print(log[-4000:]);raise SystemExit(1)
    rows=[]
    for m in re.finditer(r'HIT_AUDIT (\d+) (\w+) (\w+) enabled=(\d) hit=(\d) front=(\w+) x=([\d.-]+) y=([\d.-]+)',log):
        id,page,action,enabled,hit,front,x,y=m.groups()
        rows.append(dict(id=int(id),page=page,action=action,enabled=enabled=='1',hit=hit=='1',front=front,x=float(x),y=float(y)))
    records=json.loads((ROOT/'build/reader-units.json').read_text(encoding='utf-8'))
    expected=[ord(c) for c in records['本編/c00_01a'][1]['text']]
    actual=list(map(int,re.search(r'READER_CODEPOINTS ([\d,]+)',log)[1].split(',')))
    assert actual==expected,'production metadata string changed during engine load'
    failures=[r for r in rows if r['enabled'] and not r['hit'] and 150<=r['y']<580]
    report=dict(completed=True,production_reader_codepoints_match=True,
                controls=rows,enabled_hit_failures=failures,host_only=True,android_verified=False,
                direct_handler_calls_used_for_hit_audit=False,
                input_dispatch_verified=False,note='Native getLayerAt is checked; physical touch down/up dispatch remains separate.',
                font_diagnostic=next(x for x in log.splitlines() if 'READER_FONTS' in x))
    (WORK/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(dict(completed=True,rows=len(rows),enabled_hit_failures=len(failures),production_reader_codepoints_match=True,android_verified=False),ensure_ascii=False))

if __name__=='__main__':main()
