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


def main():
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
    runtime_report=PROJECT.parent/'packaged-host-contract/result.json'
    runtime=json.loads(runtime_report.read_text(encoding='utf-8'))
    if not runtime['ok'] or runtime['apk_sha256']!=report['sha256']:
        raise RuntimeError('Actual APK payload must pass its runtime check')
    input_report=PROJECT.parent/'story-input-contract/result.json'
    story_input=json.loads(input_report.read_text(encoding='utf-8'))
    if not story_input['ok'] or story_input['apk_sha256']!=report['sha256']:
        raise RuntimeError('Actual APK story pointer input must pass before delivery')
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
    shutil.copy2(validation, DELIVERY / "APK-Validation.json")
    shutil.copy2(PROJECT / "build-inputs.json", DELIVERY / "Build-Inputs.json")
    shutil.copy2(PROJECT / "probe-assets.json", DELIVERY / "Probe-Assets.json")
    shutil.copy2(PROJECT / "native-optimization-validation.json", DELIVERY / "Native-Optimization-Validation.json")
    shutil.copy2(PROJECT / "bmp-storage-validation.json", DELIVERY / "BMP-Storage-Validation.json")
    for folder,title in [('reader-settings-contract','Reader-Settings-Validation.json'),('prologue-contract','Prologue-Validation.json')]:
        shutil.copy2(PROJECT.parent/folder/'result.json',DELIVERY/title)
    shutil.copy2(PROJECT.parent/'reader-diagnostics-contract/result.json',DELIVERY/'Reader-Diagnostics-Validation.json')
    shutil.copy2(runtime_report,DELIVERY/'Packaged-Runtime-Validation.json')
    shutil.copy2(input_report,DELIVERY/'Story-Input-Validation.json')
    shutil.copy2(thumbnail_report,DELIVERY/'Save-Thumbnail-Validation.json')
    shutil.copy2(operations_report,DELIVERY/'Save-Operation-Validation.json')
    shutil.copy2(transitions_path,DELIVERY/'UI-Transition-Validation.json')
    shutil.copy2(PROJECT.parent/'ui-transition-contract/negative-result.json',DELIVERY/'Old-Missing-Transition-Rejection.json')
    shutil.copy2(ROOT/'build/fidelity/ui-transition-source.json',DELIVERY/'UI-Transition-Source.json')
    for name,title in [('result.json','Read-Resume-Validation.json'),('legacy-result.json','Legacy-Read-Resume-Validation.json'),('negative-result.json','Old-Read-Rewind-Rejection.json')]:
        shutil.copy2(PROJECT.parent/'read-resume-contract'/name,DELIVERY/title)
    shutil.copy2(PROJECT.parent/'save-operation-contract/negative-result.json',DELIVERY/'Old-Save-Operation-Rejection.json')
    shutil.copy2(ROOT/'build/fidelity/save-operation-source.json',DELIVERY/'Save-Operation-Source.json')
    shutil.copy2(ROOT/'build/fidelity/include-alias-audit.json',DELIVERY/'Include-Alias-Audit.json')
    shutil.copy2(PROJECT.parent/'save-thumbnail-contract/negative-result.json',DELIVERY/'Old-Save-Thumbnail-Rejection.json')
    shutil.copy2(PROJECT.parent/'log-scroll-contract/hidden-negative-result.json',DELIVERY/'Old-Invisible-Thumb-Rejection.json')
    shutil.copy2(PROJECT.parent/'story-input-contract/negative-result.json',DELIVERY/'Old-Story-Input-Rejection.json')
    shutil.copy2(PROJECT.parent/'log-scroll-contract/negative-result.json',DELIVERY/'Old-Log-Scroll-Rejection.json')
    shutil.copy2(PROJECT/'host-verified-inputs.json',DELIVERY/'Host-Verified-Inputs.json')
    shutil.copy2(PROJECT/'probe-content-manifest.json',DELIVERY/'Resource-Content-Manifest.json')
    shutil.copy2(ROOT/'build/fidelity/latest-run.json',DELIVERY/'Workflow-Validation.json')
    shutil.copy2(ROOT/'build/fidelity/stale-payload-regression.json',DELIVERY/'Old-Payload-Rejection.json')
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
    main()
