"""Focused host check for auxiliary SysButtons and the Click.b wait cursor."""
import json,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from full_payload import collect,thin_host,ROOT
from host_process import write_split_test_xp3,wait_engine
from portable_scripts import encode_unicode_scripts
WORK=Path('D:/Dev/TsukiAndroid/sysaux-contract')


def load_bmp32(path):
    import struct
    raw=path.read_bytes()
    if raw[:2]!=b'BM':raise ValueError(path)
    offset=struct.unpack_from('<I',raw,10)[0];w,h=struct.unpack_from('<ii',raw,18)
    return Image.frombytes('RGBA',(w,abs(h)),raw[offset:],'raw','BGRA',0,-1 if h>0 else 1)


def main():
    files=thin_host(collect(),prelude='global.TsukiSkipTitle=true;\n')
    first=files['scenario/first.ks'].decode('utf16')
    call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]'
    assert first.count(call)==1
    files['scenario/first.ks']=first.replace(call,'[s]').encode('utf8')
    files['AfterInit.tjs']=(ROOT/'android/probe/sysaux_fixture.tjs').read_bytes()
    encode_unicode_scripts(files)
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'sysaux.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe)
    shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin');write_split_test_xp3(run/'data.xp3',files)
    with (run/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data)],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,90)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(run/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    checks=[l.split('SX_CHECK ',1)[1] for l in log.splitlines() if 'SX_CHECK ' in l]
    ok='SX_PASS' in log and 'SX_FAIL' not in log
    crops={}
    for name in ('cursor-0','cursor-500','cursor-1500','cursor-2500','cursor-auto-0','cursor-auto-2000'):
        p=data/(name+'.bmp')
        if not p.is_file():
            ok=False;crops[name]='missing';continue
        im=load_bmp32(p).convert('RGBA');bbox=im.getchannel('A').getbbox();crops[name]=bbox
        if name=='cursor-0' and bbox is not None:
            ok=False;crops[name]='0ms_visible'
        if name in ('cursor-500','cursor-1500','cursor-2500') and bbox is None:
            ok=False;crops[name]='empty'
    if crops.get('cursor-500') not in (None,'missing','empty') and crops.get('cursor-2500') not in (None,'missing','empty'):
        a=load_bmp32(data/'cursor-500.bmp').convert('RGBA');b=load_bmp32(data/'cursor-2500.bmp').convert('RGBA')
        if ImageChops.difference(a,b).getbbox() is not None:
            ok=False;crops['2500_equals_500']=False
        else:crops['2500_equals_500']=True
    if crops.get('cursor-auto-0') not in (None,'missing','empty') and crops.get('cursor-auto-2000') not in (None,'missing','empty'):
        a=load_bmp32(data/'cursor-auto-0.bmp').convert('RGBA');b=load_bmp32(data/'cursor-auto-2000.bmp').convert('RGBA')
        crops['auto_color_changes']=ImageChops.difference(a.convert('RGB'),b.convert('RGB')).getbbox() is not None
        if not crops['auto_color_changes']:ok=False
    view={}
    for name in ('view-1','view-2'):
        p=data/(name+'.bmp')
        if not p.is_file():ok=False;view[name]='missing';continue
        im=load_bmp32(p).convert('RGBA');view[name]=im.getchannel('A').getbbox()
        if view[name] is None:ok=False;view[name]='empty'
    if view.get('view-1') not in (None,'missing','empty') and view.get('view-2') not in (None,'missing','empty'):
        a=load_bmp32(data/'view-1.bmp').convert('RGBA');b=load_bmp32(data/'view-2.bmp').convert('RGBA')
        view['zoom_pixels_differ']=ImageChops.difference(a.convert('RGB'),b.convert('RGB')).getbbox() is not None
        if not view['zoom_pixels_differ']:ok=False
    result=dict(ok=ok,checks=checks,check_count=len(checks),run=str(run),cursor_crops=crops,view=view,host_audio_muted=True,android_device_verified=False)
    (WORK/'result.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    print(log[-4000:]);print('Result:',ok,'checks:',len(checks));assert ok


if __name__=='__main__':main()