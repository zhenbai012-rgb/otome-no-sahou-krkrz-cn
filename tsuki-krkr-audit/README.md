> 2026-11-23：0.2.0 接入全部 280 份原脚本、41882 阅读单元，交付独立 APK + 一次导入资源包。范围、验收证据与边界见 [全剧情候选](docs/全剧情接入候选-2026-11-23.md)。交付后由当前助手给 dsh 制作清单，再验收；仅检查修改相关部分，测试静音。最新正式交付以 STATE.json 为准。

> 2026-11-17：0.1.22从本游戏原引擎控制函数核对回跳参数、花瓣公共参数和子循环，并修正绘制调度。16项相关步骤通过，Android流畅度待验。详见 [本轮记录](docs/标题原版控件与帧调度修复-2026-11-17.md)。

> 2026-11-16：0.1.21修复标题按钮反复入场，优化开屏、标题及读档重复绘制，仅跑相关检查。Android流畅度待验。详见 [本轮记录](docs/新增动画卡顿与标题循环修复-2026-11-16.md)。

> 2026-11-16：0.1.19接入AVG/AVG2两份共用收尾脚本，对应376处源调用；按原顺序处理隐藏/复位/音乐淡出，并保留catch捕获供下一次转场使用。仅做相关检查，完整收尾动画及后续章节仍未完成。详见 [本轮记录](docs/共用收尾脚本接入-2026-11-16.md)。

> 2026-11-14：0.1.14候选修复读档正文回开头，按原main_save/main_load分别记住存读页码；增加实际消息像素、延迟执行、下一点击、重启和0.1.13旧档兼容检查。详见 [本轮记录](docs/读档正文与页码修复-2026-11-14.md)。

# 月に寄りそう乙女の作法 → KiriKiri 移植工程

把 QLIE 引擎的《近月少女的礼仪》转换到 KiriKiri Z（KAG3）运行。

2026-11-12 用户确认：以 **PC 中文版一比一完整复刻**为标准，交付独立安卓 APK 加可首次导入的资源包；先做 Android 16 真机小样。具体要求与验收范围见 [目标与安卓小样验收](docs/目标与安卓小样验收.md)。

> ## 接手请先读本轮记录与 STATE.json
>
> 最新状态以 `STATE.json` 的 entry_point 和根目录 `AGENTS.md` 为准。旧 HANDOFF/交接说明只作历史记录，其中“能跑”“已 1:1”等旧结论须重新验收。
>
> 先读 `STATE.json`，按本次修改选择相关工作流；不默认运行全量检查，测试静音。
>
> 下一项是通用原动画播放器、立绘差分与对象状态、设置页其余原处理器。静态无缺失标签不能证明实现完整。

## 目录

```
docs/            评估与素材报告
  KRKR移植评估.md    引擎格式、指令集规模、难度分层
  素材清单.md        16 个封包的内容分布、立绘命名规则与验证
pipeline/        转换流水线（全部可重跑）
  run_unpack.sh      msg_tool 批量解包
  convert_b.py       .b 容器 → 图片
  fix_missing_b.py   .b 定点补转
  convert_bmp.py     BMP → PNG
  dedup_scenario.py  剧情脚本去重（多包版本合并）
  build_assets.py    建立素材索引 asset_index.json
  build_flowmap.py   从 root*.s 生成章节流程表
  qlie_expr.py       QLIE 表达式 → TJS 表达式
  convert_s3.py      .s → .ks 主转换器
  make_stubs.py      为缺失目标生成占位文件
  validate_tags.py   标签实现完整性校验
  check_jumps.py     跳转目标存在性校验
  stage_run.py       装配可运行环境到 runtime/run
extracted/       16 个封包的解包产物（4.5 GB）
scenario_merged/ 去重后的 280 个剧情脚本
krkr/            转换产物（工程源）
  scenario/         280 个 .ks
  system/           qlie_init.ks（TJS 变量层）、macros.ks（语义宏）
runtime/         实际运行环境
  engine/           krkrz 1.4.0r2
  kag3/             KAG3 模板
  run/              装配好的可执行目录（含资源联接）
tools/           解包工具（msg-tool）
logs/            解包日志
archive/         早期 Winlator 阶段的文件（存档，不再使用）
```

## 重跑顺序

```bash
python pipeline/build_assets.py      # 素材索引
python pipeline/build_flowmap.py     # 章节流程表
python pipeline/dedup_scenario.py    # 剧本去重 → scenario_merged/
python pipeline/convert_s3.py        # 转换 → krkr/scenario/
python pipeline/make_stubs.py        # 补占位文件
python pipeline/validate_tags.py     # 校验标签
python pipeline/check_jumps.py       # 校验跳转
python pipeline/stage_run.py         # 装配到 runtime/run
```

## 运行（界面已还原）

```bash
python pipeline/run_game.py       # 自动把窗口撑到原版 1280x720 并启动
```

界面、中文与立绘效果见 `docs/界面效果图.png`。中文来源见 `docs/中文文本问题.md`，
本轮 bug 修复与开头验证见 `docs/开头修复与验证.md`。
深度验证：`python pipeline/deep_test.py --click 110`（异常 0 / PASS）。
界面按 `imoscripter_template_message.txt` 的模板双模式还原，见 `docs/界面还原.md`。
默认使用**简体中文**剧本；`QLIE_SRC=scenario_merged python pipeline/convert_s3.py` 可切回日文。

## 运行

```bash
cd runtime/run && ./tvpwin32.exe
```

资源通过目录联接（junction）指向 `extracted/`，不占额外空间。

## 当前状态

转换侧静态校验全绿：883 处跳转 0 缺失、55 种标签 0 缺口、0 未映射指令。
实机运行已启动到 KAG 3.32 / Kirikiri 1.4.0.8，正在逐个修运行时问题。
