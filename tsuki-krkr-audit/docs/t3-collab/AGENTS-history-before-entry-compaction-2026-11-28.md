# 近月少女 KRKR 移植工程（t3code 协同入口）

本目录是《月に寄りそう乙女の作法》（近月少女的礼仪）QLIE → KiriKiri Z / KAG3 → Android 单 APK 的移植工程。
基准是 PC 中文版一比一复刻；交付物是单个 APK（约 4.25 GB，资源内置）。目标设备：小米 14 / 小米平板，Android 16。

## 先读（按顺序）

1. `tsuki-krkr-audit/STATE.json` —— 当前状态与正式入口。
2. `tsuki-krkr-audit/docs/交接-2026-11-26-t3协同.md` —— 本次从 Codex 迁到 t3code 的完整交接、当前唯一待办、GPT/DSH 协同操作手册。
3. `tsuki-krkr-audit/AGENTS.md` —— 项目长期制作与验收约定；其中的技术结论与禁止项优先于本文件。

## 当前主线（2026-11-26）

**S28A挂接源码修后接受/候选未完成：GPT修window与bitmap误比、每条Draw洗掉失败、exposed坐标、Abort disarm；窄真实方法体/增量编译通过，当前实验库3aba079c…。公共probe配置已精确恢复原hash。S28B改用隔离Java/资源+预编译native升级流程，不修无关CMake/json；code37，独立标题GPU开关默认关。明确CPU affine fallback可常规上传但不计GPU raster，projected必须原纹理payload。仍需真正省CPU后才称提速。writer以state为准，同DSH上下文；权威S28A-review/精确patch、S28B-task。以下历史。**

**用户最新要求成品优先、减少验证往返：S28只交分支报告无生产修改，不算完成；GPT已指定S28A实际Draw入口RAII/opaque无cache无transition重叠路径、exposed相交拒绝和alias回调拒绝，再接安全GPU呈现/可玩升级准备。验证并入实现，复用已有证据，非阻断角落known limitation；CPU保留阶段不宣称提速，GPU默认false。writer以state为准，同DSH上下文。权威product-first决定、S28-review及S28A-task。以下历史。**

**R022-S27仅闭合形状/摘取Finish有限接受：GPT补90条带完整RGBA，修私有面未初始化/忽略消费结果/首次GL状态恢复/失败旧描述，并恢复真实Draw未证明保护。原DSH未挂未知路径拒绝就去incomplete，不接受真实窗口完成。S28只接真实primary Draw进入/完成/拒绝的当代证据并绑定Finish，不能只交helper。writer以state为准，同DSH上下文；GPU false/CPU继续，无Android/性能/APK。权威S27-review/GPT patch/evidence/build、S28-task。以下历史。**

**R022-S26普通RootBlt→Opaque有限接受：GPT重编完整小图RGBA/AA回归/坏末段GPU前拒绝/实际中间GL IO零通过，无生产复核补丁。S27转真实primary完整帧路径闭合并接真实Finish的共享GPU消费，只收明确覆盖初始化完整的不透明窗口路径，未知保留CPU；不发布GPU/不skipCPU，禁止盲清incomplete。writer以state为准，同DSH上下文；GPU false，无Android/性能/APK。权威S26-review/evidence、S27-task，继续可感知进展优先级。以下历史。**

**最新优先级：用户要求尽早形成可感知改善，现有实现不停止。后续优先将已验收模块接入真实标题GPU帧并形成可试玩候选，再复用到合页；只派直接阻挡该链路的小项，暂缓通用扩展/辅助工具。默认false、完整RGBA/事件、原画质时长等标准不变。权威 `tsuki-krkr-audit/docs/t3-collab/USER-DECISION-2026-11-28-perceptible-progress.md`；不取消或替换当前writer，以state为准。**

**R022-S25修后有限接受：GPT定位TJS函数typeof实际为Object，修仿射入口错误function守卫/严格码2/非2失败CPU继续；真实9000ms已实际7 affine+73 projected登记，旧1/0/异常完整CPU帧相同。非native运行/无性能。S26只将普通RootBlt type2→明确target1/opa255接既有S19 bmAlpha，不新shader/不接Finish/不清incomplete/不skipCPU。writer以state为准，同DSH上下文；GPU false/CPU继续，无Android/性能/APK。权威S25-review/GPT patch/evidence、S26-task。以下历史。**

**R022-S24可信条带单批消费有限接受：GPT重编完整小图RGBA相同，补真实draw前缀后GL故障、共享Present不发布、重建恢复及中间GL IO零。未接真实Finish/窗口/coverage。复核发现旧仿射登记返回1会触发TJS跳CPU，与当前CPU pass-through矛盾；S25优先改record-only入口并验真实9000ms混合叶CPU不变，不扩GPU算法。writer以state为准，同DSH上下文；GPU false/incomplete/CPU继续，无Android/性能/APK。权威S24-review/evidence、S25-task。以下历史。**

**R022-S23注册表/plan修后有限接受：GPT修重复Build旧count累加、Registry type拒绝和Push失败标记，容量统一128，摘取实际Begin/End体以替代成员验证90条带/失败回栈，非native窗口。S24只将可信有序条带映射成一次全批预检GPU操作，验证末段坏项零draw与执行失败失效/恢复；不接真实Finish/present/不清incomplete/不skipCPU。writer以state为准，同DSH上下文；GPU false/CPU继续，无Android/性能/APK。权威S23-review/GPT fix/build、S24-task。以下历史。**

**R022-S22单segment映射修后有限接受：GPT补完整target logical描述比对/拒绝seq0，重编WGL小图RGBA相同，原账本选定字段/引用数不变、实际中间GL IO零。S23只在真实Begin/End保留可信条带注册表并按原账本顺序做结构分组，不能从首record猜segment，不执行GPU整帧/窗口present。writer以state为准，同DSH上下文；GPU false/CPU继续/incomplete，无当前native/Android/性能/APK。权威S22-review/GPT patch/build、S23-task。以下历史。**

**R022-S21条带绑定修后有限接受：GPT补严格平移等式/current generation/正尺寸与target核对、完整logical段快照、绑定失败mark incomplete，执行共用tracker和实际local RAII片段，非完整primary Draw。S22只将显式可信单segment账本映射到GPU logical面，用同buffer两条带小图验证；不猜窗口target、不改真实Finish/不清incomplete/不skipCPU。writer以state为准，同DSH上下文。GPU false/CPU继续，无当前native/Android/性能/APK；权威S21-review/GPT fix/build与S22-task。以下历史。**

**R022-S20单投影RootBlt修后有限接受：GPT补候选先过滤再读raw指针、finite源rect、实际payload provider和外部owner释放后消费，完整小图RGBA/无中间回读通过；纠正原patch累计S18块，使用corrected-incremental。S21只在实际primary opaque Draw拿到bitmap后绑定条带target/buffer clip/logical region，解决同DrawBuffer复用不同origin，暂不消费整窗口、不清incomplete/不skipCPU。writer以state为准，同DSH上下文。GPU false/CPU继续，无当前native/Android/性能/APK；权威S20-review/GPT fix/build、S21-task。以下历史。**

**R022-S19修后有限接受：DSH oracle/shader误用alpha0/255 copy捷径，GPT查当前ARM copy_func无捷径，删新分支端点并以真实C模板补验，完整小图RGBA/AA回归/无中间回读通过，非ARM执行。S20只连接单个登记投影RootBlt(type2/target1/opa255)→原纹理GPU raw→修正bmAlpha；不搬捕获点、不清incomplete/不skipCPU/不窗口。writer/taskId以state为准，同DSH上下文。GPU false，无整标题/Android/性能/APK。权威S19-review/GPT patch/build与S20-task。下列为历史推进记录。**

**R022-S18独立复核只接受Layer结构快照：type/absolute不是唯一identity；撤回“非primary叶故根不可达”推断，实际binder透传同bmp，GPT补查真实host fore.base==primary/type1。S18累计patch夹S14，使用corrected-incremental。下一S19只补普通ltAlpha→明确ltOpaque/opa255的真实bmAlpha GPU原语，不搬入口、不扩投影RootBlt/窗口模型；writer/taskId以state为准，同DSH上下文。GPU false、CPU继续、无当前native/Android/性能/APK。权威S18-review及S19-task。下列夜间/早间段为历史记录。**

**2026-11-28早恢复：用户问“为什么不继续了”，GPT说明夜间收口原因后恢复小任务推进；旧夜间窗口已结束，不重复作为本次停止条件。已核原DSH上下文17项全结束、无writer/active run，S17生产指纹未变。当前S18只核真实标题提交边界并安全绑定登记目的Layer归属，复用同一deepseek-harness线程，以state实际taskId/writer为准。GPU false、CPU呈现、不扩整标题/窗口模型、不打包。权威 `tsuki-krkr-audit/docs/t3-collab/RESUME-2026-11-28-S18.md`、S18-task与state；原定时仍关闭。**

**2026-11-28本夜已收口：R022-S17单投影节点RootCopy→原纹理GPU消费有限接受；GPT补旧payload清除、当前代际/节点/原snapshot核对和候选裸指针保护，独立完整小图RGBA/无中间回读/所有权释放通过。真实标题叶能否到达primary-only捕获点仍未证明，根账本incomplete、CPU呈现、GPU false，无整标题/Android/性能/APK。已过05:00新派截止，06:00前保存状态；当前无writer，S18只准备未派发，原定时保持关闭。权威 `tsuki-krkr-audit/docs/t3-collab/NIGHT-small-tasks-report-2026-11-28.md`、`R022-S17-review-2026-11-28.md`、`R022-S18-task-dsh-2026-11-28.md` 及state。下次恢复先核旧任务，再复用同一DSH线程；取消卡点停工的新规则不变。以下段落为历史推进记录，不覆盖本段当前状态。**

**R022-S02已独立复核接受：一个真实投影花瓣的GPU原始节点与原CPU核四通道逐字节相同，GPT重新编译/执行与正反补丁复现通过；仅单节点，不是整标题或Android通过。当前下一小项S03只把该GPU纹理直接接入共享合成器，中间零回读，与真实CPU单节点合成对照；不接整帧/不打包。任务/复核见docs/t3-collab/R022-S02-review-2026-11-28.md与R022-S03-task-dsh-2026-11-28.md，writer以state为准，复用同一DSH线程。**

**R022-S01最新复核：真实标题叶登记契约/两pose CPU完整RGBA不变性已接受，非GPU绘制通过。旧depth判断已纠正：Back_Compo容器depth0，P_Sakura child depth1000/simple plan4；主要漏口为投影emitQuad绕过登记，不是generic路径。当前下一小项R022-S02仅做一个真实投影花瓣的GPU原始节点光栅，逐通道对原CPU qlieQuad；不做整帧/设备/包。复用DSH实施子线程、每项新taskId，GPT复核后推进；旧卡点停工已取消，以下错误depth/停止说明以本段及S01-review为准。**

**最新协同规则（用户2026-11-27晚确认）：取消本项目按30分钟/同错次数自动停工的卡点规则，改为GPT定位具体缺口→DSH单个小任务实现→GPT独立复核→继续下一项。当前重新推进R022-S01“真实标题depth0通用粒子登记入口”，仅验入口和CPU不变性，不附加整帧GPU/设备门槛。权威 `tsuki-krkr-audit/docs/t3-collab/USER-DECISION-2026-11-27-small-tasks.md`。覆盖下文旧停工/等外部建议及小任务前置大门槛；旧失败证据仍保留，质量/默认false/单writer不变。实际writer以state为准，旧01:00定时保持关闭。**

**R022最终独立复核（2026-11-27晚）：已停止、无writer、不派R023，不在凌晨重启。只有共享shader头修复，真实标题depth0 generic粒子接入未改、无整帧/回退/手机收益、无APK。原报告“5/7完整RGBA”撤回为仅RGB：harness覆写GPU alpha且比较器忽略alpha。严格RGBA未验收通过。权威 `tsuki-krkr-audit/docs/t3-collab/R022-review-2026-11-28.md`；具体可转交问题 `R022-review-handoff-2026-11-28.md`。等待具体外部建议/同源执行环境决定，不另开编号续同一失败问题，不放宽标准、不误取实验native装包。**

**2026-11-27 22:02 +08最新启动修订：用户要求“现在就开工”。01:00等待限制撤销，原一次性定时任务已停用，立即由GPT派R022标题GPU后端；核心复核通过才条件派R023合页。R022最多4小时且02:30截止，R023最多2小时且05:00截止，06:00收口。技术/质量/单writer/卡点要求不变。以下“01:00前仅准备”等为被本条覆盖的历史安排。**

**最新有效决定（2026-11-27）：用户决定本游戏不转 Kirikiroid2，并授权按 GPT 解释制作 krkrz 内的热点 GPU 运算/合成后端，延至北京时间 2026-11-28 01:00 开工。01:00 前仅准备文档与定时登记，当前无生产 writer。** 最新入口为 `tsuki-krkr-audit/docs/t3-collab/NIGHT-PLAN-2026-11-28.md`、`USER-DECISION-2026-11-27-krkrz-gpu-night.md`、预备 R022 任务。此前“不再 R022”是旧阶段停止记录，由本次明确新授权在限定范围内覆盖；不得删除旧失败证据或借新编号绕过卡点。先标题、核心独立复核通过才条件派 R023 合页；GPU 默认关闭、完整 RGBA 零容差、无正常帧回读、单 writer、30 分钟卡点规则均不变。夜间最晚09:00收口，不启动 Kirikiroid2/旧atlas/planned/预取路线。以下段落保留为历史边界，以本段与新授权为准。

标题樱花/合页热点生产优化与系统语音补全。2026-11-26 23:05用户新授权后，R018语音/标题60Hz上限已交v35候选，Android待反馈；R019预加载默认false且结束。R020/R021新直接GPU两轮已完成并复核，仍无精确GPU热点/可玩新包/手机收益，按两轮上限停止，当前无writer，**禁止R022或换编号延续同一问题**。等待具体外部技术建议/新路线决定。当前正式卡点报告：

`tsuki-krkr-audit/docs/t3-collab/R021-review-2026-11-27.md`

R021真实桌面GL仅执行了普通LAYER组合，六图全RGBA不等；捕获前清空petal映射、harness只接受LAYER，不能把petal=0当成Android/native运行计数。源码登记点因depth=0快路径拒绝而不可达，但未证明必须改变原粒子算法。不要复述DSH未经独立支持的根因。GPU缺省false，实验源/native默认输出封存，不得混入正式包；不恢复旧atlas/预取/planned/R015。最新授权及最后任务（已停止，不能重派）：

`tsuki-krkr-audit/docs/t3-collab/USER-DECISION-2026-11-26-hotspots-systemvoice.md`

`tsuki-krkr-audit/docs/t3-collab/R021-task-dsh-2026-11-27.md`

R018当前可安装身份以`R018-reviewed-artifacts.json`为准（f0d4cf55…升级包），需要手机已由v34准备完整data；旧DSH-original c142…包已替代。标题上限60不等于真实60FPS。语音按原表，save/title/continue空项静音，random需四人全解锁；原24个事件OGG已补入patch。详细裁决见`R018-review-2026-11-27.md`。R019封存v36默认关闭，原default-on包不交用户，详见`R019-review-2026-11-27.md`。R020/21无交付APK，默认构建输出库为未验收实验，不得误作v35原e024…CPU库；用户既有dirty不覆盖、不reset/stash，审查路径和实际SHA见最终R021-review/evidence。标题/合页卡顿没有解决，不降低画质或RGBA要求。

下述为旧R spike的有效失败边界和历史决定，新授权不恢复失败atlas桥接：

`tsuki-krkr-audit/docs/t3-collab/USER-DECISION-2026-11-26-R-render-spike.md`

R008/R009/R014已有证据直接采信，不重测旧证据。用户已停止planned微优化及R015尺寸复用，唯一主线转R：仅合页根motion/シャッター縦+P_Light/P_Sakura的native GPU有序绘制spike。CPU fallback完整保留，flag默认false；不改原时长/画质/分辨率/花瓣数/随机表/仿射UV/层级/事件。最多3天或2个实现轮（R016/R017），先到者止；不能用近似画面替代完整RGBA等价。

R016/R017两轮已完成并复核，旧R spike因完整RGBA不等价停止，未交v35、未取得手机帧时间收益；不得借R018修补旧atlas问题。详见`tsuki-krkr-audit/docs/t3-collab/R017-review-2026-11-26.md`与`state.json`。R017默认关闭CPU图像38/38相同，但启用GPU后的失败回放有一帧不等，发现重复追加回放/仿射二次投影；不得称可靠fallback。实验源/native dirty保留供审查，不发布或覆盖正式库。用户现有v34仍走CPU，关闭实验可进标题，卡顿未解决。R015取消不恢复，planned不再微调。完整RGBA及前1000ms帧时间目标不降低；禁止纯工具轮、重跑旧全量测试、复制4.25GB媒体或clean/全量native重建。writer以协同state为准；新直接GPU阶段最多两实现轮，未批准像素容差，默认关闭。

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
