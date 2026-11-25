"""Run the exact shipped diagnostic scenario and Unicode script payload in real KAG."""
from host_process import wait_engine
import json
from pathlib import Path
import shutil
import subprocess
from PIL import Image,ImageChops
from host_process import write_test_xp3 as write_xp3
from stage_android_probe import scoped_reader_files,reader_units_for_scope
from portable_scripts import encode_unicode_scripts

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/'runtime/run/data'
WORK=Path(r'D:/Dev/TsukiAndroid/reader-diagnostics-contract')

def main():
    WORK.mkdir(parents=True,exist_ok=True);engine=WORK/'diagnostics.exe'
    shutil.copy2(ROOT/'runtime/run/tvpwin32.exe',engine)
    shutil.copytree(ROOT/'runtime/run/plugin',WORK/'plugin',dirs_exist_ok=True)
    files={}
    for folder in ('system','image','rule','others','sound'):
        for p in (DATA/folder).rglob('*'):
            if p.is_file() and not p.name.startswith('cfg_'):files[p.relative_to(DATA).as_posix()]=p.read_bytes()
    files.update(scoped_reader_files())
    records=reader_units_for_scope()
    voice=next(e['voice'] for e in records['本編/c00_01a'] if e['voice'])
    scene=json.loads((ROOT/'build/reader-contract.json').read_text(encoding='utf-8'))['layout']['scenes']['本編/c00_01a']
    for path in [voice,scene['background']]:
        assert path and (DATA/path).is_file(),path
        files[path]=(DATA/path).read_bytes()
    for n in ('scenario/first.ks','scenario/ui_init.ks','startup.tjs'):files[n]=(DATA/n).read_bytes()
    files['AfterInit.tjs']=b'kag.visible=false;global.TsukiTouchInput=true;global.sf.qChoiceSeen=%[];global.sf.qSceneSeen=%[];System.exceptionHandler=function(e){Debug.message("SHIPPED_DIAG_FAIL "+(typeof e=="String"?e:e.message));System.exit();return true;};'
    files['scenario/first.ks']=files['scenario/first.ks'].decode('utf-8').replace('[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]','[jump storage="scenario/reader_diagnostics.ks"]').encode('utf-8')
    files['scenario/reader_diagnostics.ks']=(ROOT/'android/probe/reader_diagnostics.ks').read_bytes()
    files['scenario/log_scroll_diagnostics.ks']=(ROOT/'android/probe/log_scroll_diagnostics.ks').read_bytes()
    encoded=encode_unicode_scripts(files);write_xp3(WORK/'data.xp3',files)
    with (WORK/'stdout.txt').open('wb') as out:
        p=subprocess.Popen([str(engine),'-reader-fixture=1','-readencoding=Shift_JIS'],cwd=WORK,stdout=out,stderr=subprocess.STDOUT,creationflags=subprocess.CREATE_NO_WINDOW)
        try:wait_engine(p,45)
        except subprocess.TimeoutExpired:p.terminate();p.wait()
    log=(WORK/'stdout.txt').read_bytes().decode('cp932',errors='replace')
    ok='diagnostics_done failures=0' in log and 'SHIPPED_DIAG_FAIL' not in log
    if not ok:print(log[-6500:]);raise SystemExit(1)
    shots={}
    for name in ['choice-fresh','choice-visited','choice-disabled','scene-menu','log','log-scroll-top','log-scroll-middle','log-scroll-bottom','log-scroll-locked','log-scroll-without-thumb']:
        paths=list(WORK.rglob('tsuki-'+name+'.bmp'));assert paths,name
        shots[name]=str(max(paths,key=lambda p:p.stat().st_mtime))
    def crop(name):
        with Image.open(shots[name]) as im:return im.convert('RGB').crop((320,230,960,290))
    fresh=crop('choice-fresh');visited=crop('choice-visited');disabled=crop('choice-disabled')
    assert ImageChops.difference(fresh,visited).getbbox(),'chosen native ABMP selector produced identical pixels'
    assert ImageChops.difference(fresh,disabled).getbbox() is None,'SelectedColor OFF did not restore original unselected pixels'
    assert 'differs=1' in log,'Chinese glyphs were not distinguished from question mark'
    assert 'diag_pass log_pixels_not_question_fallback' in log and 'diag_pass production_text_numeric_hash' in log
    assert 'scrollbar_diagnostics_done' in log and 'diag_pass scrollbar_does_not_cover_down_arrow' in log
    with Image.open(shots['log-scroll-bottom']) as shown,Image.open(shots['log-scroll-without-thumb']) as hidden:
        difference=ImageChops.difference(shown.convert('RGB'),hidden.convert('RGB'))
        box=difference.getbbox()
        assert box is not None and box==(1125,548,1144,586),'Thumb pixels must be visible in the final composite, not only in its own bitmap'
    assert 'diag_pass log_swipe_keeps_voice_tap' in log
    report=dict(ok=True,fixture='android/probe/reader_diagnostics.ks',native_hit_checks=log.count('diag_pass native_hit_target'),
                native_selected_bank_pixels=True,selected_color_off_restores_pixels=True,scene_unread_and_setting_gates=True,
                scene_no_and_yes_resume_same_conductor=True,original_ogg_on_off=True,premature_status_stop_guard=True,
                unicode_bom_script_files=len(encoded),reader_locale_test='Shift_JIS default with explicit Unicode BOM payload',
                font_glyph_probe=True,actual_log_bitmap_question_fallback_negative=True,production_text_numeric_hash=True,
                scrollbar_native_geometry_and_pointer=True,scrollbar_assertions=log.count('diag_pass scrollbar_'),
                scrollbar_composite_visible=True,log_swipe_assertions=log.count('diag_pass log_swipe_'),
                screenshots=shots,android_verified=False,physical_touch_dispatch_verified=False)
    (WORK/'result.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(report,ensure_ascii=False,indent=2))

if __name__=='__main__':main()
