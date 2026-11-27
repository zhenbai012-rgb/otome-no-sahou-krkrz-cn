# 01:00 无人值守执行方案：krkrz 热点 GPU 运算与合成

**当前执行方式已由用户新规则替换：`USER-DECISION-2026-11-27-small-tasks.md`。不再按固定30分钟/错误次数停工；旧R022整轮/两轮预算不作为小任务序列的自动中止条件。先做R022-S01真实标题通用粒子登记入口，只验本项调用和CPU不变性；下文G1–G5是完整GPU/发布层级，不应压到每个入口小修。原06:00本夜收口保存状态边界保留，原定时启动仍关闭。以下为历史大任务方案，按新规则分解后逐项使用，不整套重派。**

准备日 2026-11-27；执行日 2026-11-28；时区 Asia/Shanghai。角色仍为 GPT（规格/复核）＋ DSH（唯一实现）。用户授权原文见 `USER-DECISION-2026-11-27-krkrz-gpu-night.md`。本文件是定时恢复的首要执行入口，不依赖旧聊天。

**最新启动修订（2026-11-27 22:02 +08）：用户要求“现在就开工”，不再等待01:00。原一次性定时任务已停用（enabled=false/nextRunAt=null），本线程现在直接派R022；文件名日期沿用原准备日程。下文时间已改为立即执行窗口，技术范围/卡点/质量要求不变。**

## 1. 今夜的目标与可交付边界

保留 krkrz/KAG/TJS、既有媒体和已接受的系统语音。让标题 P_Sakura 的**节点变换/采样与必要的有序图层合成**真正留在 GPU，随后在同一后端复用合页族。不是仅把已经由 CPU 画好的结果再画一个 GPU 四边形。

夜间可接受的结果有三类，必须明确区分：

1. **HOST_VERIFIED_DEVICE_PENDING**：真实目标热点命中同一生产 GPU 实现；完整RGBA/事件/回退相关验证通过，形成默认关闭的可玩升级候选及一次自动采集入口。仍没有手机收益或默认开启结论。
2. **IMPLEMENTED_PARTIAL_NOT_RELEASEABLE**：生产diff及部分真实验证完成，但未满足等价/回退/命中任一条件；只交证据和具体未完成项，不发近似包。
3. **BLOCKED_HANDOFF**：达到卡点/资源/环境/截止条件，保留diff、最小复现、原始错误、矩阵与像素信息，停止该问题。不能为了“整夜有进度”继续重复失败。

无人可做真机步骤，不自动连接、解锁、安装、覆盖或操作用户设备。无设备不是主机实现的阻塞，但是真机帧时间与Android通过结论的硬边界。

## 2. 起始身份与保护对象

- 仓库：`D:/Projects/tsuki-otome`，准备时 HEAD `3ffe2f311159864d5d793a7144082d464af98382`；实际执行还须读计划提交后的真实 HEAD/status。
- 审计根：`D:/Projects/tsuki-otome/tsuki-krkr-audit`。
- Native core：`D:/Dev/TsukiAndroid/krkrz_dev/src/core`，HEAD `7d91ba56bcfe241df349b01badd915a156bc47cf`，含用户既有dirty和封存R021实验，**不能 reset/stash/checkout 或全量 apply 历史补丁**。
- 既有增量缓存：`D:/Dev/TsukiAndroid/krkrz_android/app/.cxx/Debug/4l2q2265/arm64-v8a`。输出默认路径可能是旧实验，不能直接取来装包。
- 可玩CPU/语音基线：`R018-reviewed-artifacts.json` 对应 `E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk`，SHA256 `f0d4cf5560861349904b98d1ae3decf39e6c8173df8a40018021c305bcd60664`，code35。
- 该包 krkrz 库 SHA256 `e024ffef40de9d5590863aee0b28f73d68f49ca47db9425653b3381cb0f73999`；SDL `d7a17c375adcb71818210581b885f59832d5f95b663aa7a7d493484a00a94753`；libc++ `cd61762848882a16c8244c964a6f396c0caa0b440588a210ce9cc4ab0e6d9f0c`。
- 复用 media `data.xp3`，4,206,065,114B，SHA256 `b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56`。只读/硬链接；禁止 wb 写穿硬链接。
- 当前受跟踪 qlie_abmp/title 及默认native产物包含未交付实验，不是v35稳定基线。发布脚本必须从v35实际patch作基底，仅覆盖本轮白名单修改；R019预取及旧atlas不得混入。
- Native基线材料：`R016-native-before.json`、`.local/r016-stage/before/`；`R020-native-before-manifest.json`、`.local/r020-native-before/`；`R021-review-evidence.json`。先核对字节/哈希再取片段，保留用户已有移植补丁。不能因同名文件存在就当成正确基线。

## 3. 技术方案：局部 GPU 位图运算后端

### 3.1 保留与迁移的职责

CPU仍执行原时间轴、粒子/轨道求值、随机、矩阵、事件、声音与UI输入；不先重写粒子算法。GPU处理源纹理的变换/采样/颜色与按原顺序的像素混合。优先在**像素运算边界**建立小范围纹理后端，让节点结果和合成目标留在GPU；不是再次发明一个靠children递归猜层序的post-overlay。

先支持标题 `script/title/back.b → Back_Compo → P_Sakura` 的真实数据身份，key前缀 `b0afdd05b53e`。depth=0必须经原generic tree的真实emit覆盖；不得将fast/simpleParticlePlan视为唯一粒子入口，也不修改depth/数量绕过问题。标题上方角色、前樱、花吹雪、Logo、NEW、按钮的遮挡都必须保留。

### 3.2 两道架构硬门

**门A：GPU节点结果不能立即被传统CPU合成器读回。** 如只完成GPU raster、随后GetScanLine/CPU Blt消费，判为架构未闭环。必须有GPU纹理结果到GPU合成目标再到present的完整路径。

**门B：图层顺序必须来自实际绘制/像素调用。** 研究 `LayerIntf/LayerBitmapIntf/LayerManager` 中真实 `Blt/AffineBlt` 与绘制目标/裁切关系，在发生混合前拦截或记录原操作；不得把已合成块冒充原始leaf，也不得从children枚举重建最终层序。若小范围接入必须广泛重写所有Bitmap/Layer ABI，先给具体调用链与最小设计裁决并停，不能擅自扩大成全引擎工程。

### 3.3 资源与操作契约

- 源纹理以稳定identity＋revision绑定；像素修订/重新load/颜色调整/尺寸改变后正确失效。生命周期不得仅依赖会复用的裸指针地址。正常帧不重复上传全部静态源。
- 节点/合成目标明确GPU/CPU有效性；仅在截图/存档缩略图或真实CPU消费者需要时同步，不能隐式每帧GetScanLine。GPU结果的CPU副本不能假装有效。
- 保留原 `bmCopy/bmAlpha/bmAdd/bmMul/bmScreen`、holdAlpha、父子opacity、clip、imageLeft/Top、absolute order、原整数中间结果。不能随意把非隔离混合子树先画到透明FBO再普通alpha叠加；这会改变目的色与舍入。
- 对整数像素操作，优先使用明确的8-bit整数纹理读取和shader整数运算/合法的目标依赖多pass；不要假设默认GL浮点blend能等价。禁止采样当前正在写入的同一attachment造成反馈未定义行为。
- QLIE投影是原两三角仿射UV，不擅换homography；保留原半像素、7-bit双线性、边界和舍入。不得通过改epsilon/透明RGB/蒙alpha/减少覆盖像素过图。禁止在正常GPU路径CPU逐像素先画完再上传，冒充加速。
- GL开始、结束、取消、unsupported、编译错误、FBO错误、context重建等路径正确恢复状态、释放自有资源；不全局改原renderer flags。
- 不强制把CPU参考改成更慢的全帧重绘来制造收益。GPU若需要全帧更新，其成本照实计入；参考保持原正常路径，时间轨迹/素材/最终画面相同。

### 3.4 失败原子性

保留CPU默认路径。为本轮pose生成的绘制操作/源引用建立有界事务：收集完整命令或在进入GPU前做足能力检查；失败不能截断后续操作。CPU回退只重放像素操作，不重跑时间、random、tree、事件和声音；早/中/晚失败都输出同一帧正确CPU结果，下一帧也能恢复。

如果无法提供这项保证，实验不得形成可安装候选；flag=false不能替代测试开启后失败回退。快照本身不能重新执行带副作用的render来伪造同一时刻。

## 4. 逐门推进，不再只验证工具

| 门 | 需要的真实证据 | 失败动作 |
|---|---|---|
| G0 恢复/身份 | 真实git状态、无存活writer、任务源hash、稳定基线/用户dirty可分辨 | 有writer先回收；不能识别基线则停 |
| G1 首个生产GPU像素 | 同一生产shader实际驱动编译执行，原源图/矩阵、GPU命中>0、完整RGBA对照；必须有生产diff | 不修工具超过30分钟，不以静态符号放行 |
| G2 真实标题完整帧 | 0/500/1500/3500/5200/6000ms固定pose，完整1280×720 RGBA及事件/层序，真实petal命中；新捕获链不清空登记且实际解析PETAL | 不接受普通LAYER执行替代热点，不接受近似 |
| G3 回退/寿命 | flag-off、early/middle/late失败及下一帧、菜单开关/取消/revision至少相关定向样本；时钟random事件声音不重复 | 不发APK；同错/时限规则停止 |
| G4 成本/构建 | 正常路径无readback/glFinish；raster/resize/uploads/bytes/缓存/驻留前后；受影响TU增量；实际strip后so身份 | GPU计数/主机执行不可冒充Android |
| G5 可玩候选 | v35内容保持、默认false、正常标题/开始游戏/菜单入口、同包一次自动A/B采集；签名/target36/arm64/16KB/ZIP32/包内源核对 | 没有G1–G3不装配近似包 |

图像捕获与计时分开。只复用既有host_process/真实GL基础设施并做必要小补；错误数据链必须最小修复，但不以纯工具轮替代生产diff。旧固定pose可复用数据，不重跑旧全量62/71帧或Windows12pass。

## 5. 夜间顺序与预算

- 立即开始：GPT读取本计划、新授权、真实state/worktree/T3存活任务，执行G0；写R022派发身份后只派一个DSH。原01:00等待已取消。
- R022：从实际开始起最多4小时，且绝对不晚于2026-11-28 02:30结束；每60–90分钟有带生产diff的进展文件/消息，父线程不轮询运行中的任务。30分钟无实质进展/同错8次先于总时限生效。
- GPT收到完成自动回传后，读实际diff和原始RGBA/命令/退出码，定向重算；复核不重复旧全量。小且明确的复核问题GPT可自己修并定向验证；超过30分钟或涉及核心设计，不伪装“小修”继续整轮。
- R022通过G1–G3且后端可复用，剩余时间至少2小时，才由GPT完成R023激活字段并派DSH；R023只支持合页，最多2小时，绝对不晚于2026-11-28 05:00。
- 最晚05:00–06:00：GPT收口、复核、打包/清单核验（若满足门槛），写晨报和真实待验步骤。06:00后不启动新实现任务；仍运行的任务由task_cancel停止，先保留进度/卡点，不能并发启动替代者。
- 此预算是上限，不是必须耗满。到达awaiting_device、关键等价失败或卡点就停止相关问题。不能绕行planned/预取/R015/旧atlas，也不能自动转视频烘焙或Kirikiroid2。

## 6. GPT独立复核与真机边界

不能转述DSH PASS。读取提交/实际源码（native是dirty，必须精确before→after patch与源hash）及原始完整图像，从字节重算每帧diff_pixels/max_rgba、首差、bbox；核对A/B各自格式/方向/alpha/宽高/捕获阶段，不能仅信汇总JSON。验证目标petal真实命中与无CPU回退顶替。读取事件/随机/clock/声音trace并检查回退一次性。

主机同轨迹CPU/GPU帧CSV报p50/p95/max、>16.7/>33.3/>50ms数量和样本数；注明计时边界及GL异步性，CPU提交时间不是GPU完成。若主机oracle或GPU完成时钟不可用，性能写not_run/unsupported，不补造零值，不说手机提升。不要以桌面GL通过替代Android GLES通过。

真机后续目标：标题连续60秒、合页0–1000ms，60Hz上限；p95≤16.7ms且无>50ms长帧，或相同条件相对当前CPU/既有planned有效基线p95改善≥30%并显著减少长帧。实际present/完成帧与逻辑update区分；GPU timer不支持如实标记。用户不在线时不默认打开实验flag，不宣称达成这些目标。

## 7. 可玩增量包

正常可玩升级，不含data.xp3，复用v34已准备且hash匹配的media；明确非最终独立完整APK。package `local.tsukiotome.probe`，既有签名证书 `15cd30a74d3f8256571ebf970781659884874ccd964c9d5af59ecde4df0b5686`。先查实际已用versionCode，取≥37且递增的未用值；不要覆盖v35/v36文件。

只取本轮完成绑定/strip后的so绝对路径及hash，不能读取“最新构建输出”猜身份。SDL/libc++保持已验身份；若需要替换额外native库/引入新依赖，超出本夜范围停报。保持R018真实24个OGG与系统语音语义、标题60Hz、R019默认false；不混当前源里的旧未验GPU代码。包内源码逐项哈希、media依赖/版本/签名/16KB ELF+ZIP对齐/ZIP32均有回执。

自动采集只做本候选相关的正常CPU/GPU对照：用户点一次后自动正确性→同轨迹性能→返回正常启动器→可导出ZIP。不要求用户操作console或单独安装诊断包。未取得Android实际结果时，表格字段是not_run，不能填主机值。

## 8. 调度、幂等、恢复

- 原T3一次性启动已由用户“现在就开工”撤销并enabled=false。现在由本GPT直接派发；完成回传由T3恢复父线程，不新建启动任务、轮询监工或重复派发定时器，不用shell后台sleep绕过。
- 父线程Codex gpt-6.1-sol/high；DSH用 `delegate_task`，`isolation=shared`、`mode=async`、`role=implementation`、`runtimeMode=full-access`，provider `deepseek-harness`，driver `acpRegistry`，model `["qw","deepseek-v4.1-flash-1017"]`（模型id是JSON数组的字符串，以既有回执为准）。不得换模型、换执行者、递归互派或通过CLI旁路。按T3规则使用provider能力自检：本线程已经自检过，不无故重复；实际调用报不可用/新线程确未自检时才按规则补检，失败就停报。
- `state.json` 的 `active_writer_task/thread` 是唯一writer槽。先落盘 dispatch_intent（clientRequestId固定 `tsuki-R022-krkrz-gpu-bitmap-20261128-dsh-flash1017`），再调用工具，立即落盘真实task/thread/link。若派发返回不明确，先读本线程activity查同clientRequestId，不能重新生成id盲派。
- 恢复见active任务：已完成/中断才取task_status；仍运行则遵循next/完成唤醒，不轮询，不重派。只有不再需要/截止任务用task_cancel，不能用thread_interrupt。无writer也须核对本线程pending任务，防止state落盘前崩溃造成重复写入者。
- GPT在DSH执行时只改任务/复核/state文档，不改生产文件。DSH不提交GPT文件、不add-A。主仓与native仓各自有独立历史，不能跨仓混合提交；不提交任何旧用户dirty。
- 全部关键状态以UTC与+08时间同时记录；每次原子更新state，记录任务/源SHA、provider requested与executed、起止、命令、产物hash、失败原因及未测项。
- 原01:00–03:00首次启动窗口取消；本次立即启动后，中断恢复先回收同一任务，不盲重派、不新建补偿定时器。仍受本节唯一writer、02:30/05:00任务截止及06:00总截止约束。
- 用户回来发消息优先作为steering；若要求停止，先task_cancel活writer并更新state/禁用尚未触发的启动任务。

## 9. 临时文件与最终晨报

每轮用 `.local/r022-*`/`.local/r023-*` 或 `D:/Dev/TsukiAndroid/hotspot-gpu-night/` 下自有marker目录，先记录绝对路径/owner manifest。大文件仅最近两次受控目录；文本、紧凑diff、最小差异图/原始收据可永久保留，不能删除复核正在用的目录。每一阶段检查空间，低于8GiB或预计峰值超过可用减4GiB则停止大产物动作；不清用户目录腾空间。

晨报 `NIGHT-report-2026-11-28.md` 至少给：实际生产diff/提交、两族各自状态、真实GPU命中、完整RGBA/事件/回退、帧CSV与计时边界、raster/resize/upload/bytes/readback与资源前后、APK/so/patch身份、未测Android项、卡点精确复现与下一项用户步骤。没有APK就直说原因；主机通过不写Android通过。到awaiting_device时工作已到真实边界，不用“继续优化”掩盖缺少设备验收。
