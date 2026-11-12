# 交接说明 —— 从这里接手

> 本文自包含。**不需要读之前的对话**就能继续做。
> 目标：把 QLIE 引擎的《月に寄りそう乙女の作法》中文版完整移植到 KiriKiri Z（KAG3）。
> 当前：中文文本、原版界面、逐句分页、特效系统、系统按钮条、存档界面均已完成；
> **存档面板有一个未解决的回归**，见 `docs/暂停点待办.md`（接手第一件事）。

## 0. 先做这一件事

```bash
cd C:\Users\27828\Desktop\woork\tsuki-krkr-audit
python pipeline/smoke_test.py
```

`smoke_test.py` 会自动装配、清日志、跑 25 秒引擎、解码 UTF-16 控制台日志，
输出「异常数 / 最后执行到的标签 / 是否推进到正文」的结构化结果。
**先跑它确认基线，再动任何代码。** 若它报异常，先修异常，不要加新功能。

## 1. 目录

| 路径 | 内容 |
| --- | --- |
| `pipeline/` | 全部可重跑脚本（见第 2 节顺序） |
| `docs/` | `KRKR移植评估.md`（格式分析）、`素材清单.md`（素材分布）、`界面还原.md`（界面）、`存档读档界面.md`（存档界面实现）、`暂停点待办.md`（**当前状态与阻塞**） |
| `scenario_cn/` | **默认的中文剧本**（从 `woork/dialogue_extract/chinese-texts.json` 导出，UTF-8） |
| `scenario_merged/` | 日文原版 280 个剧本（Shift-JIS），备用源 |
| `krkr/scenario/` | 转换产出的 280 个 `.ks` |
| `krkr/system/` | `qlie_init.ks`（TJS 变量层）、`macros.ks`（15 个语义宏） |
| `extracted/` | 16 个封包解包产物，4.5 GB（**git 忽略，本机保留**） |
| `runtime/` | krkrz 引擎 + KAG3 模板 + 装配好的 `run/`（**git 忽略**） |
| `archive/` | 早期 Winlator 阶段文件，与本路线无关 |
| `logs/` | 解包/截图日志 |
| `STATE.json` | 机器可读的当前状态 |

`runtime/` 若丢失，用 `pipeline/fetch_runtime.py` 重新下载装配。
`extracted/` 若丢失，用 `pipeline/run_unpack.sh` 从 `D:\Game\近月少女的礼仪\近月少女的礼仪\` 重新解包
（工具在 `tools/msg-tool/msg_tool.exe`，密钥 `DLL/key.fkey`）。

## 2. 完整流水线

```bash
python pipeline/export_cn_scenario.py # 导出中文剧本 -> scenario_cn/（源在 woork/dialogue_extract/）
python pipeline/build_assets.py      # 素材索引 -> asset_index.json
python pipeline/build_flowmap.py     # 章节流程表 -> flowmap.json
python pipeline/dedup_scenario.py    # 多包剧本去重 -> scenario_merged/
python pipeline/convert_s3.py        # .s -> .ks 主转换 -> krkr/scenario/
python pipeline/make_stubs.py        # 补缺失目标的占位 .ks
python pipeline/validate_tags.py     # 标签实现完整性
python pipeline/check_jumps.py       # 跳转目标存在性
python pipeline/stage_run.py         # 装配到 runtime/run（含资源联接、层数配置、清日志）
python pipeline/smoke_test.py        # 浅层实机自检（启动 25s）
python pipeline/deep_test.py --click 110   # 深度翻页验证（翻页才触发的异常）
```

静态校验基线（改动后不应退化）：

- 883 处跳转，目标文件 0 缺失、目标标签 0 缺失
- 55 种标签全有宏或内置实现，0 悬空
- 未映射指令 0
- 立绘资源缺失 65（中文版，源包本就缺朝日少数表情，非缺陷）
- **默认源是中文 `scenario_cn/`；`QLIE_SRC=scenario_merged` 可切回日文原版**
- 中文来源与误码还原见 `docs/中文文本问题.md`

## 3. 已经做完的（不要重做）

1. 16 个 QLIE 封包全解出，0 错误，4.5 GB / 37,106 文件
2. 素材转换：`.b` 容器 259/261 转出图片、722 个 BMP 转 PNG（省 1.1 GB）、383 张重复图去重
3. 剧本去重：1,254 → 280 个唯一路径；确认 **data11 是带语音调用的完整版**
4. 章节流程表：从 `root*.s` 提 265 个条目，**0 冲突**
5. 完整变量层：QLIE 表达式 → TJS（`qlie_expr.py`），287 声明 / 371 赋值 / 270 列表追加
6. 动态跳转：522 处原本失效，现 500 处静态解析 + 280 处 `@@TOP→*MAIN`
7. 选项系统：19 组选项 + 38 个处理器，跳 `select.ks` / `selectafter.ks` 对应标签
8. 资源路径转换期解析，命中率 99.4%
9. 实机启动 krkrz 1.4.0r2 + KAG 3.32，窗口创建、推进到正文

## 4. 全部踩过的坑（**最重要，别再踩**）

| # | 现象 | 根因 | 修法 |
| --- | --- | --- | --- |
| 1 | `Q.__list = ""` 异常 | TJS2 函数体内裸标识符先按 `this` 解析；`Q.init()` 的 this 是 Q，写成 `Q.Q.x` → void | 把表当第一个参数传入：`Q.declare(Q, ...)`，函数体内只用参数名 |
| 2 | `未找到 Member "_list"` | TJS2 字典字面量键必须是字符串 | `%[ "_list" => "" ]` |
| 3 | `[call]` 后流程卡死 | 系统脚本只有 `[iscript]`，缺 `[return]` | 每个系统 `.ks` 末尾补 `[return]` |
| 4 | `未找到 Member "parseInt"` | TJS2 无 `parseInt`，正则支持也不同 | 改用 `indexOf` / `substring` / `charAt` |
| 5 | `未知字符：'@'` | `@include()` 是旧 TJS 语法，TJS2 不支持 | 流程表已在转换期静态解析，运行期不加载，去掉 |
| 6 | `タグ/マクロ "bg" は存在しません` | **KAG3 没有 `[bg]` / `[bgm]` / `[se]` / `[name]` / `[ld]` / `[endruby]`** | 用 `[image layer=0 page=back]`、`[playbgm]`、`[playse]`、`[layopt]`、`[/ruby]` |
| 7 | `[image ... visible=false]` 崩溃 | KAG3 的 image 即使隐藏也要求 `storage` | 隐藏改用 `[layopt layer=N page=... visible=false]` |
| 8 | `layopt` 报「不能将 (void) 转换为 Object」 | 默认只有 3 个 character layer，11–13 号层不存在 | `Config.tjs` 设 `numCharacterLayers = 16`、`numMessageLayers = 4` |
| 9 | **窗口「未応答」白屏** | 全局替换把 `playse` 宏的函数体也替换成 `[playse]`，**宏自调无限递归** | `macros.ks` 只定义 KAG3 不存在的标签，绝不遮蔽原生标签 |
| 10 | `効果音 se038.ogg が見つかりません` | 资源目录联接在重建环境时丢失 | `stage_run.py` 负责创建 junction；改动后确认 `data/data5/効果音` 可读 |
| 11 | 改了代码但运行效果不变 | `stage_run.py` 用 `rmtree(run/)`，遇到 junction 抛异常被吞，装配静默中止，一直跑旧剧本 | 改为增量刷新 + `copytree(dirs_exist_ok=True)` |
| 12 | `タグ/マクロ "qlie" は存在しません` | 重写 macros.ks 时漏了 `qlie` 占位宏 | 已补回，现共 15 个宏 |
| 13 | `未支持的 Wave 文件格式 xxx.ogg` | KAG3 默认只支持 WAV | 入口加 `[loadplugin module="wuvorbis.dll"]`（插件目录里有） |
| 14 | 被旧错误误导 | `savedata/krkr.console.log` 是**累积 UTF-16-LE** | 每次装配清空；解码必须用 `utf-16-le`，不是 cp932 |

KAG3 完整标签表在 `MainWindow.tjs` 里用 `^\t(\w+)\s*:\s*function\(elm\)` 提取，共 137 个。
**新增任何标签前先查这张表**，不要凭 KAG3EX 或其他引擎的经验猜。

## 5. 界面与特效（已完成，2026-11-12）

界面按 `extracted/data12/avg2/imoscripter_template_message.txt` 的两种模式还原，
详见 `docs/界面还原.md`：

| 模式 | 模板定义 | 实现 |
| --- | --- | --- |
| 全屏 | `$full01=mode:stack / WindowFrame_Full / textarea 920:1000` | `msgfull.png`，文字从顶部叠加、`[l]` 不清屏；3 个剧本 |
| 窗口 | `$window01=mode:cls / WindowFrame_Window / textarea 920:300` | `msgwindow.png`（300×50 九宫格拉伸成 1280×300）；逐句 `[cm]` |

- 9 个系统按钮合成进框体图（消息层覆盖图形层，贴在 character layer 会被盖住）
- 名字按 QLIE `【角色ID＠显示名】` 语法只显示 `＠` 后的显示名
- 窗口固定样式，客户区严格 1280×720

特效系统详见 `docs/特效系统.md`：`effect/ef01/ef02/textani` 已按原版 motion 名
分类，转换期直出 KAG3 原生标签（震动 525 / 闪白 134 / 清层 374 处）。

## 6. 其他未完成项（按实测数量）

| 项 | 数量 | 说明 |
| --- | --- | --- |
| `camera` 镜头推拉 | 92 | 空宏；旧文档写 319 有误 |
| `\scp` 台词列表/系统操作 | 353 | 其中 270 次是 `\scp,__SSText \i` 台词列表，不是存档槽位；剧情推进不依赖 |
| `qjump` 真动态跳转 | 17 | 目标由运行期变量决定 |
| 系统按钮点击功能 | 9 | 按钮已合成进框体图，尚未绑定存档/读档/设置等动作 |
| 立绘资源缺失 | 165 | 源包缺差分，已做同角色模糊回退 392 处 |
| 语音缺失 | 60 / 27580 | 源包缺，保护生效不中断 |

验证命令：`python pipeline/deep_test.py --click 200`（552 行日志 / 异常 0 / PASS）、
`python pipeline/smoke_test.py`、`validate_tags.py`、`check_jumps.py`。

## 7. 硬性约束

- **绝不在 `macros.ks` 里定义与 KAG3 原生同名的宏**（会无限递归，窗口未响应）
- **不要用** `[bg]`、`[bgm]`、`[se]`、`[name]`、`[ld]`、`[endruby]`、`@include`
- 剧本源文件是 **Shift-JIS (`cp932`)**，产物 `.ks` 是 **UTF-8**
- `console.log` 是 **UTF-16-LE** 且累积，判断前先清空
- 资源通过 **目录联接** 挂载，不占空间；`extracted/` 和 `runtime/` 都不进 git
- 每次改完转换器要重跑 `stage_run.py`，否则引擎跑的是旧剧本

## 8. 判断成功的标准

```bash
python pipeline/smoke_test.py
```

输出 `exceptions: 0` 且 `reached_text: true` = 基线正常。
界面是否像原版**只能肉眼看**——游戏窗口在另一个会话，`PIL.ImageGrab` 抓到的是桌面，
无法从工具侧截图验证，需要用户在自己桌面双击 `runtime/run/tvpwin32.exe` 确认。
