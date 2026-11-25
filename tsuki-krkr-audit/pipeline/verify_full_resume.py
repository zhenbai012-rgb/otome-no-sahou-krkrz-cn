"""Read/save restoration after chapter metadata eviction, using full delivery assets."""
import argparse,json,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
from verify_menu_style import rgba
WORK=Path('D:/Dev/TsukiAndroid/full-resume-contract')
def main():
 parser=argparse.ArgumentParser();parser.add_argument('--package',action='store_true');parser.add_argument('--host-budget-ms',type=int,default=45000);args=parser.parse_args()
 if args.package:
  from full_payload import packaged_host
  files=packaged_host(prelude='global.TsukiSkipTitle=true;\n')
 else:files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
 fixture=(ROOT/'android/probe/read_resume_fixture.tjs').read_text(encoding='utf8')
 fixture=fixture.replace('now-t.started>45000','now-t.started>'+str(args.host_budget_ms))
 fixture=fixture.replace('global.CFG.vals.SysEffectSpeed=0;','global.QRoutes.run("value","!GameValueInit");global.CFG.vals.SysEffectSpeed=0;',1)
 fixture=fixture.replace('t.stage=1;t.tap(640,360);return;', 'for(var ci=0;ci<4;ci++)global.QReader.units(["本編/l99_01a","アフター/as_00","エイプリル/aeon0000","アフター/haas06"][ci]);t.check(global.QReaderUnits["本編/c00_01a"]===void,"saved_chapter_metadata_evicted");t.stage=1;t.tap(640,360);return;',1)
 fixture=fixture.replace('global.SL.open("load");global.SL.page=0;global.SL.refresh();t.tap(350,130);t.loaded=now;t.stage=2;', 'for(var ci=0;ci<4;ci++)global.QReader.units(["本編/l99_01a","アフター/as_00","エイプリル/aeon0000","アフター/haas06"][ci]);t.check(global.QReaderUnits["本編/c00_01a"]===void,"load_chapter_metadata_evicted");global.SL.open("load");global.SL.page=0;global.SL.refresh();t.tap(350,130);t.loaded=now;t.stage=2;')
 files['AfterInit.tjs']=fixture.encode('utf8');encode_unicode_scripts(files)
 WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir();exe=run/'full-resume.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_split_test_xp3(run/'data.xp3',files)
 checks={}
 for mode in ('write','restart'):
  output=run/(mode+'.txt')
  with output.open('wb') as out:
   p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data),'-resume-mode='+mode],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
   try:wait_engine(p,max(65,args.host_budget_ms/1000+20))
   except subprocess.TimeoutExpired:p.terminate();p.wait()
  log=output.read_bytes().decode('cp932',errors='replace');marker='READ_RESUME_WRITE_PASS' if mode=='write' else 'READ_RESUME_RESTART_PASS';checks[mode]=marker in log and 'READ_RESUME_FAIL' not in log
  print(log[-900:]);assert checks[mode]
  for kind in ('text','background','actor'):
   before=rgba(data/('resume-before-'+kind+'.bmp'));after=rgba(data/('resume-loaded-'+kind+'.bmp'));checks[mode+'_'+kind+'_rgba_exact']=before.size==after.size and max(x[1] for x in ImageChops.difference(before,after).getextrema())==0
 result=dict(ok=all(checks.values()),checks=checks,run=str(run),host_audio_muted=True,chapter_metadata_eviction=True,second_process_read=True,from_actual_delivered_patch=args.package,android_device_verified=False)
 (WORK/('packaged-result.json' if args.package else 'result.json')).write_text(json.dumps(result,indent=2),encoding='utf8');print(result);assert result['ok']
if __name__=='__main__':main()
