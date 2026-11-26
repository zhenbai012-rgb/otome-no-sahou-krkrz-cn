# 近月少女 KRKR 移植工程（t3code 协同入口）

本目录是《月に寄りそう乙女の作法》（近月少女的礼仪）QLIE → KiriKiri Z / KAG3 → Android 单 APK 的移植工程。
基准是 PC 中文版一比一复刻；交付物是单个 APK（约 4.25 GB，资源内置）。目标设备：小米 14 / 小米平板，Android 16。

## 先读（按顺序）

1. `tsuki-krkr-audit/STATE.json` —— 当前状态与正式入口。
2. `tsuki-krkr-audit/docs/交接-2026-11-26-t3协同.md` —— 本次从 Codex 迁到 t3code 的完整交接、当前唯一待办、GPT/DSH 协同操作手册。
3. `tsuki-krkr-audit/AGENTS.md` —— 项目长期制作与验收约定；其中的技术结论与禁止项优先于本文件。

## 当前主线（2026-11-26）

合页（`motion/シャッター縦`）生产优化。用户最新决定为：

`tsuki-krkr-audit/docs/t3-collab/USER-DECISION-2026-11-26-optimization-sprint.md`

R004/R008/R009已有证据直接采信，不重测旧证据。R011为最后工具轮（90分钟硬限）；下一轮R012起每轮必须有生产diff，不能继续纯日志/纯门禁/纯测量器。GPT已选路线A：接通existing planned生产候选，默认false，用同工作量/同动画时间轨迹A/B验收；未达标留false并当天转B，不反复微调planned。不等待完美分段。

当前任务与运行writer见`tsuki-krkr-audit/docs/t3-collab/state.json`；具体生产任务见`R014-task-dsh-2026-11-26.md`。R013手机回传定位到共同startup未定义日志开关异常，先修实际生产启动链；不作为planned算法淘汰证据。固定执行规程继续作为正确性/计时方法参考，其§7“下一轮仅修测量器”是已完成的历史范围，不再阻止用户已授权的生产实验。

## 工作根

- 代码与文档：`D:\Projects\tsuki-otome`（git 分支 `tsuki-otome`；交接检查点 `0b4d640`）
- 构建/契约产物：`D:\Dev\TsukiAndroid`（非 git；t3 已作为该项目的额外工作目录挂载）

## 协同协议（GPT 与 DSH 直接协作，不由用户转述）

- 角色：**GPT（Codex）= 写任务书 / 复核 / 验收**；**DSH = 实现 / 测试 / 写报告**。
- 交接一律落盘，不靠聊天转述：任务书写 `docs/…-dsh-YYYY-MM-DD.md`，报告写 `docs/…-YYYY-MM-DD.md`。报告必须含：改了哪些文件、证据的绝对路径、未完成项、下一步。
- t3 内直接调用：`delegate_task`（派子线程执行并回收结果）、`t3_thread_start/send/read/wait`、同一线程内切换提供方（provider handoff，自动带上下文）。参数示例见交接文档第 7 节。
- 用户只做产品决策与真机验收；不要让用户复制粘贴任务书或报告。

## 硬性约束（违反即视为失败）

- 不得为通过而改动画时长、画质、分辨率、花瓣数或原参数。
- 主机测试静音；临时目录有界（仅保留最近两次受控目录）；不得删除用户存档或正式交付。
- 只跑与改动相关的检查，不做全量回归；未重测的项目不得写成通过。
- 静态标签齐全、能运行、主机通过，都不等于还原或真机通过；真机结论只能由用户确认。
- 卡点按 `~/.dsh/AGENTS.md` 规则提交可转交报告，不无限重试。
