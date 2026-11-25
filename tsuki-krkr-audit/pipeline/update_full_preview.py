"""Fixed desktop preview: shared main media archive + silent script patch."""
import argparse,hashlib,json,os,re,shutil,subprocess
from pathlib import Path
from full_payload import ROOT,verify_archive,packaged_host
from xp3_reader import XP3Reader
from host_process import write_silent_xp3
from portable_scripts import encode_unicode_scripts
ENV=Path('D:/Dev/TsukiAndroid');DEST=ENV/'preview/current'
def main():
    p=argparse.ArgumentParser();p.add_argument('--integrated',action='store_true');args=p.parse_args()
    if args.integrated:
        from verify_integrated_host import host
        from full_payload import collect,shared_assets
        validation=json.loads((ROOT/'build/integrated-acceptance/apk-validation.json').read_text(encoding='utf8'));assert validation['ok']
        files=host();media,_=shared_assets(collect());receipt=dict(ok=True,version='0.3.0-integrated',assets_archive=str(media))
    else:
        receipt=json.loads((ROOT/'build/full-content/package.json').read_text(encoding='utf8'));assert receipt['ok'];files=packaged_host()
    files['AfterInit.tjs']=('kag.caption="近月少女的礼仪 '+receipt['version']+' 全剧情预览（静音）";kag.innerWidth=1280;kag.innerHeight=720;kag.visible=true;').encode('utf8');encode_unicode_scripts(files)
    DEST.mkdir(exist_ok=True)
    for p in [ROOT/'runtime/run/tvpwin32.exe',*(ROOT/'runtime/run/plugin').rglob('*')]:
        if not p.is_file():continue
        target=DEST/'Tsuki-Preview.exe' if p.name=='tvpwin32.exe' else DEST/'plugin'/p.relative_to(ROOT/'runtime/run/plugin')
        target.parent.mkdir(parents=True,exist_ok=True)
        if not target.exists() or p.read_bytes()!=target.read_bytes():shutil.copy2(p,target)
    active=subprocess.check_output(['powershell.exe','-NoProfile','-Command',"@(Get-Process 'Tsuki-Preview' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq 'D:\\Dev\\TsukiAndroid\\preview\\current\\Tsuki-Preview.exe' }).Count"],text=True).strip()!='0'
    pending=active
    write_silent_xp3(DEST/'patch.pending.xp3',files)
    if not active:
        try:os.replace(DEST/'patch.pending.xp3',DEST/'patch.xp3')
        except PermissionError:pending=True
    linked=DEST/'data.pending.xp3'
    if linked.exists():linked.unlink()
    os.link(receipt['assets_archive'],linked)
    if (DEST/'data.xp3').exists() and os.path.samefile(linked,DEST/'data.xp3'):linked.unlink()
    if not active:
        try:
            if linked.exists():os.replace(linked,DEST/'data.xp3')
        except PermissionError:pending=True
    launcher=ENV/'preview/Launch-Preview.ps1';text=launcher.read_text(encoding='utf-8-sig')
    if '$taskPatchPending' not in text:
        text=text.replace("$taskActive = Join-Path $taskPreviewRoot 'data.xp3'","$taskActive = Join-Path $taskPreviewRoot 'data.xp3'\n$taskPatchPending = Join-Path $taskPreviewRoot 'patch.pending.xp3'")
        text=text.replace('if (Test-Path -LiteralPath $taskPending) {','if ((Test-Path -LiteralPath $taskPending) -or (Test-Path -LiteralPath $taskPatchPending)) {')
        text=text.replace('        Move-Item -LiteralPath $taskPending -Destination $taskActive -Force','        if (Test-Path -LiteralPath $taskPending) { Move-Item -LiteralPath $taskPending -Destination $taskActive -Force }\n        if (Test-Path -LiteralPath $taskPatchPending) { Move-Item -LiteralPath $taskPatchPending -Destination (Join-Path $taskPreviewRoot \'patch.xp3\') -Force }')
        launcher.write_text(text,encoding='utf-8-sig')
    info=dict(version=receipt['version'],scope='all 280 original scenarios / 41882 reading units',host_mixer_muted=True,android_emulator=False,existing_current_saves_preserved=True,reuses_fixed_directory=True,shared_media_hardlink=True,pending_until_current_preview_closes=pending)
    (DEST/('preview-update.json' if pending else 'preview-info.json')).write_text(json.dumps(info,ensure_ascii=False,indent=2),encoding='utf8');print(json.dumps(info,ensure_ascii=False,indent=2))
if __name__=='__main__':main()
