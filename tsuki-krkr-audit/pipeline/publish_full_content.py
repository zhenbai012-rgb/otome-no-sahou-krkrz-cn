"""Publish an already verified APK + resource ZIP and bounded source/evidence."""
import hashlib,json,math,shutil,zipfile
from pathlib import Path
from full_payload import ROOT
from stage_full_content import DEST,PROJECT

def sha(p):
    with Path(p).open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()

def main():
    validation=json.loads((PROJECT/'apk-validation.json').read_text(encoding='utf8'))
    package=json.loads((ROOT/'build/full-content/package.json').read_text(encoding='utf8'))
    host=json.loads(Path('D:/Dev/TsukiAndroid/full-resume-contract/packaged-result.json').read_text(encoding='utf8'))
    assert validation['ok'] and host['ok'] and host['from_actual_delivered_patch']
    assert validation['packaged_runtime']['bundle_sha256']==package['bundle_sha256']
    DEST.mkdir(parents=True,exist_ok=True)
    apk=DEST/'TsukiOtome-Android-0.2.0.apk';shutil.copy2(validation['apk'],apk);assert sha(apk)==validation['sha256']
    note=ROOT/'docs/全剧情接入候选-2026-11-23.md';shutil.copy2(note,DEST/'本版内容与验收边界.md')
    lifecycle=ROOT/'docs/跨章节人物状态泄漏修复-2026-11-23.md';shutil.copy2(lifecycle,DEST/'跨章节人物状态泄漏修复.md')
    shutil.copy2(ROOT/'docs/后续dsh制作与验收清单.md',DEST/'后续dsh制作与验收清单.md')
    bundle=Path(package['bundle']);free=math.ceil((bundle.stat().st_size+package['resource_bytes']+package['assets']['bytes']+512*1024*1024)/(1024**3))
    (DEST/'安装说明.txt').write_text(
        '近月少女的礼仪 0.2.0 全剧情接入候选\n\n'
        '1. 覆盖安装 TsukiOtome-Android-0.2.0.apk，无需卸载旧版。\n'
        '2. 把同目录 TsukiOtome-Resources-0.2.0.zip 复制到手机，保留 ZIP 不解压。\n'
        '3. 打开游戏，选择“导入资源包”，选中这个 ZIP，等待验证和导入完成。\n'
        '4. 点击“开始游戏”。以后无需联网、无需再次导入，也无需外置播放器。\n\n'
        f'首次导入建议手机预留约 {free} GB；导入成功后可删除手机上的 ZIP。\n'
        '应用用户存档保留；不要为更新而卸载应用。旧存档没有的缩略图不能补造。\n'
        '电脑继续用桌面“近月少女的礼仪-移植预览（静音）”快捷方式；若有旧窗口，请先关闭后重开。\n\n'
        '本版接入本篇、个人线结局、后日谈与愚人节的全部 280 份原脚本，共 41882 阅读单元。\n'
        '已做新增章节入口、原分支、片尾与相关存读检查；未逐句人工通读，Android 16 真机结果待反馈。\n'
        '完整 1:1 演出验收及具体待办见本版内容与验收边界.md。\n'
        '交付后由当前助手出任务清单，dsh 制作，再由当前助手验收。\n',encoding='utf-8-sig')
    proofs=DEST/'验收记录';proofs.mkdir(exist_ok=True)
    for source,name in ((PROJECT/'apk-validation.json','APK.json'),(ROOT/'build/full-content/resource-validation.json','资源包.json'),(ROOT/'build/full-content/verified-inputs.json','本轮相关检查.json'),(ROOT/'build/full-content/compile.json','全章节编译与缺失语音.json'),(Path('D:/Dev/TsukiAndroid/full-resume-contract/packaged-result.json'),'实际包读档检查.json')):
        shutil.copy2(source,proofs/name)
    source_zip=DEST/'Migration-Source-0.2.0.zip'
    state=json.loads((ROOT/'STATE.json').read_text(encoding='utf8'))
    state['status']='full_content_candidate_delivered_device_pending'
    state['headline']='0.2.0接入全部280份原脚本、41882阅读单元；新增章节入口、原分支、片尾、OP及相关读档检查通过，Android16待实测'
    state['entry_point']='docs/全剧情接入候选-2026-11-23.md'
    state['first_command']='py -3.14 -X utf8 pipeline/full_content_workflow.py --help'
    state['runtime_command']='powershell.exe -NoProfile -ExecutionPolicy Bypass -File D:/Dev/TsukiAndroid/preview/Launch-Preview.ps1'
    state['android_probe'].update(phase='full_content_candidate',version='0.2.0-full-content',apk=str(apk),apk_sha256=validation['sha256'],apk_bytes=apk.stat().st_size,scope='all 280 original scenarios; android/probe/content-scope.json',device_issue='0.2.0全剧情候选待Android16手动验收；当前电脑相关检查不代表真机或全部演出1:1已通过',device_verified=False,pc_chinese_1to1_verified=False)
    state['full_content_work'].update(status='candidate_delivered',version='0.2.0-full-content',no_final_package_published=False,directory=str(DEST),resource_bundle=str(bundle),native_new_entries=263,host_audio_muted=True,verified_inputs='build/full-content/verified-inputs.json',package_validation=str(PROJECT/'apk-validation.json'),device_verified=False,complete_visual_fidelity_verified=False)
    state['in_progress']='本次候选已交付；后续由当前助手出有原作依据、具体做法和验收条件的清单，dsh制作后由当前助手验收'
    state['next_tasks']=['按docs/后续dsh制作与验收清单.md选择一项，先给dsh具体制作清单，再验收其交付','先处理Android16用户的具体反馈，仅检查涉及修改和调用方']
    state['full_content_delivery']=dict(apk=str(apk),resources=str(bundle),source=str(source_zip),host_runtime_verified=True,actual_packaged_read_verified=True,android_device_verified=False)
    state_raw=json.dumps(state,ensure_ascii=False,indent=2)+'\n'
    with zipfile.ZipFile(source_zip,'w',zipfile.ZIP_DEFLATED) as archive:
        for folder in ('pipeline','krkr/system','android','licenses','workflow'):
            for p in (ROOT/folder).rglob('*'):
                if p.is_file() and '__pycache__' not in p.parts:archive.write(p,p.relative_to(ROOT).as_posix())
        for p in (ROOT/'AGENTS.md',ROOT/'README.md',note,lifecycle,ROOT/'docs/后续dsh制作与验收清单.md'):
            archive.write(p,p.relative_to(ROOT).as_posix())
        archive.writestr('STATE.json',state_raw)
        for p in (ROOT/'build/full-content').glob('*.json'):
            archive.write(p,p.relative_to(ROOT).as_posix())
    files=[apk,bundle,source_zip]
    assert bundle.stat().st_size==package['bundle_bytes']
    # The immutable ZIP was just streamed and hashed by the package validator;
    # reuse that verified digest instead of rereading another six GB.
    artifacts=[dict(file=p.name,bytes=p.stat().st_size,sha256=package['bundle_sha256'] if p==bundle else sha(p)) for p in files]
    (DEST/'SHA256SUMS.txt').write_text('\n'.join(x['sha256']+'  '+x['file'] for x in artifacts)+'\n',encoding='ascii')
    result=dict(ok=True,version='0.2.0-full-content',directory=str(DEST),artifacts=artifacts,scenarios=280,reading_units=41882,android_device_verified=False,complete_visual_fidelity_verified=False)
    (DEST/'Delivery.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    (ROOT/'build/full-content/delivery.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf8')
    (ROOT/'STATE.json').write_text(state_raw,encoding='utf8')
    print(json.dumps(result,ensure_ascii=False,indent=2))

if __name__=='__main__':main()
