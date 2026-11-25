"""Focused real-engine checks for reported save, flash, wait and font defects."""
import argparse,hashlib,io,json,re,shutil,subprocess,uuid
from pathlib import Path
from PIL import Image,ImageChops
from host_process import wait_engine,write_test_xp3
from portable_scripts import encode_unicode_scripts
from tjs_data import assignment
from verify_menu_style import rgba
from verify_packaged_host import desktop_payload
ROOT=Path(__file__).resolve().parents[1]
WORK=Path('D:/Dev/TsukiAndroid/reported-fixes-contract')
OLD=Path('D:/Game/TsukiOtome_Android_Probe/0.1.26-probe/TsukiOtome-Android-Probe-0.1.26-probe-debug.apk')


def main():
    p=argparse.ArgumentParser();p.add_argument('--staged',action='store_true');p.add_argument('--expect-old',action='store_true');a=p.parse_args()
    apk=OLD if a.staged or a.expect_old else Path(json.loads(Path('D:/Dev/TsukiAndroid/probe/apk-validation.json').read_text(encoding='utf8'))['apk'])
    files,_=desktop_payload(apk)
    if a.staged:
        from staged_payload import overlay
        overlay(files)
    def decode(raw):return raw.decode('utf16') if raw.startswith(b'\xff\xfe') else raw.decode('utf-8-sig')
    wait_tag=re.search(r'\[wait time=&global.QFx.unitWait [^\]]+\]',decode(files['scenario/本編/c00_01b.ks']))[0]
    # The affected original sentence is click:3000; use the production tag,
    # real KAG timeout and native story click. Never shorten shipping timings.
    wait_script='*MAIN\n'
    for name,mode,duration in [('click','click',3000),('only','waitonly',300),('natural','click',3000)]:
        wait_script+='[iscript]\n'
        wait_script+=f'global.QFx.prepareUnit("avg",[],[%[wait:"{mode}:{duration}"]]);global.QFx.endUnit();global.WC.name="{name}";global.WC.clicked=false;global.WC.start=System.getTickCount();\n'
        wait_script+='[endscript]\n'+wait_tag+'\n[iscript]\n'
        wait_script+=f'global.Debug.message("REPORTED_WAIT {name} "+(System.getTickCount()-global.WC.start));global.WC.name="";\n[endscript]\n'
    wait_script+='[eval exp="global.Debug.message(\'REPORTED_WAIT_DONE\');global.System.exit();"]\n[s]\n'
    wait_after='''kag.visible=false;global.WC=%[name:"",clicked:false,start:0];
System.exceptionHandler=function(e){Debug.message("REPORTED_WAIT_FAIL "+e);System.exit();return true;};
global.WC.timer=new Timer(function(){
 if(global.WC.name=="" || global.WC.name=="natural" || global.WC.clicked || System.getTickCount()-global.WC.start<100)return;
 global.WC.clicked=true;var p=global.kag.primaryLayer,h=p.getLayerAt(640,360),x=640,y=360,q=h;
 while(q!==p && q!==null){x-=q.left;y-=q.top;q=q.parent;}h.onMouseDown(x,y,global.mbLeft,0);h.onMouseUp(x,y,global.mbLeft,0);
},"");global.WC.timer.interval=20;global.WC.timer.enabled=true;'''
    WORK.mkdir(exist_ok=True);run=WORK/uuid.uuid4().hex;run.mkdir();data=run/'userdata';data.mkdir()
    exe=run/'reported-fixes.exe';shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',exe);shutil.copytree(ROOT/'runtime/run/plugin',run/'plugin')
    def launch(payload,name,restart=False):
        encode_unicode_scripts(payload);write_test_xp3(run/'data.xp3',payload)
        path=run/(name+'.txt')
        with path.open('wb') as out:
            proc=subprocess.Popen([str(exe),'-readencoding=Shift_JIS','-datapath='+str(data),'-reported-restart='+str(int(restart))],cwd=run,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
            try:wait_engine(proc,60)
            except subprocess.TimeoutExpired:proc.terminate();proc.wait()
        return path.read_bytes().decode('cp932',errors='replace')
    waited=dict(files);first=decode(waited['scenario/first.ks']);call='[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]';assert first.count(call)==1
    waited['scenario/first.ks']=first.replace(call,'[call storage="scenario/reported-wait.ks" target="*MAIN"]').encode('utf8')
    waited['scenario/reported-wait.ks']=wait_script.encode('utf8');waited['AfterInit.tjs']=wait_after.encode('utf8')
    log_wait=launch(waited,'wait');assert 'REPORTED_WAIT_DONE' in log_wait and 'REPORTED_WAIT_FAIL' not in log_wait,log_wait[-4000:]
    times={n:int(ms) for n,ms in re.findall(r'REPORTED_WAIT (click|only|natural) (\d+)',log_wait)}
    ui=dict(files);ui['AfterInit.tjs']=(ROOT/'android/probe/reported_ui_fixture.tjs').read_bytes()
    log=launch(ui,'ui');assert 'REPORTED_UI_DONE' in log and 'REPORTED_FAIL' not in log,log[-6500:]
    restart=launch(dict(ui),'restart',True);assert 'REPORTED_RESTART_DONE' in restart and 'REPORTED_FAIL' not in restart,restart[-3500:]
    checks={s.split('REPORTED_CHECK ',1)[1].rsplit('=',1)[0]:s.endswith('=1') for s in (log+'\n'+restart).splitlines() if 'REPORTED_CHECK ' in s}
    checks['original_click_wait_can_be_clicked_early']=times.get('click',9999)<900
    checks['original_waitonly_rejects_click']=times.get('only',0)>=280
    checks['original_3000ms_preserved_without_input']=2950<=times.get('natural',0)<=3800
    source_flash=rgba(data/'source-flash.bmp').convert('RGB')
    checks['source_flash_covers_full_canvas']=all(low==255 and high==255 for low,high in source_flash.getextrema())
    saved=Image.open(data/'tsuki-sl0.bmp').convert('RGB');reference=rgba(data/'expected-thumb.bmp').convert('RGB')
    checks['saved_thumbnail_omits_text_and_ui']=max(v[1] for v in ImageChops.difference(saved,reference).getextrema())==0
    checks['open_config_is_omitted_from_scene_capture']=rgba(data/'config-scene-thumb.bmp').convert('RGB').tobytes()==reference.tobytes()
    checks['scene_capture_restores_config_visibility']=rgba(data/'config-before-scene-capture.bmp').tobytes()==rgba(data/'config-after-scene-capture.bmp').tobytes()
    before=rgba(data/'story-before-save.bmp').convert('RGB');after=rgba(data/'story-after-save.bmp').convert('RGB')
    checks['final_story_has_no_residual_slot']=max(v[1] for v in ImageChops.difference(before.crop((210,70,645,190)),after.crop((210,70,645,190))).getextrema())==0
    cfg=assignment(decode(files['system/source_config_data.tjs']));part=next(x for x in cfg['preview_parts'][1] if x['track']=='Window')
    raw=Image.open(io.BytesIO(files[part['storage']])).convert('RGBA');raw.putalpha(raw.getchannel('A').point(lambda v:v*int(cfg['defaults']['WindowAlpha'])//255))
    hidden=rgba(data/'window-without.bmp');hidden.alpha_composite(raw,(675+part['offset'][0],190+part['offset'][1]));shown=rgba(data/'window-shown.bmp')
    checks['window_preview_in_final_composite']=max(v[1] for v in ImageChops.difference(hidden.convert('RGB'),shown.convert('RGB')).getextrema())<=3
    checks['chosen_font_changes_preview_pixels']=ImageChops.difference(rgba(data/'font-before.bmp').convert('RGB'),rgba(data/'font-after.bmp').convert('RGB')).getbbox() is not None
    rendered=[rgba(data/f'font-choice-{i}.bmp').convert('RGB').tobytes() for i in range(3)]
    checks['three_font_choices_have_distinct_glyphs']=len(set(rendered))==3
    result=dict(ok=all(checks.values()),checks=checks,wait_elapsed_ms=times,run=str(run),staged=a.staged,
                apk_sha256=None if a.staged else hashlib.sha256(apk.read_bytes()).hexdigest(),host_audio_muted=True,android_device_verified=False)
    if a.expect_old:result['expected_rejection_passed']=not checks['no_save_art_after_late_mouse_leave'] and not checks['saved_thumbnail_omits_text_and_ui'] and not checks['source_flash_covers_full_canvas'] and not checks['font_picker_has_no_yes_no_placeholders_0']
    (WORK/('negative-result.json' if a.expect_old else 'staged-result.json' if a.staged else 'result.json')).write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8');print(json.dumps(result,ensure_ascii=False,indent=2))
    assert result['expected_rejection_passed'] if a.expect_old else result['ok']

if __name__=='__main__':main()
