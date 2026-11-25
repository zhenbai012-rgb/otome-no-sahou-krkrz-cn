"""Publish only a successfully verified APK and its optional test resource pack."""
import hashlib
import json
from pathlib import Path
import shutil
import zipfile

ROOT = Path(__file__).resolve().parents[1]
PROJECT = Path(r"D:\Dev\TsukiAndroid\probe")
DELIVERY = Path(r"D:\Game\TsukiOtome_Android_Probe")


def sha(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def main(related=False,menu_style=False,secondary_bg=False,cleanup=False):
    focused=menu_style or secondary_bg or cleanup
    global DELIVERY
    config = json.loads((PROJECT / "app-config.json").read_text(encoding="utf-8"))
    if config["versionCode"] > 1:
        DELIVERY = DELIVERY / config["versionName"]
    validation = PROJECT / "apk-validation.json"
    report = json.loads(validation.read_text(encoding="utf-8"))
    if not report.get("ok"):
        raise RuntimeError("APK verification must pass before publishing")
    apk = Path(report["apk"])
    if sha(apk) != report["sha256"]:
        raise RuntimeError("APK changed after verification")
    from verify_packaged_runtime import verify_apk
    if not verify_apk(apk)['ok']:
        raise RuntimeError('Actual packaged scripts or verified inputs are stale')
    if related or focused:
        from fidelity_workflow import plan,editable_inputs
        workflow=json.loads((ROOT/'build/fidelity/latest-run.json').read_text(encoding='utf-8'))
        mode='candidate-cleanup' if cleanup else ('candidate-secondary-bg' if secondary_bg else ('candidate-menu-style' if menu_style else 'candidate-related'))
        if (workflow.get('mode')!=mode or not workflow.get('host_steps_passed') or
            workflow.get('editable_inputs')!=editable_inputs() or
            [(s['name'],s['exit_code']) for s in workflow['steps']]!=[(n,0) for n,_ in plan(mode)]):
            raise RuntimeError('Current related-change workflow must pass before publishing')
    if cleanup:
        cleanup_report=PROJECT.parent/'cleanup-contract/result.json'
        cleanup_result=json.loads(cleanup_report.read_text(encoding='utf-8'))
        if not cleanup_result['ok'] or cleanup_result['staged'] or cleanup_result['apk_sha256']!=report['sha256']:
            raise RuntimeError('Actual APK original cleanup programs must pass')
        transitions_path=PROJECT.parent/'ui-transition-contract/result.json'
        transitions=json.loads(transitions_path.read_text(encoding='utf-8'))
        if not transitions['ok'] or transitions['staged'] or transitions['apk_sha256']!=report['sha256']:
            raise RuntimeError('Affected actual APK scene transitions must pass')
    elif secondary_bg:
        secondary_report=PROJECT.parent/'secondary-anchor-contract/result.json'
        secondary=json.loads(secondary_report.read_text(encoding='utf-8'))
        if not secondary['ok'] or secondary['source_sha256']!=sha(ROOT/'krkr/system/qlie_effects.ks'):
            raise RuntimeError('Current secondary background source anchor check must pass')
    elif menu_style:
        menu_report=PROJECT.parent/'menu-style-contract/result.json'
        menu=json.loads(menu_report.read_text(encoding='utf-8'))
        if not menu['ok'] or menu['staged'] or menu['apk_sha256']!=report['sha256']:
            raise RuntimeError('Actual APK menu style and native tab state pixels must pass')
        menu_negative=PROJECT.parent/'menu-style-contract/negative-result.json'
        if not json.loads(menu_negative.read_text(encoding='utf-8'))['expected_rejection_passed']:
            raise RuntimeError('Old menu style/tab clipping must be rejected')
    else:
        if not related:
            runtime_report=PROJECT.parent/'packaged-host-contract/result.json'
            runtime=json.loads(runtime_report.read_text(encoding='utf-8'))
            if not runtime['ok'] or runtime['apk_sha256']!=report['sha256']:
                raise RuntimeError('Actual APK payload must pass its runtime check')
        input_report=PROJECT.parent/'story-input-contract/result.json'
        story_input=json.loads(input_report.read_text(encoding='utf-8'))
        if not story_input['ok'] or story_input['apk_sha256']!=report['sha256']:
            raise RuntimeError('Actual APK story pointer input must pass before delivery')
        if not related:
            thumbnail_report=PROJECT.parent/'save-thumbnail-contract/result.json'
            thumbnail=json.loads(thumbnail_report.read_text(encoding='utf-8'))
            if not thumbnail['ok'] or thumbnail['apk_sha256']!=report['sha256']:
                raise RuntimeError('Actual save thumbnails and restart check must pass before delivery')
            operations_report=PROJECT.parent/'save-operation-contract/result.json'
            operations=json.loads(operations_report.read_text(encoding='utf-8'))
            if not operations['ok'] or operations['staged'] or operations['apk_sha256']!=report['sha256']:
                raise RuntimeError('Actual APK save/copy/delete/confirmation must pass before delivery')
        for name in ('result.json','legacy-result.json'):
            resume=json.loads((PROJECT.parent/'read-resume-contract'/name).read_text(encoding='utf-8'))
            if not resume['ok'] or resume['staged'] or resume['apk_sha256']!=report['sha256']:
                raise RuntimeError('Actual APK visible text, delayed resume, next click and old save must pass')
        transitions_path=PROJECT.parent/'ui-transition-contract/result.json'
        transitions=json.loads(transitions_path.read_text(encoding='utf-8'))
        if not transitions['ok'] or transitions['staged'] or transitions['apk_sha256']!=report['sha256']:
            raise RuntimeError('Actual APK original transitions, native hits, waits and intermediate pixels must pass')
        scene_negative=PROJECT.parent/'ui-transition-contract/scene-negative-result.json'
        if not json.loads(scene_negative.read_text(encoding='utf-8'))['expected_rejection_passed']:
            raise RuntimeError('Old scene message-box regression must be rejected')
    DELIVERY.mkdir(parents=True, exist_ok=True)
    shutil.copy2(apk, DELIVERY / apk.name)
    resources = PROJECT / "archive/data.xp3"
    manifest = {"schema": 1, "game_id": "tsukiotome-cn", "kind": "compatibility-probe",
                "files": {"data.xp3": {"bytes": resources.stat().st_size, "sha256": sha(resources)}}}
    package = DELIVERY / "TsukiOtome-Probe-Resources.zip"
    with zipfile.ZipFile(package, "w", zipfile.ZIP_STORED) as z:
        z.writestr("tsuki-package.json", json.dumps(manifest, ensure_ascii=False, indent=2))
        z.write(resources, "data.xp3")
    with zipfile.ZipFile(package) as z:
        if z.testzip() is not None:
            raise RuntimeError("Resource ZIP CRC check failed")
    shutil.copy2(ROOT / "android/probe/真机测试说明.md", DELIVERY / "先读我-真机测试说明.md")
    if cleanup:
        proofs=[(validation,'APK-Validation.json'),(PROJECT/'build-inputs.json','Build-Inputs.json'),
            (PROJECT/'probe-assets.json','Probe-Assets.json'),(cleanup_report,'Cleanup-Validation.json'),
            (transitions_path,'Affected-Transitions-Validation.json'),
            (ROOT/'build/fidelity/cleanup-source.json','Cleanup-Source.json'),
            (ROOT/'build/fidelity/include-alias-audit.json','Include-Alias-Audit.json'),
            (PROJECT/'host-verified-inputs.json','Host-Verified-Inputs.json'),
            (PROJECT/'probe-content-manifest.json','Resource-Content-Manifest.json'),
            (ROOT/'build/fidelity/latest-run.json','Workflow-Validation.json')]
    elif secondary_bg:
        proofs=[(validation,'APK-Validation.json'),(PROJECT/'build-inputs.json','Build-Inputs.json'),
            (PROJECT/'probe-assets.json','Probe-Assets.json'),(secondary_report,'Secondary-Anchor-Validation.json'),
            (PROJECT/'host-verified-inputs.json','Host-Verified-Inputs.json'),
            (PROJECT/'probe-content-manifest.json','Resource-Content-Manifest.json'),
            (ROOT/'build/fidelity/latest-run.json','Workflow-Validation.json')]
    elif menu_style:
        proofs=[(validation,'APK-Validation.json'),(PROJECT/'build-inputs.json','Build-Inputs.json'),
            (PROJECT/'probe-assets.json','Probe-Assets.json'),(menu_report,'Menu-Style-Validation.json'),
            (menu_negative,'Old-Menu-Style-Rejection.json'),(ROOT/'build/reader-contract.json','Menu-Text-Source.json'),
            (ROOT/'build/source-config/runtime-report.json','Config-Source.json'),
            (PROJECT/'host-verified-inputs.json','Host-Verified-Inputs.json'),
            (PROJECT/'probe-content-manifest.json','Resource-Content-Manifest.json'),
            (ROOT/'build/fidelity/latest-run.json','Workflow-Validation.json')]
    else:
        proofs=[(validation,'APK-Validation.json'),(PROJECT/'build-inputs.json','Build-Inputs.json'),
            (PROJECT/'probe-assets.json','Probe-Assets.json'),(input_report,'Story-Input-Validation.json'),
            (transitions_path,'UI-Transition-Validation.json'),(scene_negative,'Old-Scene-Regression-Rejection.json'),
            (ROOT/'build/fidelity/ui-transition-source.json','UI-Transition-Source.json'),
            (PROJECT.parent/'read-resume-contract/result.json','Read-Resume-Validation.json'),
            (PROJECT.parent/'read-resume-contract/legacy-result.json','Legacy-Read-Resume-Validation.json'),
            (PROJECT/'host-verified-inputs.json','Host-Verified-Inputs.json'),
            (PROJECT/'probe-content-manifest.json','Resource-Content-Manifest.json'),
            (ROOT/'build/fidelity/latest-run.json','Workflow-Validation.json')]
    if not related and not focused:
        proofs.extend([(PROJECT/'native-optimization-validation.json','Native-Optimization-Validation.json'),
            (PROJECT/'bmp-storage-validation.json','BMP-Storage-Validation.json'),
            (PROJECT.parent/'reader-settings-contract/result.json','Reader-Settings-Validation.json'),
            (PROJECT.parent/'prologue-contract/result.json','Prologue-Validation.json'),
            (PROJECT.parent/'reader-diagnostics-contract/result.json','Reader-Diagnostics-Validation.json'),
            (runtime_report,'Packaged-Runtime-Validation.json'),(thumbnail_report,'Save-Thumbnail-Validation.json'),
            (operations_report,'Save-Operation-Validation.json'),
            (PROJECT.parent/'ui-transition-contract/negative-result.json','Old-Missing-Transition-Rejection.json'),
            (PROJECT.parent/'read-resume-contract/negative-result.json','Old-Read-Rewind-Rejection.json'),
            (PROJECT.parent/'save-operation-contract/negative-result.json','Old-Save-Operation-Rejection.json'),
            (ROOT/'build/fidelity/save-operation-source.json','Save-Operation-Source.json'),
            (ROOT/'build/fidelity/include-alias-audit.json','Include-Alias-Audit.json'),
            (PROJECT.parent/'save-thumbnail-contract/negative-result.json','Old-Save-Thumbnail-Rejection.json'),
            (PROJECT.parent/'log-scroll-contract/hidden-negative-result.json','Old-Invisible-Thumb-Rejection.json'),
            (PROJECT.parent/'story-input-contract/negative-result.json','Old-Story-Input-Rejection.json'),
            (PROJECT.parent/'log-scroll-contract/negative-result.json','Old-Log-Scroll-Rejection.json'),
            (ROOT/'build/fidelity/stale-payload-regression.json','Old-Payload-Rejection.json')])
    for source,name in proofs:shutil.copy2(source,DELIVERY/name)
    # Include the covered build-time parser source and all port changes needed
    # to review the format work; original game assets are not in this source ZIP.
    source_zip=DELIVERY/('Migration-Source-'+config['versionName']+'.zip')
    state=json.loads((ROOT/'STATE.json').read_text(encoding='utf-8'))
    release_notes=ROOT/state['entry_point']
    with zipfile.ZipFile(source_zip,'w',zipfile.ZIP_DEFLATED) as z:
        for folder in ('pipeline','krkr/system','android','licenses','workflow'):
            for p in (ROOT/folder).rglob('*'):
                if p.is_file() and '__pycache__' not in p.parts:
                    z.write(p,p.relative_to(ROOT).as_posix())
        for name in ('AGENTS.md','README.md','STATE.json','docs/目标与安卓小样验收.md',
                     'docs/本轮源数据修复-2026-11-13.md','docs/原始数据复刻审计-2026-11-13.md',
                     'build/qlie-effect-assets.json','build/source-config/runtime-report.json','build/actor-contract.json','build/scene-contract.json','build/reader-contract.json'):
            z.write(ROOT/name,name)
        z.write(release_notes,release_notes.relative_to(ROOT).as_posix())
        z.write(ROOT/'build/fidelity/ui-transition-source.json','build/fidelity/ui-transition-source.json')
        if cleanup:z.write(ROOT/'build/fidelity/cleanup-source.json','build/fidelity/cleanup-source.json')
        for p in (ROOT/'build/prologue-events').glob('*'):
            if p.is_file():z.write(p,p.relative_to(ROOT).as_posix())
    shutil.copy2(release_notes,DELIVERY/'本轮修复与未完成项.md')
    for name in ('事件索引.md','未完成调用.md','events.json'):
        shutil.copy2(ROOT/'build/prologue-events'/name,DELIVERY/name)
    artifacts = [{"file": p.name, "bytes": p.stat().st_size, "sha256": sha(p)}
                 for p in (DELIVERY / apk.name, package, source_zip)]
    (DELIVERY / "SHA256SUMS.txt").write_text("\n".join(f'{p["sha256"]}  {p["file"]}' for p in artifacts) + "\n", encoding="ascii")
    print(json.dumps({"delivery": str(DELIVERY), "artifacts": artifacts,
                      "android_device_verified": False}, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    import argparse
    parser=argparse.ArgumentParser();parser.add_argument("--related",action="store_true");parser.add_argument("--menu-style",action="store_true");parser.add_argument("--secondary-bg",action="store_true");parser.add_argument("--cleanup",action="store_true")
    args=parser.parse_args();main(args.related,args.menu_style,args.secondary_bg,args.cleanup)
