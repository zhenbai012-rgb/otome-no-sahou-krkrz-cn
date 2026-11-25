"""Inspect actual APK/XP3 script content against current sources, not a reused archive hash."""
import hashlib
import json
import re
from pathlib import Path
import zipfile
from xp3_reader import XP3Reader

ROOT=Path(__file__).resolve().parents[1]
PROJECT=Path(r'D:/Dev/TsukiAndroid/probe')

def verify_payload(data,check_receipts=True):
    from stage_android_probe import scoped_reader_files,reader_units_for_scope,CHAPTERS
    archive=XP3Reader(data);failures=[]
    required=['system/qlie_reader.ks','system/qlie_save_state.ks','system/qlie_transitions.ks','system/qlie_transition_data.tjs','system/qlie_choice.ks','system/qlie_scene_menu.ks','scenario/reader_diagnostics.ks','scenario/log_scroll_diagnostics.ks']
    checks={'required_reader_modules':all(n in archive.files for n in required)}
    def same(name,expected):
        if name not in archive.files:failures.append(name+': missing');return False
        raw=archive.read(name)
        if not raw.startswith(b'\xff\xfe'):failures.append(name+': Unicode BOM missing');return False
        expected=expected.decode('utf-8-sig') if isinstance(expected,bytes) else expected
        ok=raw.decode('utf-16')==expected
        if not ok:failures.append(name+': differs from current source')
        return ok
    module_checks=[]
    for name in ['qlie_faces.ks','qlie_reader.ks','qlie_save_state.ks','qlie_transitions.ks','qlie_choice.ks','qlie_scene_menu.ks','qlie_images.ks','qlie_actors.ks','qlie_effects.ks','qlie_cleanup.ks','qlie_abmp.ks','qlie_title.ks','qlie_audio.ks']:
        module_checks.append(same('system/'+name,(ROOT/'krkr/system'/name).read_bytes()))
    module_checks.append(same('system/config.ks',(ROOT/'krkr/system/source_config.ks').read_bytes()))
    module_checks.append(same('system/saveload.ks',(ROOT/'runtime/run/data/system/saveload.ks').read_bytes()))
    module_checks.append(same('system/sysbuttons.ks',(ROOT/'runtime/run/data/system/sysbuttons.ks').read_bytes()))
    module_checks.append(same('system/qlie_transition_data.tjs',(ROOT/'runtime/run/data/system/qlie_transition_data.tjs').read_bytes()))
    for name in ('qlie_face_data.tjs','qlie_abmp_data.tjs','qlie_title_data.tjs','qlie_cleanup_data.tjs'):
        module_checks.append(same('system/'+name,(ROOT/'runtime/run/data/system'/name).read_bytes()))
    first=archive.read('scenario/first.ks').decode('utf-16')
    checks['production_logo_title_entry']='global.QTitle.open(true)' in first and 'system/qlie_title.ks' in first
    checks['host_title_bypass_absent']='global.TsukiSkipTitle=true' not in archive.read('startup.tjs').decode('utf-16')
    module_checks.append(same('scenario/reader_diagnostics.ks',(ROOT/'android/probe/reader_diagnostics.ks').read_bytes()))
    module_checks.append(same('scenario/log_scroll_diagnostics.ks',(ROOT/'android/probe/log_scroll_diagnostics.ks').read_bytes()))
    checks['packaged_runtime_matches_sources']=all(module_checks)
    checks['packaged_scenarios_current']=all(same(n,(ROOT/'krkr'/n).read_bytes()) for n in CHAPTERS)
    units=reader_units_for_scope()
    checks['stable_read_checkpoints_current']=all(
        archive.read(n).startswith(b'\xff\xfe') and
        [int(v) for v in re.findall(r'^\*__tsuki_read_(\d+)\r?$',archive.read(n).decode('utf-16'),re.M)]==list(range(len(units[n.removeprefix('scenario/').removesuffix('.ks')])))
        for n in CHAPTERS if n in archive.files)
    checks['packaged_reader_data_current']=all(same(n,raw) for n,raw in scoped_reader_files().items())
    scripts=[n for n in archive.files if n.endswith(('.tjs','.ks'))]
    checks['packaged_scripts_explicit_unicode']=all(archive.read(n).startswith(b'\xff\xfe') for n in scripts)
    checks['host_test_mute_absent_from_apk']=all('HOST_AUDIO_MUTED' not in archive.read(n).decode('utf-16') for n in scripts if archive.read(n).startswith(b'\xff\xfe'))
    manifest=json.loads(archive.read('android-probe-manifest.json').decode('utf-8'))
    declared=manifest.get('files',{})
    checks['packaged_manifest_file_hashes']=(set(declared)==set(archive.files)-{'android-probe-manifest.json'}
        and all(len(archive.read(n))==v['bytes'] and hashlib.sha256(archive.read(n)).hexdigest()==v['sha256']
                for n,v in declared.items()))
    app=json.loads((ROOT/'android/probe/app-config.json').read_text(encoding='utf-8'))
    checks['resource_version_matches_app']=manifest.get('version')==app['versionName'] and manifest.get('versionCode')==app['versionCode']
    if check_receipts:
        content_path=PROJECT/'probe-content-manifest.json'
        checks['packaged_manifest_current']=content_path.exists() and archive.read('android-probe-manifest.json')==content_path.read_bytes()
        from fidelity_workflow import editable_inputs
        path=PROJECT/'host-verified-inputs.json'
        receipt=json.loads(path.read_text(encoding='utf-8')) if path.exists() else {}
        checks['host_verified_inputs_current']=receipt.get('ok') is True and receipt.get('inputs')==editable_inputs()
    return dict(ok=all(checks.values()),checks=checks,failures=failures,script_files=len(scripts),resource_files=len(archive.files),
                resource_version=manifest.get('version'),android_verified=False)

def verify_apk(apk):
    with zipfile.ZipFile(apk) as z:return verify_payload(z.read('assets/data.xp3'))

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser();parser.add_argument('apk',type=Path);parser.add_argument('--expect-stale',action='store_true');args=parser.parse_args()
    report=verify_apk(args.apk)
    if args.expect_stale:
        regression=dict(expected_rejection_passed=not report['ok'],apk=str(args.apk),apk_sha256=hashlib.sha256(args.apk.read_bytes()).hexdigest(),report=report)
        (ROOT/'build/fidelity/stale-payload-regression.json').write_text(json.dumps(regression,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        print(json.dumps(regression,ensure_ascii=False,indent=2));raise SystemExit(0 if regression['expected_rejection_passed'] else 1)
    print(json.dumps(report,ensure_ascii=False,indent=2))
    raise SystemExit(0 if report['ok'] else 1)
