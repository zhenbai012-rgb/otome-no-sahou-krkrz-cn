"""One muted KAG startup/config/system-voice smoke using the actual APK patch."""
from pathlib import Path
import json
import os
import shutil
import subprocess
import zipfile

import r018_host as H
from host_process import write_test_xp3, wait_engine
from xp3_reader import XP3Reader

A = Path(__file__).resolve().parents[1]
OUT = A/'deliver/merged-r042'
W = Path('D:/Dev/TsukiAndroid/r042-merged-smoke')

FIXTURE = '''
global.TsukiAcceptanceActive=true;
global.TsukiSkipTitle=true;
global.R042tick=function(){
 if(typeof global.TsukiAcceptanceReady=="undefined" || !global.TsukiAcceptanceReady)return;
 global.R042timer.enabled=false;
 try {
  if(WaveSoundBuffer.globalVolume!=0)throw "not muted";
  if(global.QSysVoiceData.events.config!="%s_SP05")throw "wrong voice table";
  global.CFG.vals.SystemVoice="ルナ";
  global.CFG.open();
  var credit=global.CFG.credit;
  if(!credit.visible || credit.opacity!=255 || credit.absolute!=3500000)throw "credit not visible";
  var voice=global.QSysVoice.last;
  if(voice.event!="config" || voice.reason!="ok" || voice.path!="data7/ボイス/lun_sp05.ogg")throw "voice did not play: "+voice.reason;
  if(global.QSysVoice.lastPlayed===void)throw "decoder/play failed";
  global.CFG.close();
  if(global.CFG.credit!==void)throw "credit not released";
  Debug.message("R042_MERGED_PASS startup=1 credit_visible=1 config_voice_played=1 close_cleanup=1 muted=1");
  System.exit(0);
 } catch(e){Debug.message("R042_MERGED_FAIL "+e);System.exit(1);}
};global.R042timer=new Timer(global.R042tick,"");global.R042timer.interval=50;global.R042timer.enabled=true;
'''


def main():
    W.mkdir(parents=True, exist_ok=True)
    (W/'controlled-marker.json').write_text('{"task":"R042-merged-smoke"}')
    (W/'tsuki-runtime.cfg').write_text('title_gpu=false\nshutter_planned=false\n', 'utf-16')
    assert not (W/'data.xp3').exists(), 'do not overwrite existing hard link'
    result = json.loads((OUT/'merge-result.json').read_text('utf8'))
    with zipfile.ZipFile(result['apk']) as z:
        reader = XP3Reader(z.read('assets/tsuki/part00.bin'))
        files = {n: reader.read(n) for n in reader.files}
    H.desktop_startup(files, FIXTURE)
    write_test_xp3(W/'data.xp3', files)
    os.replace(W/'data.xp3', W/'patch.xp3')
    os.link(A/'r018-work/run/r026-smoke/data.xp3', W/'data.xp3')
    shutil.copy2(H.ENGINE, W/'test.exe')
    shutil.copytree(H.PLUGIN, W/'plugin', dirs_exist_ok=True)
    with (W/'stdout.txt').open('wb') as out:
        p = subprocess.Popen([str(W/'test.exe'), '-datapath='+str(W/'userdata')],
                             cwd=W, stdout=out, stderr=subprocess.STDOUT,
                             creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            code = wait_engine(p, 25)
        except subprocess.TimeoutExpired:
            p.terminate(); p.wait(); code = -999
    log = (W/'stdout.txt').read_bytes().decode('cp932', errors='replace')
    ok = code==0 and 'R042_MERGED_PASS' in log
    smoke = dict(ok=ok, exit_code=code, host_only=True, android_verified=False,
                 muted=True, packaged_patch=True, log=str(W/'stdout.txt'),
                 scope='startup, config credit visibility/cleanup, real system voice decode/play')
    (OUT/'host-smoke.json').write_text(json.dumps(smoke, indent=2)+'\n', 'utf8')
    result['host_smoke'] = smoke
    (OUT/'merge-result.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', 'utf8')
    print(json.dumps(smoke))
    if not ok:
        print(log[-4500:]); raise SystemExit(1)


if __name__ == '__main__':
    main()
