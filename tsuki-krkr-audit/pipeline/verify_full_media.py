"""Native original after menu / April flow / all credits; no story traversal."""
import hashlib,json,shutil,subprocess,uuid
from pathlib import Path
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3 as write_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
WORK=Path('D:/Dev/TsukiAndroid/full-media-contract')
def main():
 files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n');first=files['scenario/first.ks'].decode('utf16').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[s]');files['scenario/first.ks']=first.encode('utf8');files['AfterInit.tjs']=(ROOT/'android/probe/full_media_fixture.tjs').read_bytes();encode_unicode_scripts(files)
 WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir();exe=run/'full-media.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
 with (run/'stdout.txt').open('wb') as out:
  p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
  try:wait_engine(p,110)
  except subprocess.TimeoutExpired:p.terminate();p.wait()
 log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');checks=[l.split('MEDIA_CHECK ',1)[1] for l in log.splitlines() if 'MEDIA_CHECK ' in l];r=dict(ok='MEDIA_PASS' in log and 'MEDIA_FAIL' not in log,checks=checks,run=str(run),host_audio_muted=True,source_credits=9,source_april_title_parameters=True,android_device_verified=False)
 (WORK/'result.json').write_text(json.dumps(r,ensure_ascii=False,indent=2),encoding='utf8');print(log[-3500:]);print('Media checks:',len(checks),'passed:',r['ok']);assert r['ok']
if __name__=='__main__':main()
