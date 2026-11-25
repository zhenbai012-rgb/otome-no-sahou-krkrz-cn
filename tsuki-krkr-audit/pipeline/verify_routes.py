"""Execute source-derived route programs in native TJS without traversing prose."""
import json,shutil,subprocess,uuid,hashlib
from pathlib import Path
from verify_packaged_host import desktop_payload
from portable_scripts import encode_unicode_scripts
from host_process import write_split_test_xp3 as write_test_xp3,wait_engine
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/route-contract')
def main():
 from full_payload import collect,thin_host
 files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
 first=files['scenario/first.ks'].decode('utf16').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[s]');first=first.replace('[eval exp="global.QTitle.open(true)"]','[s]')
 files['scenario/first.ks']=first.encode('utf8')
 files['AfterInit.tjs']=(ROOT/'android/probe/route_fixture.tjs').read_bytes();encode_unicode_scripts(files)
 WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir();exe=run/'route.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
 with (run/'stdout.txt').open('wb') as out:
  proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
  try:wait_engine(proc,30)
  except subprocess.TimeoutExpired:proc.terminate();proc.wait()
 log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');print(log[-6000:]);assert 'ROUTE_PASS' in log and 'ROUTE_FAIL' not in log
 checks={l.split('ROUTE_CHECK ',1)[1].rsplit('=',1)[0]:l.endswith('=1') for l in log.splitlines() if 'ROUTE_CHECK ' in l};r=dict(ok=all(checks.values()),checks=checks,run=str(run),source_sha256=hashlib.sha256(files['system/qlie_route_data.tjs']).hexdigest(),host_audio_muted=True)
 (WORK/'result.json').write_text(json.dumps(r,indent=2));print(json.dumps(r,indent=2));assert r['ok']
if __name__=='__main__':main()
