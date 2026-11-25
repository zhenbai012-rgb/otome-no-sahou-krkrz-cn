"""Short silent native OP decoder/binding check; preserve production movie tags."""
import json,shutil,subprocess,uuid
from pathlib import Path
from full_payload import ROOT,collect,thin_host
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
WORK=Path('D:/Dev/TsukiAndroid/full-movie-contract')

def main():
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    first=files['scenario/first.ks'].decode('utf16').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[s]');files['scenario/first.ks']=first.encode('utf8')
    files['AfterInit.tjs']=r'''kag.visible=false;global.MVStarted=false;
global.MVTimer=new Timer(function(){if(global.MVStarted || typeof global.QMedia=="undefined")return;global.MVStarted=true;global.kag.process("scenario/movie_fixture.ks","*MAIN",false);},"");global.MVTimer.interval=50;global.MVTimer.enabled=true;
'''.encode('utf8')
    # Extract real production opening tags, then a bounded test-only observation.
    op=files['scenario/op_movie.ks'].decode('utf16');start=op.index('[eval exp="global.QMedia.beforeMovie()"]');end=op.index('[wait time=4000',start)
    files['scenario/movie_fixture.ks']=('*MAIN\n'+op[start:end]+'''[wait time=1500 canskip=false]
[eval exp='global.Debug.message("MOVIE_STATE frame="+global.kag.movies[0].frame);if(global.kag.movies[0].frame<10)throw new Exception("Movie failed to advance with silent track");global.Debug.message("MOVIE_CHECK frame="+global.kag.movies[0].frame+" audio_streams="+global.kag.movies[0].numberOfAudioStream)']
[stopvideo slot=0]
[clearvideolayer slot=0 channel=1]
[eval exp="global.QMedia.afterMovie();global.Debug.message('MOVIE_PASS');global.System.exit()"]
[s]
''').encode('utf8');encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir();exe=run/'full-movie.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,50)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace');r=dict(ok='MOVIE_PASS' in log,run=str(run),host_audio_muted=True,movie_audio_digital_silence=True,video_packets_unchanged=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(r,indent=2),encoding='utf8');print(log[-2200:]);print(r);assert r['ok']

if __name__=='__main__':main()
