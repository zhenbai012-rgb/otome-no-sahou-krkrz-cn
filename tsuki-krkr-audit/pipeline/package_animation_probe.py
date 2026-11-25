"""Publish the animation-only candidate after the current actual-APK checks."""
import hashlib,json,shutil,zipfile
from pathlib import Path
from fidelity_workflow import editable_inputs,plan
from verify_packaged_runtime import verify_apk
ROOT=Path(__file__).resolve().parents[1]
ENV=Path('D:/Dev/TsukiAndroid/probe')
MODE='candidate-animation-performance'
DOC='docs/新增动画卡顿与标题循环修复-2026-11-16.md'

def sha(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()

def main(title_controls=False,title_entry=False,story_background=False,save_visual=False,content_batch=False,reported_fixes=False,window_transition=False,portrait=False):
    mode='candidate-title-entry' if title_entry else ('candidate-title-controls' if title_controls else MODE)
    doc='docs/标题入场与30帧修复-2026-11-17.md' if title_entry else ('docs/标题原版控件与帧调度修复-2026-11-17.md' if title_controls else DOC)
    if story_background:mode='candidate-story-background';doc='docs/剧情背景遮挡修复-2026-11-17.md'
    if save_visual:mode='candidate-save-visual';doc='docs/存读档布局与白字修复-2026-11-17.md'
    if content_batch:mode='candidate-content-batch';doc='docs/序章后首批剧情接入-2026-11-17.md'
    if reported_fixes:mode='candidate-reported-fixes';doc='docs/存档闪光与字体修复-2026-11-17.md'
    if window_transition:mode='candidate-window-transition';doc='docs/窗口模式与转场清理修复-2026-11-17.md'
    if portrait:mode='candidate-portrait';doc='docs/窗口头像与姓名样式修复-2026-11-17.md'
    title_controls=title_controls or title_entry
    workflow=json.loads((ROOT/'build/fidelity/latest-run.json').read_text(encoding='utf8'))
    assert workflow['mode']==mode and workflow['host_steps_passed'] and workflow['editable_inputs']==editable_inputs()
    assert [(s['name'],s['exit_code']) for s in workflow['steps']]==[(n,0) for n,_ in plan(mode)]
    report=json.loads((ENV/'apk-validation.json').read_text(encoding='utf8'));apk=Path(report['apk'])
    assert report['ok'] and sha(apk)==report['sha256'] and verify_apk(apk)['ok']
    proofs=['animation-performance-contract','title-contract','story-input-contract','read-resume-contract','ui-transition-contract']
    if story_background:
        proofs=['story-background-contract','story-input-contract','ui-transition-contract']
        background_negative=json.loads((ENV.parent/'story-background-contract/negative-result.json').read_text(encoding='utf8'))
        assert background_negative['expected_rejection_passed'] and background_negative['apk_sha256']!=report['sha256']
    if save_visual:
        proofs=['save-visual-contract','save-thumbnail-contract','save-operation-contract']
        save_negative=json.loads((ENV.parent/'save-visual-contract/negative-result.json').read_text(encoding='utf8'))
        assert save_negative['expected_rejection_passed'] and save_negative['apk_sha256']!=report['sha256']
    if content_batch:proofs=['content-baseline-contract','content-expansion-contract','story-input-contract']
    if reported_fixes:
        proofs=['reported-fixes-contract','save-thumbnail-contract','save-operation-contract','ui-transition-contract','story-input-contract','title-entry-contract']
        negative=json.loads((ENV.parent/'reported-fixes-contract/negative-result.json').read_text(encoding='utf8'))
        assert negative['expected_rejection_passed'] and negative['apk_sha256']!=report['sha256']
    if window_transition:
        proofs=['window-transition-contract','ui-transition-contract','story-input-contract','read-resume-contract']
        negative=json.loads((ENV.parent/'window-transition-contract/negative-result.json').read_text(encoding='utf8'))
        assert negative['expected_rejection_passed'] and negative['apk_sha256']!=report['sha256']
    if portrait:
        proofs=['portrait-contract','ui-transition-contract','story-input-contract','read-resume-contract']
        negative=json.loads((ENV.parent/'portrait-contract/negative-result.json').read_text(encoding='utf8'))
        assert negative['expected_rejection_passed'] and negative['apk_sha256']!=report['sha256']
    if title_controls:
        proofs.extend(['title-control-contract','animation-driver-contract'])
        negative=json.loads((ENV.parent/'title-control-contract/negative-result.json').read_text(encoding='utf8'))
        assert negative['expected_rejection_passed'] and negative['apk_sha256']!=report['sha256']
    if title_entry:proofs.extend(['title-entry-contract','projected-particle-contract'])
    for name in proofs:
        r=json.loads((ENV.parent/name/'result.json').read_text(encoding='utf8'))
        assert r['ok'] and not r.get('staged',False) and r['apk_sha256']==report['sha256'],name
    app=json.loads((ROOT/'android/probe/app-config.json').read_text(encoding='utf8'))
    dest=Path('D:/Game/TsukiOtome_Android_Probe')/app['versionName'];dest.mkdir(exist_ok=True)
    shutil.copy2(apk,dest/apk.name)
    data=ENV/'archive/data.xp3';resources=dest/'TsukiOtome-Probe-Resources.zip'
    with zipfile.ZipFile(resources,'w',zipfile.ZIP_STORED) as z:
        z.writestr('tsuki-package.json',json.dumps(dict(schema=1,game_id='tsukiotome-cn',kind='compatibility-probe',files={'data.xp3':dict(bytes=data.stat().st_size,sha256=sha(data))}),ensure_ascii=False,indent=2))
        z.write(data,'data.xp3')
    with zipfile.ZipFile(resources) as z:assert z.testzip() is None
    shutil.copy2(ROOT/doc,dest/'本轮修复与未完成项.md')
    (dest/'先读我.md').write_text('覆盖安装本目录 '+app['versionName']+' APK，选择“运行内置小样”。只装 APK 即可；已导入旧版资源包的，请改用内置小样，或重新导入本目录资源 ZIP。无需卸载或清除存档。\n\n本轮按原引擎补齐标题淡入和纵深入场，主界面按30帧目标更新，详情见“本轮修复与未完成项.md”。请测试自然开屏、标题停留至少25秒及 Load 进入和读取。电脑专项检查通过不代表 Android 已确认流畅；其他还原缺口沿用 0.1.20 记录。\n',encoding='utf8')
    if story_background:(dest/'先读我.md').write_text('覆盖安装 '+app['versionName']+' APK，选择“运行内置小样”。修复空辅助背景层遮住主背景；已存档可正常读取。无需卸载或清空存档。若继续使用导入资源包，请改为本目录新版资源 ZIP。桌面原静音预览快捷方式同步更新。\n',encoding='utf8')
    if save_visual:(dest/'先读我.md').write_text('覆盖安装 '+app['versionName']+' APK，选择“运行内置小样”。本轮恢复原版存读档页码锚点、空槽原始素材与白色存档信息；已有存档保留。若使用导入资源包，请改用本目录新版资源 ZIP。桌面静音预览快捷方式同步更新，关闭旧预览后重新打开即可。仅相关存读档检查，安卓显示待用户确认。\n',encoding='utf8')
    if content_batch:(dest/'先读我.md').write_text('覆盖安装 '+app['versionName']+' APK，选择“运行内置小样”。在0.1.25基线上增加“那之后的游星”“女装训练的日子”“樱公馆的主人”三节399个阅读单元，序章后按原流程继续。保留原存档；若使用导入资源包，请换用本目录新版资源ZIP。最后一节结束后返回标题，三月后续内容留待下一批。已有画面保持，原先记录的小头像、部分效果等缺口继续追踪；本批通读不等于所有细节已一比一。桌面静音预览同步，关闭旧窗口后从原快捷方式重开。\n',encoding='utf8')
    if reported_fixes:(dest/'先读我.md').write_text('覆盖安装 '+app['versionName']+' APK，选择“运行内置小样”。本轮修复存档返回残框、无字场景缩略图、整屏闪白、可点击跳过的原脚本等待、字体选择和窗口预览；剧情范围沿用0.1.26。保留原存档；旧缩略图已经带字的，需要读入后重新保存一次。若使用导入资源包，请换本目录新版资源ZIP。桌面静音预览同步，关闭旧窗口后从原快捷方式重开。只检查相关部分；手机仍请实际验收。\n',encoding='utf8')
    if window_transition:(dest/'先读我.md').write_text('覆盖安装 '+app['versionName']+' APK，选择“运行内置小样”。恢复原脚本的全屏/窗口切换、默认黄色文本框与独立姓名栏；修复cut未重置动画截图，减少转场逐帧整屏拷贝。保留存档。旧版错误窗口布局的存档会按原阅读单元自动恢复正确框体、姓名和正文，保留剧情进度。若使用外部资源ZIP，请重新导入本目录新版。关闭旧电脑预览，从原桌面快捷方式重开。仅相关静音检查；手机流畅性待实际反馈。测试工作区结束自动移除临时XP3并保留最近两次精简记录，未删除用户存档。\n',encoding='utf8')
    source=dest/('Migration-Source-'+app['versionName']+'.zip')
    if portrait:(dest/'先读我.md').write_text('覆盖安装 '+app['versionName']+' APK，选择“运行内置小样”。按原 Face 模板与自动选图链恢复左侧头像，跟随角色表情、旁白隐藏；姓名使用原 Font[1] 的粉色描边样式。保留存档，旧版窗口档会从已恢复的角色重建头像。若使用外部资源ZIP，请换成本目录新版；电脑静音预览从原桌面快捷方式重开。只检查相关部分，Android16待实测。测试临时XP3结束自动删除，每类只保留最近两次精简记录。\n',encoding='utf8')
    with zipfile.ZipFile(source,'w',zipfile.ZIP_DEFLATED) as z:
        for folder in ['pipeline','krkr/system','android','licenses','workflow']:
            for p in (ROOT/folder).rglob('*'):
                if p.is_file() and '__pycache__' not in p.parts:z.write(p,p.relative_to(ROOT).as_posix())
        from stage_android_probe import CHAPTERS
        for name in CHAPTERS:z.write(ROOT/'krkr'/name,'krkr/'+name)
        if content_batch:
            for name in ['build/fidelity/content-expansion-source.json','build/expansion-events/events.json']:z.write(ROOT/name,name)
        if portrait:z.write(ROOT/'build/face-contract.json','build/face-contract.json')
        for name in ['AGENTS.md','STATE.json',doc,'docs/序章批量接入与未完成项-2026-11-16.md','build/fidelity/abmp-source.json','build/fidelity/title-source.json','build/fidelity/latest-run.json']:
            z.write(ROOT/name,name)
    for name in ['apk-validation.json','build-inputs.json','host-verified-inputs.json','probe-content-manifest.json']:shutil.copy2(ENV/name,dest/name)
    for name in proofs:shutil.copy2(ENV.parent/name/'result.json',dest/(name+'.json'))
    if save_visual:shutil.copy2(ENV.parent/'save-visual-contract/negative-result.json',dest/'Old-Save-Visual-Rejection.json')
    if story_background:shutil.copy2(ENV.parent/'story-background-contract/negative-result.json',dest/'Old-Background-Occlusion-Rejection.json')
    if reported_fixes:shutil.copy2(ENV.parent/'reported-fixes-contract/negative-result.json',dest/'Old-Reported-Defect-Rejection.json')
    if window_transition:shutil.copy2(ENV.parent/'window-transition-contract/negative-result.json',dest/'Old-Window-Defect-Rejection.json')
    if portrait:shutil.copy2(ENV.parent/'portrait-contract/negative-result.json',dest/'Old-Portrait-Defect-Rejection.json')
    if title_controls:shutil.copy2(ENV.parent/'title-control-contract/negative-result.json',dest/'Old-Title-Control-Rejection.json')
    shutil.copy2(ROOT/'build/fidelity/latest-run.json',dest/'Workflow-Validation.json')
    items=[dict(file=p.name,bytes=p.stat().st_size,sha256=sha(p)) for p in [dest/apk.name,resources,source]]
    (dest/'SHA256SUMS.txt').write_text('\n'.join(v['sha256']+'  '+v['file'] for v in items)+'\n',encoding='ascii')
    print(json.dumps(dict(delivery=str(dest),artifacts=items,android_verified=False,pc_chinese_1to1_complete=False),ensure_ascii=False,indent=2))

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser();parser.add_argument('--title-controls',action='store_true');parser.add_argument('--title-entry',action='store_true');parser.add_argument('--story-background',action='store_true');parser.add_argument('--save-visual',action='store_true');parser.add_argument('--content-batch',action='store_true');parser.add_argument('--reported-fixes',action='store_true');parser.add_argument('--window-transition',action='store_true');parser.add_argument('--portrait',action='store_true');args=parser.parse_args();main(args.title_controls,args.title_entry,args.story_background,args.save_visual,args.content_batch,args.reported_fixes,args.window_transition,args.portrait)
