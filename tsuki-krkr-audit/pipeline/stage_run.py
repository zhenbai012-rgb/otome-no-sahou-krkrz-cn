import os, shutil, sys, json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RT = ROOT / "runtime"
RUN = RT / "run"
KRK = RT / "krkrz_20171225"
KAG = RT / "kag3src" / "kag3-master" / "data"
PROJ = ROOT / "krkr"


STALE = RUN / "_stale"


def retire(path):
    """保留一份可替换的装配备份，不累积每次运行的大目录。

    仅清理已验证位于 _stale 内的 previous；目录联接只移除联接本身。
    原始解包数据、历史目录、用户存档均不在清理范围。
    """
    if not os.path.lexists(str(path)):
        return True
    STALE.mkdir(parents=True, exist_ok=True)
    previous=STALE/(path.name+'_previous')
    if os.path.lexists(previous):
        # One reusable staging backup. Never traverse directory junctions into
        # extracted source resources, nor touch historical unmarked folders.
        absolute=Path(os.path.abspath(previous))
        if absolute.parent!=STALE.resolve():raise RuntimeError('Staging backup escaped _stale')
        if previous.is_junction() or previous.is_symlink():
            if previous.is_symlink():previous.unlink()
            else:os.rmdir(previous)
        else:
            if not previous.resolve().is_relative_to(STALE.resolve()):raise RuntimeError('Resolved staging backup escaped _stale')
            shutil.rmtree(previous)
    try:
        os.rename(str(path), str(previous))
        return True
    except OSError as e:
        # 引擎仍在运行（--no-wait）时目录被占用：不删除，
        # 交给后面的 copytree(dirs_exist_ok=True) 直接覆盖，装配不静默中止。
        print("  [warn] 无法让位 %s（%s），改为直接覆盖" % (path.name, e))
        return False


def main():
    from build_qlie_raster import build
    build()
    # 不整目录删除：run/data 下有指向 extracted 的目录联接，删不掉会静默中止
    if RUN.exists():
        for junk in ("data/scenario",):
            t = RUN / junk
            if t.exists():
                retire(t)
    RUN.mkdir(parents=True, exist_ok=True)
    data = RUN / "data"
    data.mkdir(parents=True, exist_ok=True)

    # 1) 引擎与插件
    for f in ("tvpwin32.exe", "krkrdebg.exe"):
        src = KRK / f
        if src.exists():
            shutil.copy2(src, RUN / f)
    for d in ("plugin",):
        if (KRK / d).is_dir():
            shutil.copytree(KRK / d, RUN / d, dirs_exist_ok=True)

    # 2) KAG3 运行时
    for item in KAG.iterdir():
        if item.name in ("scenario",):
            continue
        target = data / item.name
        if item.is_dir():
            shutil.copytree(item, target, dirs_exist_ok=True)
        else:
            shutil.copy2(item, target)

    # 3) 入口 first.ks 由第 5 步统一生成，无需存档 KAG3 模板
    scen = data / "scenario"
    scen.mkdir(exist_ok=True)

    # 4) 我们的剧本树 + 运行时
    for src_dir in (PROJ / "scenario",):
        for item in src_dir.iterdir():
            dst = scen / item.name
            if item.is_dir():
                if dst.exists():
                    retire(dst)
                shutil.copytree(item, dst, dirs_exist_ok=True)
            else:
                shutil.copy2(item, dst)

    for f in ("qlie_media.ks", "qlie_routes.ks", "qlie_faces.ks", "qlie_init.ks", "macros.ks", "qlie_images.ks", "qlie_actors.ks", "qlie_effects.ks", "qlie_reader.ks", "qlie_save_state.ks", "qlie_transitions.ks", "qlie_choice.ks", "qlie_scene_menu.ks", "qlie_cleanup.ks", "qlie_abmp.ks", "qlie_runtime_config.ks", "qlie_sysvoice.ks", "qlie_title.ks", "qlie_audio.ks", "qlie_system.ks"):
        src = PROJ / "system" / f
        if src.exists():
            shutil.copy2(src, data / "system" / f)

    # 5) 入口
    entry = "\n".join([
        "; TsukiOtome 移植工程入口（原版 UI 皮肤）",
        '[loadplugin module="wuvorbis.dll"]',
        '[title name="月に寄りそう乙女の作法"]',
        '[call storage="system/qlie_init.ks"]',
        '[call storage="system/macros.ks"]',
        '[call storage="system/qlie_abmp.ks"]',
        '[call storage="system/qlie_runtime_config.ks"]',
        '[call storage="system/qlie_sysvoice.ks"]',
        '[call storage="system/qlie_images.ks"]',
        '[call storage="system/qlie_actors.ks"]',
        '[call storage="system/qlie_effects.ks"]',
        '[call storage="scenario/ui_init.ks"]',
        '[call storage="system/sysbuttons.ks"]',
        '[call storage="system/qlie_reader.ks"]',
        '[call storage="system/qlie_faces.ks"]',
        '[call storage="system/qlie_choice.ks"]',
        '[call storage="system/qlie_scene_menu.ks"]',
        '[call storage="system/saveload.ks"]',
        '[call storage="system/config.ks"]',
        '[call storage="system/qlie_transitions.ks"]',
        '[call storage="system/qlie_cleanup.ks"]',
        '[call storage="system/qlie_audio.ks"]',
        '[call storage="system/qlie_title.ks"]',
        '[call storage="system/qlie_routes.ks"]',
        '[call storage="system/qlie_media.ks"]',
        '[call storage="system/qlie_system.ks"]',
        '[if exp="global.QSystem.resumePending()"]',
        '[eval exp="global.QSystem.resumeArrange()"]',
        '[s]',
        '[endif]',
        "[if exp=\"typeof global.TsukiAcceptanceActive=='undefined' || !global.TsukiAcceptanceActive\"]",
        '[deffont face=&global.CFG.fontFace() size=24 color=0xffffff bold=false]',
        "[if exp=\"typeof global.TsukiSkipTitle=='undefined' || !global.TsukiSkipTitle\"]",
        '[eval exp="global.QTitle.open(true)"]',
        '[s]',
        '[endif]',
        '[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]',
        '[else]',
        '; R013 acceptance run: modules are loaded, hand control to the fixture.',
        '[eval exp="global.TsukiAcceptanceReady=true"]',
        '[s]',
        '[endif]',
        "",
    ])
    (scen / "first.ks").write_text(entry, encoding="utf-8")

    # KAG3 默认层数太少（character 3 / message 2），立绘要 1~10、bg02~04 用 11~13
    cfg = data / "system" / "Config.tjs"
    if cfg.exists():
        t = cfg.read_text(encoding="utf-8")
        t = t.replace(";numCharacterLayers = 3;", "numCharacterLayers = 16;")
        t = t.replace(";numMessageLayers = 2;", "numMessageLayers = 4;")
        if "numCharacterLayers = 16;" not in t:
            t += "\nnumCharacterLayers = 16;\nnumMessageLayers = 4;\n"
        cfg.write_text(t, encoding="utf-8")
        print("Config.tjs: numCharacterLayers=16, numMessageLayers=4")

    # 清掉上一次的累积控制台日志，避免旧错误干扰判断
    # 用目录联接把解包资源挂到 data/ 下（不占空间）。
    # 必须在装配里做：否则每次重建环境后资源路径全部失效。
    import subprocess
    for d in ("data1", "data2", "data3", "data5", "data7", "data9", "data10",
              "data11", "data12", "data13", "data14", "data15"):
        link = data / d
        target = ROOT / "extracted" / d
        if link.resolve()==target.resolve():
            continue
        if os.path.lexists(link):
            if not link.resolve().is_relative_to(ROOT.resolve()):
                raise RuntimeError('Resource staging path escaped workspace: '+str(link))
            if not retire(link):raise RuntimeError('Cannot retire copied resource tree: '+str(link))
        if target.is_dir():
            subprocess.run(["cmd", "/c", "mklink", "/J", str(link), str(target)],
                           capture_output=True)
            if link.is_dir():
                print("  linked", d)

    # DPNG 转换后的标准 PNG 副本
    link = data / "dpng_fixed"
    if os.path.lexists(link) and link.resolve()!=(ROOT/"dpng_fixed").resolve():
        if not link.resolve().is_relative_to(ROOT.resolve()):raise RuntimeError('DPNG staging path escaped workspace')
        if not retire(link):raise RuntimeError('Cannot retire copied DPNG tree')
    if not link.exists() and (ROOT / "dpng_fixed").is_dir():
        subprocess.run(["cmd", "/c", "mklink", "/J", str(link),
                        str(ROOT / "dpng_fixed")], capture_output=True)
        if link.is_dir():
            print("  linked dpng_fixed")

    cl = RUN / "savedata" / "krkr.console.log"
    if cl.exists():
        cl.unlink()
    # 生成原版 UI 皮肤资源并改写 KAG3 Config.tjs（必须在拷贝模板之后）
    sys.path.insert(0, str(ROOT / "pipeline"))
    import build_ui_assets, apply_ui_skin
    build_ui_assets.main()
    import build_qlie_effect_assets
    build_qlie_effect_assets.build()
    import actor_contract
    actor_contract.build()
    import scene_contract
    scene_contract.build()
    import face_contract
    face_contract.build()
    import route_contract
    route_contract.build()
    import media_contract
    media_contract.build()
    import abmp_contract
    abmp_contract.build()
    if json.loads((ROOT/'android/probe/content-scope.json').read_text(encoding='utf8')).get('kind')=='full-content':
        import filter_contract
        filter_contract.build()
    import title_contract
    title_contract.build()
    import cleanup_contract
    cleanup_contract.build()
    import build_reader_runtime
    build_reader_runtime.build()
    import transition_contract
    transition_contract.build()
    apply_ui_skin.apply()
    print("UI 皮肤已应用")

    print("装配完成:", RUN)
    for p in sorted(RUN.iterdir()):
        print("  ", p.name)
    print("data/:", sorted(x.name for x in data.iterdir())[:12])


if __name__ == "__main__":
    main()
