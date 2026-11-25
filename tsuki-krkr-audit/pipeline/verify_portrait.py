"""Focused real chapter Face/Font[1], native input and bookmark checks."""
import argparse,hashlib,io,json,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from host_process import write_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
from staged_payload import overlay
from tjs_data import assignment
from verify_menu_style import rgba
from verify_packaged_host import desktop_payload
ROOT=Path(__file__).resolve().parents[1];WORK=Path('D:/Dev/TsukiAndroid/portrait-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.28-probe/TsukiOtome-Android-Probe-0.1.28-probe-debug.apk')
def main():
 p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--expect-old',action='store_true');a=p.parse_args()
 apk=OLD if a.staged or a.expect_old else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text())['apk'])
 files,_=desktop_payload(apk)
 if a.staged:overlay(files)
 dec=lambda b:b.decode('utf16') if b.startswith(b'\xff\xfe') else b.decode('utf8')
 first=dec(files['scenario/first.ks']);first=first.replace('scenario/本編/c00_01a.ks','scenario/本編/c02_01a.ks')
 files['scenario/first.ks']=first.encode('utf8');files['AfterInit.tjs']=(ROOT/'android/probe/portrait_fixture.tjs').read_bytes();encode_unicode_scripts(files)
 WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
 exe=run/'portrait.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_test_xp3(run/'data.xp3',files)
 with (run/'stdout.txt').open('wb') as out:
  proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
  try:wait_engine(proc,50)
  except subprocess.TimeoutExpired:proc.terminate();proc.wait()
 log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');print(log[-5500:])
 if a.expect_old:
  r=dict(expected_rejection_passed='PORTRAIT_FAIL exact_source_portrait_present' in log,apk_sha256=hashlib.sha256(apk.read_bytes()).hexdigest(),run=str(run));(WORK/'negative-result.json').write_text(json.dumps(r,indent=2));assert r['expected_rejection_passed'];return
 assert 'PORTRAIT_PASS' in log and 'PORTRAIT_FAIL' not in log,log[-3500:]
 checks={l.split('PORTRAIT_CHECK ',1)[1].rsplit('=',1)[0]:l.endswith('=1') for l in log.splitlines() if 'PORTRAIT_CHECK ' in l}
 contract=assignment(dec(files['system/qlie_face_data.tjs']))
 for tag,name in [('first','大蔵りそな/res_f_0_0_01'),('changed','大蔵りそな/res_f_0_0_08')]:
  art=Image.open(io.BytesIO(files[contract['files'][name]['storage']])).convert('RGBA');expected=Image.new('RGBA',(1280,720));expected.paste(art,(188-art.width//2,720-art.height))
  actual=rgba(data/('portrait-'+tag+'.bmp'));checks['source_portrait_rgba_and_anchor_'+tag]=max(v[1] for v in ImageChops.difference(expected,actual).getextrema())<=1
  name_im=rgba(data/('name-'+tag+'.bmp'));colors=[rgb for *rgb,alpha in name_im.getdata() if alpha>240];color=contract['name_font']['style_color'];target=[(color>>16)&255,(color>>8)&255,color&255]
  checks['actual_name_has_source_pink_outline_'+tag]=any(max(abs(a-b) for a,b in zip(rgb,target))<3 for rgb in colors)
 for left,right,label in [('portrait-changed','portrait-loaded','loaded_portrait_pixels'),('name-changed','name-loaded','loaded_name_pixels'),('body-before','body-after-name','body_text_unchanged'),('scene-with-portrait-hidden-by-priority','scene-with-portrait-already-hidden','thumbnail_excludes_portrait')]:
  checks[label]=all(v==(0,0) for v in ImageChops.difference(rgba(data/(left+'.bmp')),rgba(data/(right+'.bmp'))).getextrema())
 r=dict(ok=all(checks.values()),checks=checks,run=str(run),apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),staged=a.staged,android_device_verified=False)
 (WORK/('staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(r,ensure_ascii=False,indent=2));print(json.dumps(r,ensure_ascii=False,indent=2));assert r['ok']
if __name__=='__main__':main()
