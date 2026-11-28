# 近月少女 KRKR 移植工程（T3 协同入口）

本项目为《月に寄りそう乙女の作法》QLIE → KRKRZ/KAG3 → Android 移植。正式目标是 PC 中文版一比一复刻、资源内置的独立单 APK（约4.25GB），设备为小米14/小米平板 Android16。

## 恢复与权威入口

按序读：
1. `tsuki-krkr-audit/STATE.json` 与 `docs/t3-collab/state.json`：实际当前任务、writer/task/thread、候选身份和复核裁决。
2. `tsuki-krkr-audit/docs/交接-2026-11-26-t3协同.md`：协同协议；其中历史当前待办以新state覆盖。
3. `tsuki-krkr-audit/AGENTS.md`：长期制作约定。
4. state指向的最新task/report/review，不假定旧聊天存在。

完整历史原样归档于 `tsuki-krkr-audit/docs/t3-collab/AGENTS-history-before-entry-compaction-2026-11-28.md`，历史停止/截止安排不能覆盖最新用户授权。

## 当前产品主线

标题樱花优先，接通真实GPU路径和可玩候选后直接省掉被替代的CPU工作，再复用到合页。本游戏不转Kirikiroid2；旧planned微调、R015尺寸复用、R019预取及GPU回读atlas路线不恢复。

S28E incomplete: dormant replay helper only, not connected or pixel verified. GPT corrected raw/source dimensions, Copy/Blt semantics and bounds; S28E1 now explicitly connects trusted failed Finish via current-generation RootReplayFrame to existing ReplayTarget upload and runs small RGBA tests. Code38 unchanged; CPU eager remains, no Android/performance proof. See state/task/review.

用户最新决定：
- `docs/t3-collab/USER-DECISION-2026-11-28-product-first.md`：成品优先，验证并入实现，复用证据，减少GPT往返；非阻断角落记known limitation。
- `docs/t3-collab/USER-DECISION-2026-11-27-small-tasks.md`：取消旧30分钟/重复错误次数自动停工，改为定位具体缺口后持续推进；旧夜间截止/固定轮数不再自动停工。
- 默认关闭未验收GPU；完整RGBA/事件目标不变，不因赶工默认开启或发已知近似画面。
- 明确保留CPU的affine叶可作为CPU fallback常规上传，必须单独计数；已登记projected必须原纹理payload，不得上传CPU结果冒充GPU光栅。不恢复GPU→CPU回写桥接。
- CPU工作仍保留/重复计算时不得声称已提速。候选升级包依赖既有v34 media，不等于最终独立完整APK。

## 实施与验收边界

- GPT负责任务、独立复核和下一步；DSH唯一实现者。T3直接协作，不由用户转述，不递归互派，不并行工程writer。
- 复用state中的同一deepseek-harness/acpRegistry实施线程，requested `["qw","deepseek-v4.1-flash-1017"]`；executed backing未证明则unknown。延续用新taskId、同thread、freshContext=false。
- 每项先落盘任务再派发，回传后读实际diff与必要原始数据；小复核问题直接修，避免纯工具/门禁轮。给完整可运行目标，相关必要检查并入一次回传。
- 恢复先核旧任务，运行中遵循T3 next/完成事件，不轮询或重复派发。writer以state实际回执为准。
- 不改原画质、素材、分辨率、动画时长/参数、数量、随机表、UV/混合/层序/事件。主机结果不等于真机；真实设备结论由用户确认。
- 主机引擎静音；只跑相关必要检查，不重跑旧62/71帧或Windows12pass/全量回归。未测项诚实记录，不拿标签/能运行/包能装冒充优化通过。
- 复用同一媒体，候选仅增量脚本/必要库；不复制4.25GB，不clean/全量native重建，不随便重配CMake。公共配置/正式交付/用户存档不动。
- native多仓有既有dirty，禁止reset/stash/覆盖，不add-A；只显式提交本项文件。native精确补丁/manifest留主仓审查，不提交别人的工作。
- 临时大文件仅最近两次受控目录；删除前核绝对路径/marker/清单，不清未知目录、存档或正式APK。
- 工作根：`D:/Projects/tsuki-otome`；构建根：`D:/Dev/TsukiAndroid`。独立Git仓分别处理。
