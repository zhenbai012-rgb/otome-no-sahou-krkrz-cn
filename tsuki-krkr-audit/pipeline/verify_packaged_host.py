"""Run the actual APK payload in desktop KAG with only platform adapters changed.

This verifies shipped startup and scripts together. It does not emulate Android.
"""
from host_process import wait_engine
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import zipfile
from host_process import write_test_xp3 as write_xp3
from verify_packaged_runtime import verify_apk
from xp3_reader import XP3Reader
from PIL import Image,ImageChops

ROOT=Path(__file__).resolve().parents[1]
PROJECT=Path('D:/Dev/TsukiAndroid/probe')
WORK=PROJECT.parent/'packaged-host-contract'


def desktop_payload(apk):
    with zipfile.ZipFile(apk) as z:raw=z.read('assets/data.xp3')
    archive=XP3Reader(raw)
    files={n:archive.read(n) for n in archive.files}
    startup=files['startup.tjs'].decode('utf-16')
    startup='global.TsukiSkipTitle=true;\n'+startup
    assert startup.count('Plugins.link("KAGParserEx.dll");')==1
    startup=startup.replace('Plugins.link("KAGParserEx.dll");',
                            'Plugins.link("KAGParser.dll");Plugins.link("wuvorbis.dll");')
    # This older Windows core uses installed GDI fonts and has no Font.addFont.
    # The corresponding Windows files are byte-for-byte the packaged fonts.
    for name in ('simsun.ttc','msyh.ttc','simhei.ttf'):
        assert files['fonts/'+name]==(Path('C:/Windows/Fonts')/name).read_bytes()
    startup=startup.replace('Font.addFont("fonts/simsun.ttc");Font.addFont("fonts/msyh.ttc");','')
    startup=startup.replace('Debug.message("TSUKI_FONT registered=" + Font.addFont("fonts/simhei.ttf").join(","));','')
    files['startup.tjs']=b'\xff\xfe'+startup.encode('utf-16-le')
    return files,raw


def main():
    validation=json.loads((PROJECT/'apk-validation.json').read_text(encoding='utf-8'))
    apk=Path(validation['apk'])
    assert validation['ok'] and hashlib.sha256(apk.read_bytes()).hexdigest()==validation['sha256']
    assert verify_apk(apk)['ok'], 'Shipped payload differs from verified sources'
    files,raw=desktop_payload(apk)
    first=files['scenario/first.ks'].decode('utf-16')
    call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]'
    assert first.count(call)==1
    files['scenario/first.ks']=b'\xff\xfe'+first.replace(call,
        '[jump storage="scenario/reader_diagnostics.ks" target="*MAIN"]').encode('utf-16-le')
    files['AfterInit.tjs']=b'\xff\xfe'+('kag.visible=false;'
        'System.exceptionHandler=function(e){Debug.message("PACKAGED_HOST_FAIL "+'
        '(typeof e=="String"?e:e.message));System.exit();return true;};').encode('utf-16-le')
    WORK.mkdir(parents=True,exist_ok=True)
    engine=WORK/'packaged-test.exe'
    shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        process=subprocess.Popen([str(engine),'-reader-fixture=1','-readencoding=Shift_JIS'],
            cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(process,45)
        except subprocess.TimeoutExpired:process.terminate();process.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    ok='diagnostics_done failures=0' in log and 'PACKAGED_HOST_FAIL' not in log
    if ok:
        with Image.open(next(WORK.rglob('tsuki-log-scroll-bottom.bmp'))) as shown,Image.open(next(WORK.rglob('tsuki-log-scroll-without-thumb.bmp'))) as hidden:
            visible=ImageChops.difference(shown.convert('RGB'),hidden.convert('RGB')).getbbox()==(1125,548,1144,586)
        ok=visible and 'diag_pass log_swipe_keeps_voice_tap' in log
    else:visible=False
    report=dict(ok=ok,apk_sha256=validation['sha256'],resource_sha256=hashlib.sha256(raw).hexdigest(),
        source='Actual assets/data.xp3 from verified APK',
        test_only_adapters=['Desktop KAGParser and Vorbis DLLs','Identical installed Windows fonts instead of Android font registration',
                            'Diagnostic entry and exception handler','WaveSoundBuffer.globalVolume=0 in isolated test startup; channel settings and real audio decoding/timing unchanged',
                            'WM_NULL heartbeat for the hidden legacy Win32 event loop; no input or script/timing changes'],
        unicode_default='Shift_JIS',native_menu_shim_unchanged=True,
        original_media_and_font_bytes_unchanged=True,scrollbar_composite_visible=visible,
        log_swipe_assertions=log.count('diag_pass log_swipe_'),android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(report,ensure_ascii=False,indent=2))
    if not ok:print(log[-6000:]);raise SystemExit(1)


if __name__=='__main__':main()
