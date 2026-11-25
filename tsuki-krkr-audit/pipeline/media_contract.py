"""Original OP Theora file and ABMP end-roll sources, without visual recreation."""
import hashlib,json,re,shutil
from pathlib import Path
from actor_contract import read
from qlie_templates import virtual_file
from build_qlie_effect_assets import tjs
ROOT=Path(__file__).resolve().parents[1];DATA=ROOT/'runtime/run/data'
def build():
 source=Path('D:/Game/近月少女的礼仪/近月少女的礼仪/GameData/movie/op1.ogv');dest=DATA/'movie/op1.ogv';dest.parent.mkdir(exist_ok=True)
 if not dest.exists() or hashlib.file_digest(dest.open('rb'),'sha256').hexdigest()!=hashlib.file_digest(source.open('rb'),'sha256').hexdigest():shutil.copy2(source,dest)
 p=virtual_file('script/endroll/main.s');text=read(p);rolls={}
 for name,suffix in re.findall(r'\\ans,"([^"]+)"\s+\\cal,n="([^"]+)"',text):rolls[name]='script/endroll/ed_'+suffix.lower()+'.b'
 audio=virtual_file('音楽/ed.ogg');assert audio is not None
 rel=audio.relative_to(ROOT/'extracted').as_posix()
 from convert_s3 import load_assets,resolve
 index=load_assets()
 def voice(name):
  storage,found=resolve(index,'voice',name.removesuffix('.ogg'))
  return storage if found else ''
 music=virtual_file('音楽/bgm50.ogg');assert music is not None
 clip_audio=virtual_file('音楽/ShinyMoon_Short_puls_BGM54.ogg');assert clip_audio is not None
 data=dict(movie='movie/op1.ogv',movie_sha256=hashlib.file_digest(source.open('rb'),'sha256').hexdigest(),rolls=rolls,roll_music=rel,minimum_roll_wait=5000,roll_time=260000,roll_enter=1000,roll_leave=2000,movie_minimum_wait=4000,source=p.relative_to(ROOT).as_posix(),source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),april_music=music.relative_to(ROOT/'extracted').as_posix(),april_logo_voices=[voice(n) for n in ['ASA_SP42','ap_v_aeo0022','LUN_SP28','MIN_SP23','MIZ_SP23','UFJ_SP23b','RES_SPAP']],april_title_voices=[voice('ASA_SP43'),voice('AEO_SP22')],april_sources={n:hashlib.sha256(virtual_file(n).read_bytes()).hexdigest() for n in ['script/aprillogo/main.s','script/apriltitle/main.s','script/apriltitle/layout.s']})
 clip_source=ROOT/'scenario_cn/本編/l12_04b.s'
 data['native_clip']=dict(alias='effect/L12_04B_base',audio=clip_audio.relative_to(ROOT/'extracted').as_posix(),source=clip_source.relative_to(ROOT).as_posix(),source_sha256=hashlib.sha256(clip_source.read_bytes()).hexdigest(),sync_audio_position_gt=0,position=[0,0,0],sound_channel=0,sound_volume=255,sound_volume_type=4)
 (DATA/'system/qlie_media_data.tjs').write_text('global.QMediaData='+tjs(data)+';\n',encoding='utf8');(ROOT/'build/full-content/media.json').write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf8')
 return data
if __name__=='__main__':build()
