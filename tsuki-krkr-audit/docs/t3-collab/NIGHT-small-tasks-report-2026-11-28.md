# 本夜小任务收口：单节点 GPU 数据链已验证，标题加速未完成

日期2026-11-28，北京时间05时后完成S17独立复核。本文件取代旧 `NIGHT-report-2026-11-28.md` 作为**当前夜间状态**；旧文件保留R022整任务失败事实，不能据旧文件撤销随后用户的小任务授权。

## 当前成果与实际限制

S01–S17按一个具体缺口一项实施、GPT读真实diff与原始数据复核，复用同一DSH上下文。已有限验证真实标题叶登记、一个真实投影花瓣的GPU两三角光栅、实际CPU Alpha表、普通Alpha/完整RGBA Copy/Fill、负pitch源上传、共用FrameAssembler、根操作观察契约与单目标账本消费。S17将登记的CPU节点身份连接到原纹理GPU raw-copy；GPT独立重编运行，完整小画布四通道相等，中间无回读，补验实际snapshot所有权/清除。

这些是实现链条的局部成果，**标题樱花和合页卡顿尚未解决**。当前CPU仍执行节点光栅与合成，GPU默认false；真实根账本仍incomplete，没有可信窗口target，观察模式继续CPU呈现。没有整标题GPU完整RGBA、当前native真实窗口回调、Android GLES、故障整帧回退、CPU skip或手机帧时间/温控/内存收益结论。桌面WGL结果不能外推手机。

本夜没有GPU可玩APK、没有安装步骤，也没有改写正式媒体/存档/交付。既有v35仍是语音/60Hz上限候选，实际手机60FPS未证明；最终独立完整单APK目标不变。

## 本轮复核与源码身份

S17 DSH实现 `aa2219bce44550bdd767e1bacaace84797434cdb`、报告 `1648b4e1da0c3e07d8f6a1d1f843816a55222b7e`，独立裁决见 `R022-S17-review-2026-11-28.md`。父线程契约小修以精确补丁保存，native dirty不整树提交，不覆盖用户既有改动。当前源与实验库指纹见 `NIGHT-small-tasks-native-manifest-2026-11-28.json`。

当前增量实验 `libkrkrz.so` SHA256 `81ba905c2e8ac5152bdc3e14a369648ec289090a0abd5259d1ba6b062646d25e`，只是编译链接通过，**不得当作已验收CPU运行库打包**。v35正式CPU库仍为 `e024ffef40de9d5590863aee0b28f73d68f49ca47db9425653b3381cb0f73999`。

复算与原始证据：`R022-S17-review-recompute.py`、`R022-S17-review-evidence.json`、`R022-S17-gpt-build.json`，目录 `D:/Projects/tsuki-otome/.local/r022s17-gpt-review/`。只验证相关改动，未重跑旧62/71帧/12pass，不clean/全量native，不复制整包。

## 下一具体问题

实际标题叶先挂在owner.root（ltBinder）再挂kag.fore.base，捕获却限primary窗口根。**真实原始花瓣到达捕获点还是先被CPU中间层合成，尚未证明。** 这是下一项要先确认并修正的入口/归属问题；不继续盲补另一种混合核，不将源码默认target类型当运行时事实。

已写 `R022-S18-task-dsh-2026-11-28.md`：用真实两pose核对父链和提交边界，在现有20参native登记中补安全的目的Layer/归属关联；不扩全层树FBO/窗口模型。任务只是预备，**尚未派发、无taskId、无writer**。恢复时先读state、检查旧任务，再由GPT复用原DSH线程发新taskId，不需用户转述或重复授权。

## 为什么现在收口

用户确认的小任务规则保留了本夜会话预算边界；S17复核跨过05:00新派截止，现保存后在06:00前结束本夜，不赶派S18。此为夜间时间安排，不恢复已取消的30分钟/错误次数停工，也不以本次保存要求用户重新授权。原01:00自动任务保持disabled，无定时重启。

T3原实施线程S01–S17已完成，provider deepseek-harness/acpRegistry，请求模型 `["qw","deepseek-v4.1-flash-1017"]`，executed backing unknown。当前无活动实施任务；下一项继续同线程，不能创建第二writer。

## 工作树保留说明

主仓库旧S12契约测试有一行未提交的fill_color设置，已识别并原样保留，本次未纳入提交；不得凭名称或mtime推断其作者。历史未跟踪工作目录及native既有dirty同样保留。恢复要从实际diff和本次manifest核对，不能reset/stash或整树add-A。
