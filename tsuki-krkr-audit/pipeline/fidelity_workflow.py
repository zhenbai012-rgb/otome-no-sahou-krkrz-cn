"""One entry for source inventory, host regression and isolated Android candidates.

Host success never promotes failed/unknown device feedback to a release pass.
"""
import argparse
from datetime import datetime,timezone
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[1]
ENV=Path(r'D:/Dev/TsukiAndroid')
REPORTS=ROOT/'build/fidelity/runs'

def sha(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()

def stage_scope():
    base=ROOT.resolve()
    for relative in ('runtime/run/data/scenario','runtime/run/_stale'):
        target=(base/relative).resolve()
        if not target.is_relative_to(base):raise RuntimeError('Staging target escaped workspace: '+str(target))

def py_step(name,*args):return (name,[sys.executable,'-X','utf8',str(ROOT/'pipeline'/args[0]),*args[1:]])

def plan(mode):
    audit=[py_step('paired-source-include-aliases','audit_include_aliases.py'),
           py_step('all-source-index','build_prologue_event_manifest.py','--scope','all'),
           py_step('native-layer-hit-and-production-text','audit_runtime_interactions.py'),
           py_step('original-ogg-auto-on-off','verify_original_voice_wait.py'),
           py_step('whole-game-catalog','build_fidelity_catalog.py')]
    host=[py_step('android-native-bmp-storage','verify_bmp_storage.py'),
          py_step('convert-all-source','convert_s3.py'),py_step('stage-runtime','stage_run.py'),
          py_step('runtime-tag-bindings','validate_tags.py'),
          py_step('text-and-effect-boundaries','test_text_boundaries.py'),
          py_step('jump-targets','check_jumps.py'),
          py_step('source-ui-transitions','verify_ui_transitions.py','--staged'),
          py_step('read-resume-text-and-page-memory','verify_read_resume.py','--staged'),
          py_step('legacy-read-resume-text','verify_read_resume.py','--staged','--legacy'),
          py_step('source-save-operations','verify_save_operations.py','--staged'),
          py_step('reader-settings-and-restart','verify_reader_settings.py'),
          py_step('shipped-reader-diagnostics','verify_reader_diagnostics.py'),
          py_step('full-kag','verify_full_kag.py'),
          py_step('actor-matrix-and-colour','verify_actor_render.py'),
          py_step('background-matrix-and-retained-state','verify_background_motion.py'),
          py_step('original-effect-pixels','verify_qlie_effects.py'),
          py_step('scene-composition-and-clock','verify_scene_render.py'),
          py_step('prologue-call-index','build_prologue_event_manifest.py'),
          py_step('prologue-runtime','verify_prologue.py')]
    if mode=='audit':return audit
    if mode=='host':return host+audit
    return host+audit+[
        ('android-candidate',['powershell.exe','-NoProfile','-ExecutionPolicy','Bypass','-File',str(ROOT/'pipeline/build_android_probe.ps1'),'-FreshPackage']),
        py_step('apk-integrity','verify_android_apk.py'),
        py_step('old-encoded-payload-rejection','verify_packaged_runtime.py',
                'D:/Game/TsukiOtome_Android_Probe/0.1.7-probe/TsukiOtome-Android-Probe-0.1.7-probe-debug.apk','--expect-stale'),
        py_step('actual-apk-payload-runtime','verify_packaged_host.py'),
        py_step('actual-apk-story-pointer-input','verify_story_input.py'),
        py_step('actual-apk-ui-transitions','verify_ui_transitions.py'),
        py_step('old-missing-ui-transitions','verify_ui_transitions.py','--apk',
                'D:/Game/TsukiOtome_Android_Probe/0.1.14-probe/TsukiOtome-Android-Probe-0.1.14-probe-debug.apk','--expect-missing'),
        py_step('old-log-scroll-rejection','verify_log_scroll.py','--apk',
                'D:/Game/TsukiOtome_Android_Probe/0.1.9-probe/TsukiOtome-Android-Probe-0.1.9-probe-debug.apk','--expect-blocked'),
        py_step('actual-apk-save-thumbnails','verify_save_thumbnails.py'),
        py_step('actual-apk-save-operations','verify_save_operations.py'),
        py_step('actual-apk-read-resume','verify_read_resume.py'),
        py_step('actual-apk-legacy-read-resume','verify_read_resume.py','--legacy'),
        py_step('old-read-rewind-rejection','verify_read_resume.py','--apk',
                'D:/Game/TsukiOtome_Android_Probe/0.1.13-probe/TsukiOtome-Android-Probe-0.1.13-probe-debug.apk','--expect-rewind'),
        py_step('old-save-operation-rejection','verify_save_operations.py','--apk',
                'D:/Game/TsukiOtome_Android_Probe/0.1.12-probe/TsukiOtome-Android-Probe-0.1.12-probe-debug.apk','--expect-missing'),
        py_step('old-invisible-thumb-rejection','verify_log_scroll.py','--apk',
                'D:/Game/TsukiOtome_Android_Probe/0.1.10-probe/TsukiOtome-Android-Probe-0.1.10-probe-debug.apk','--expect-hidden'),
        py_step('old-missing-save-thumbnails','verify_save_thumbnails.py','--apk',
                'D:/Game/TsukiOtome_Android_Probe/0.1.10-probe/TsukiOtome-Android-Probe-0.1.10-probe-debug.apk','--expect-missing')]

def readiness(evidence_path):
    evidence=json.loads(evidence_path.read_text(encoding='utf-8'))
    validation=ENV/'probe/apk-validation.json'
    apk=json.loads(validation.read_text(encoding='utf-8')) if validation.exists() else {}
    blockers=[]
    if not apk.get('ok'):blockers.append('APK verification missing or failed')
    if apk.get('apk') and (not Path(apk['apk']).is_file() or sha(Path(apk['apk']))!=apk.get('sha256')):
        blockers.append('Verified APK file is missing or changed')
    if evidence.get('apk_sha256')!=apk.get('sha256'):blockers.append('Device evidence is for a different APK')
    for feature in ('visual','manual_story','log','log_swipe','save_thumbnails','save_operations','read_resume','save_page_memory','settings','auto_voice_wait','scene_no_transition','read_transition','menu_transitions'):
        if evidence.get('results',{}).get(feature,{}).get('status')!='pass':blockers.append('Device gate not passed: '+feature)
    return dict(releasable=not blockers,blockers=blockers,scope='probe only; full game remains incomplete',evidence=str(evidence_path))

def editable_inputs():
    files=[]
    for folder,pattern in [('pipeline','*.py'),('pipeline','*.ps1'),('pipeline','*.cpp'),('pipeline','*.tjs'),('krkr/system','*.ks'),('workflow','*.json'),('android','*.java'),('android/probe','*.json'),('android/probe','*.ks'),('android/probe','*.tjs'),('android/native','*.h'),('scenario_cn','*.s')]:
        files.extend((ROOT/folder).rglob(pattern))
    return {p.relative_to(ROOT).as_posix():sha(p) for p in sorted(set(files))}

def write_host_receipt(summary,report_path):
    current=editable_inputs()
    if current!=summary['editable_inputs']:raise RuntimeError('Inputs changed before resource packaging')
    required=[name for name,_ in plan('host')]
    passed={s['name'] for s in summary['steps'] if s['exit_code']==0}
    if not set(required)<=passed:raise RuntimeError('Not all host steps completed')
    receipt=dict(ok=True,inputs=current,steps=required,report=str(report_path))
    (ENV/'probe/host-verified-inputs.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode',choices=['audit','host','candidate','readiness'])
    parser.add_argument('--dry-run',action='store_true')
    parser.add_argument('--device-evidence',type=Path,default=ROOT/'workflow/device-evidence.json')
    args=parser.parse_args()
    if args.mode=='readiness':
        result=readiness(args.device_evidence);print(json.dumps(result,ensure_ascii=False,indent=2));return 0 if result['releasable'] else 2
    steps=plan(args.mode)
    if args.dry_run:
        print(json.dumps(dict(mode=args.mode,steps=[dict(name=n,command=c) for n,c in steps]),ensure_ascii=False,indent=2));return 0
    if args.mode=='candidate':
        base=json.loads((ROOT/'workflow/visual-baseline-0.1.7.json').read_text(encoding='utf-8'))
        app=json.loads((ROOT/'android/probe/app-config.json').read_text(encoding='utf-8'))
        if app['versionCode']<=base['version_code']:raise RuntimeError('Candidate must have a new versionCode; never overwrite the accepted visual baseline.')
    REPORTS.mkdir(parents=True,exist_ok=True)
    run=REPORTS/(datetime.now().strftime('%Y%m%d-%H%M%S')+'-'+args.mode);run.mkdir()
    summary=dict(mode=args.mode,started_utc=datetime.now(timezone.utc).isoformat(),python=sys.executable,editable_inputs=editable_inputs(),steps=[],host_steps_passed=False,device_readiness=readiness(args.device_evidence))
    report_path=run/'report.json'
    def write():report_path.write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    write()
    env=os.environ.copy();env['PYTHONUTF8']='1'
    for name,command in steps:
        if name=='stage-runtime':stage_scope()
        if name=='android-candidate':write_host_receipt(summary,report_path)
        start=time.monotonic();log=run/(name+'.log')
        print('[RUN] '+name,flush=True)
        with log.open('wb') as output:
            process=subprocess.Popen(command,cwd=ROOT,env=env,stdout=output,stderr=subprocess.STDOUT)
            while True:
                try:code=process.wait(timeout=25);break
                except subprocess.TimeoutExpired:print('[RUNNING] '+name+' '+str(int(time.monotonic()-start))+'s; '+str(log),flush=True)
        item=dict(name=name,command=command,exit_code=code,seconds=round(time.monotonic()-start,2),log=str(log),log_sha256=sha(log))
        summary['steps'].append(item);write()
        if code:
            print('[FAILED] '+name+'; '+str(log));print('Report: '+str(report_path));return code
        print('[PASS] '+name+' '+str(item['seconds'])+'s',flush=True)
    current=editable_inputs()
    changed=[n for n in set(current)|set(summary['editable_inputs']) if current.get(n)!=summary['editable_inputs'].get(n)]
    if changed:
        summary['inputs_changed_during_run']=changed;write();print('Source changed during run; results cannot certify the current revision: '+repr(changed));return 3
    summary['host_steps_passed']=True;summary['device_readiness']=readiness(args.device_evidence);write()
    if args.mode=='host':write_host_receipt(summary,report_path)
    (ROOT/'build/fidelity/latest-run.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(dict(report=str(report_path),host_steps_passed=True,device_readiness=summary['device_readiness']),ensure_ascii=False,indent=2))
    return 0

if __name__=='__main__':raise SystemExit(main())
