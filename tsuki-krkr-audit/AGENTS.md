# 制作与验收约定

## 当前协同规则（用户2026-11-27晚确认）

- 用户已明确取消**本项目**“30分钟无进展/同错8～10次即停止等待用户”的规则。改为GPT先定位一个具体缺口，DSH一次只做可独立验收的小任务，GPT读真实diff/原始证据复核后继续下一项；失败按新证据缩小或修正任务，不原样重复，不因固定计时/次数机械停工。最新授权见 `docs/t3-collab/USER-DECISION-2026-11-27-small-tasks.md`。
- 此明确新用户指令覆盖下文历史卡点条款及 `~/.dsh/AGENTS.md` 相反规定在本项目的适用，不修改全局其他项目规则。入口验证可用记录/替代接收端证明调用契约，但不能写成GPU绘制或完整RGBA/Android通过。
- GPU默认false、原素材/参数/完整RGBA发布门槛、单writer、GPT复核/DSH实现、T3指定provider、不动存档/正式交付和静音/有界临时文件要求不变。缺真机只限制依赖设备的结论，不阻塞已可独立完成的入口生产修正。

## 历史卡点上报（2026-11-23，已由上述新用户指令在本项目覆盖）

- 同一问题连续约 30 分钟无实质进展，或同一错误连续 8～10 次修复无效，即视为卡住：先停下，向用户提交一份可转交外部模型的“卡点报告”——目标与验收标准、现象与复现方式、完整错误与相关代码、已尝试方案及结果、当前假设与待决问题；等用户带回建议后再继续，不要无限自试。
- 该约定同样适用于正在运行的并发会话与后台任务。

- 用户于2026-11-23明确要求：本次全剧情候选仍由当前助手完成并交付；交付后，后续工作只提供供 dsh 制作的“做什么、原作依据、具体方法、验收条件”清单，再由当前助手负责验收。不要自行把本次尚未完成的交付转为仅出清单，也不要未经指示向外部模型发送工程或消息。

- 0.1.20 新增 ABMP、标题和音乐/音效的批量执行。795 单元遍历不代表还原完成；逐键生成器57～88、全局有序变换、完整透视、face与菜单剩余项必须继续追踪。查看 docs/序章批量接入与未完成项-2026-11-16.md，不要把这份候选称为“序章一比一已完成”。
- ABMP 双图的第二路嵌套必须使用独立的离屏对象与第二时间轴字段14；共用 live owner 会把头像/圆形辅助素材泄漏到屏幕原点。图层作外部替换时缓存键仍须是字符串，不能对 Layer 调用 indexOf。带 alpha 的离屏合成须明确 holdAlpha=false，双图保留主图alpha时另设true。原始混合层用 ltBinder 保留与真实场景的混合。
- 标题和确认框的原生命中测试须等待 QTransitions 的输入层实际释放，不能用固定等待300ms后立即派发点击。读取 locked()==false 与原生sink消失是两项条件；测试调度晚一帧不应被误判成菜单功能失效。生产动画时长不能为通过测试修改。

- 用户目标是指定 PC 中文版的一比一完整复刻，交付独立 Android APK，可加首次导入的资源包；Android 16，小米 14 与用户平板手动实测。不要退回 Winlator 或外置播放器路线。
- 效果的存在、触发点、时长、参数必须从原中文脚本、递归 include、模板、默认值、对象持续状态及动画容器判断。截图与录屏仅用于验收，不能凭静态画面决定有哪些短暂效果，也不能凭动作名称猜参数。
- 序章原代码事件清单由 `pipeline/build_prologue_event_manifest.py` 生成。新增效果或扩展章节时，先核对原调用链；未实现或部分实现的调用必须明确保留，空宏、无异常与标签检查通过不能当作已还原。
- `message,show:false` 不等同于清空文本。`Imo_Message_Refresh_Before` 在有正文的同单元里会强制 show=true。原五段文字中的“所以不要等到……”必须保留在“长期与病魔斗争……”开始的同一页。
- “刺过去”同单元调用 `$zoom_near`，原 image 模板为 130% / 500ms / outquart；背景运动与相机命令属于不同对象，不能只统计 camera 判断是否存在缩放。
- 根据剧本头的 AVG/AVG2 分别选择 setting/template/include 虚拟路径。AVG 的 PathInclude=include/，AVG2 为 include2/；不能将两套表合并后全局优先套用新版定义。
- 姓名不能写死为白色20号字：AVG stack 姓名输出来自 Imo_ApplyMessageName，色值 FFD87B，继承消息字号，并遵循用户确认的一字段首缩进。窗口独立姓名框与全屏姓名分开核对。
- 史丹利原出场为 (640,884)、120%、mulcolor=$444444；随后模板 $bottom=740、93%；再以 time=1000 将乘色变成 $AAAAAA。必须解析 Chara8e 的 p4/col 与 motion01.b 底部锚点，不能把原坐标当成 KAG 左上角或仅加载PNG。
- 已读取字段、生成标签或通读无异常，均不能当作字段已生效。纳入当前修复范围的颜色、坐标、尺寸、锚点和样式，须验证实际矩阵/像素或状态，并区分主机检查与真机验收。精确差分未解析时不能选择相近表情冒充。
- 字体缺字修复与原文本分段已确认；0.1.3开场闪光/黑色规则擦除获确认。0.1.7用户确认当前小样画面满意，但Log问号、设置缺口、Auto在等待语音ON时截断均真机失败。不得扩大画面确认范围或用主机通过覆盖失败。
- 对背景变换做真实引擎中间帧与状态恢复检查，文字/按钮不得随背景缩放。Android 构建和静态验证与真机行为分别记录。
- 当前最新状态看 `STATE.json` 的 entry_point；历史交接中的“已 1:1”等未经重新验证的结论不能作为实现依据。保持源数据依据与未完成项可追踪。

- 全屏底纹的slot0为*MesAlpha，必须结合原ABLayer alpha=223与中文config默认WindowAlpha=178（有效tint alpha=155）；不能直接显示裸PNG或整体提亮场景。设置滑条未接通时明确仅原默认值生效。
- custom.s的Imo_EventHook_Image/Chara8e与Imo_ApplyFadeEvent不可遗漏：按源事件表最高优先级，人物换图300ms、背景500ms；显式sentence参数抑制自动渐变，motion cut优先。不能统一给所有变化加动画。
- 原EventSentenceRefresh先处理音乐/音效资源，再刷新图像/人物，后播放语音。先启动短动画再同步加载BGM会丢起始帧；同单元图像/人物先准备位图、合并字段后刷新一次，使用共同开始时刻。QLIE_PERF仅用于诊断，不把主机帧数当作手机验收。
- 性能变更核对实际NDK命令和运行时绘制。规则查表须保持原整数运算等价；不得为掩盖卡顿更改原时长、遮罩和缓动。
- 原InterfaceHide是九主按钮按mouseY和原250ms/+50偏移隐藏，不是右键正文隐藏。full/window按钮坐标不同。
- 原VoiceInitialize重写占位角色绑定，试听用15号缓冲/cvv。裁剪父层必须高于背景；数据/回调正确不代表实际可见。检查真实合成输出与退出重启后的引擎状态。
- Log/Auto不能只验图片，必须接原等待规则。区分原进度锁定与移植缺口，禁用不等于已实现。
- 后续以pipeline/fidelity_workflow.py与全量功能目录推进，按源指令/参数/状态实现通用行为。阅读数据不得写死三节；Android内容由content-scope.json明确选取。未知include/指令/资源不得静默跳过。
- 设置测试须验证原生层命中和真实触摸派发，直接调用函数仅证明函数行为。音频须测原OGG和Android状态链；主机WAV成功不能证明手机正确。def-only/none-only不是完整解锁系统。
- 0.1.7曾因安卓构建漏调stage_android_probe.py而复用旧XP3，阅读器/设置源码未进APK。必须先记录通过回归的源码指纹、重装资源，再构建；直接解读实际APK内XP3，比对源码/阅读数据/章节/BOM/版本/全部资源哈希，并运行该包的诊断。两个旧副本哈希相同、源码ZIP包含新代码或电脑源码测试通过，都不能证明实际APK已含修复。保留旧包拒绝测试及真机失败证据。
- 0.1.8的QReader.frame原生Layer默认hitThreshold=16拦截全屏正文，菜单在其上方仍可用。纯绘图底纹必须显式穿透输入（htMask/256），不能靠Auto或直接trigger通过证明手动输入正常。新候选必须运行verify_story_input.py，从实际包正文的原生命中目标派发down/up，检查逐次推进、菜单返回和Auto取消；主机派发不等于Android物理触摸验证。
- Log滑轨不能用PNG尺寸代替容器尺寸：原thumb画布20×38、track画布30×436，原点1120/150，原引擎横向居中x1125、行程398、底端y548；不能用整轨436作滑块位移。刷新/重开/历史数量改变都须同步滑块，拖动保留抓取偏移，<=4条按源脚本锁定滑轨与四箭头。56项共用诊断、旧APK拒绝及原生按钮/轨道命中须保留；源码不可得时如实区分脚本、容器和反汇编依据。
- 0.1.10滑块和轨道同absolute，几何/自身位图通过但最终被盖住。须按原引擎track+10绘制，并比较最终合成图“有/无滑块”的实际像素差。存档缩略图不得写死相对savedata路径或吞错后宣称完整成功；用KAG.saveDataLocation统一读写，测独立datapath、覆盖缓存、最终合成与第二进程重读。旧档缺失图片只能读入重存，不能拿当前画面冒充历史截图。
- 手机Log文字区手势为用户授权的操作适配，原头像、滑轨、按钮独立命中。固定SDL3的TouchMouseFinger已经将单指拖动转为鼠标事件，不要再并行重复派发触摸。TJS不支持finally；清理与恢复用明确catch路径和正常退出路径。
- 0.1.11手机缩略图仍失败：原生BMP写入使用sizeof(FILEHEADER)，Windows压紧为14、Android为16，逐字段实际只写14，造成偏移56/实际54。须验证实际Android结构体布局、原生写图字节与包内ARM64函数，不能只测Windows同名接口。保存成功判定须含图片解码；用户要求取消“已保存到×号”成功提示。旧缩略图仅对已证明的特定损坏格式兼容读取，不能用当前场景伪造旧图。
- 存读行为从原Common_*/Func_*与cation.b读取：普通新建空槽不确认，覆盖/读档/删除/复制覆盖才遵循LoadDialogMessage；保存成功返回剧情。复制保留源书签/时间/截图，不拿当前场景补图；删除要真正删除，复制失败需验证目标恢复。KAG callHook会调用多个钩子，取消由一个公用处理器按当前层级执行，测试调用真实KAG右键/按键链，不能只调用钩子数组最后一项。ButtonLayer.update是异步绘制，选中图须在合成后验证。
- 376处混合编码include已通过280对中日文脚本的驱动、数量、顺序及其余名称一致性核实（audit_include_aliases.py）。依赖身份已确认不代表catch/格式复位/音频淡出/对象清理已实现；转换器尚未启用别名，保留运行时缺口，禁止据此宣称全量依赖执行完成。
- 0.1.13读档正文回开头：KAGParser.Restore按curLabel定位，忽略保存的curLine/curPos，不能在MAIN单标签内假定逐行恢复。转换器为每个源阅读单元生成等待点标签，消息层实际绘制操作随档保存；旧档按源display/pageStart恢复。测试必须等待conductor恢复后核对实际正文各RGBA通道、场景、下一次点击及第二进程，不能只即时检查QReader.current。KAGParser的ignoreCR须与真实Conductor一致，合并RGBA差分只取alpha会产生假通过。存/读页分别从原main_save/main_load的持久SavePageIndex/LoadPageIndex提取，不得统一清零；原OnLoad500ms入场仍是单独未完成项。
- 内部恢复点不能执行KAG正常onConductorLabel的速度重设/已读/自动存储语义；QSave只更新位置，其他标签仍调用原处理器。完整三节连续运行须检查795个单元仍能遍历，不能把跳过/速度变化误当成恢复点的必要行为。
- 0.1.14用户报告跳过No缺分屏、读档硬切。anime名称保留不代表已播放；原菜单销毁前捕获，继续原剧情allset的autowait与300ms分屏。ABM时钟按原fdi用depth缩放，不能拿2000ms空白尾帧算时长。OnLoad500ms独立于SysEffect开关；输入/Auto等待、Dialog Disable后250ms回调、最终合成中间帧须实际检查。652剧情/53菜单调用仅是清单，3D/嵌套/生成器、SceneYes及其他未执行流程必须保持缺口。多实例旧Windows KAG引擎并发可能干扰音频/计时，运行测试按工作流顺序串行。
- 旧Windows隐藏窗口测试偶发停在NtUserWaitMessage，首句等待和TJS超时一同不派发；已用同包停滞3秒后仅发WM_NULL唤醒复现。host_process.wait_engine只向目标进程窗口维持无输入的消息唤醒，原超时/断言/生产脚本/安卓SDL均不改；源码测试与APK测试须声明此主机适配，不能将其当成安卓bug修复或物理触摸证明。

- 用户要求以后测试不要放声音。所有主机引擎测试使用 host_process.write_silent_xp3，将测试进程 WaveSoundBuffer.globalVolume 置0并校验；保留真实解码、时长、状态和各通道设置，不改手机APK的正常音量，不静音其他应用。手动运行测试原版时也须先静音该测试进程。

- 用户新增要求：以后仅检查修改直接影响的部分，不要每次全量回归。当前两项菜单/消息修复用 fidelity_workflow.py candidate-related 与 package_android_probe.py --related；以后随修改选择相关调用方检查。打包仍核对实际APK内容、源码指纹和版本，未重测项目不能冒充本轮通过。原先要求每次完整工作流的段落按此新要求调整。

- 0.1.16手机菜单字边硬、少年时代偏低，设置选中页签裁边。正文已获用户肯定，本轮不改正文。菜单字体不能把InitText的Default.txt重置值误当启动F0；从原GameData/System/config.txt读取Font[0].Style=5/AA=2/StyleColor=$565787，保留手机已选字族。首行不添加KAG的8px行距；按二值4倍栅格及面积平均、原样式描边处理。按钮状态各自138x34/130x26与50%锚点，换图须同步setSize/位置，最终合成须等于完整原位图；仅getter尺寸通过不够。本轮使用candidate-menu-style / package_android_probe.py --menu-style，静音，只查菜单样式、页签及正文未变。

- 0.1.20/0.1.21 真机动画仍失败：外层按钮状态切换只绕过了一处现象，不能代替原ABLayer18时钟。ABMP 缓存按源对象、内容版本、局部矩阵和裁剪判脏，恒等颜色/全图整数平移保留原 RGBA；不得每帧隐藏重画所有层。标题在系统菜单/确认框与输入转场期间暂停时钟，读档纯渐变只复制一次旧画面。性能专项比较持续状态、固定时刻合成像素及重复栅格运算，主机耗时不证明 Android 流畅。只运行 candidate-animation-performance，实际 APK 通过后用 package_animation_probe.py 交付。

- 0.1.22 从本游戏未压缩原引擎的4E8890直接执行验证：事件1是字段53=目标键、54=条件位、55=间接目标表；不能套用新版QLIE的顺序。4EBBB4按容器depth/extra[0]循环子时间；4F962C合并八个源参数与两条seek，V18粒子字段107..114必须对应旧20..27。花瓣实例先取循环时间再直接采样，不逐实例从零重放时钟。主标题/Copyright/NEW/按钮入场后像素应稳定，花瓣继续运动；保留原有应持续的轨道，不硬冻整个标题。普通Timer慢帧积压六次回调会降低呈现频率，标题/开屏/菜单转场使用原生连续绘制周期，按真实时间采样。运行candidate-title-controls和package_animation_probe.py --title-controls，仅相关检查、静音；原程序控制函数对照与旧包拒绝不能由移植版相互比较代替。见docs/标题原版控件与帧调度修复-2026-11-17.md。

- 0.1.23 用户确认开屏动画改善，但标题衔接缺失、樱花仍卡。原 Main 的 eff.fdi 1000 与 Pan z=-700→0/5000ms 必须实际同时绘制；提前准备标题素材，不在最终白屏加载后直接闪出。原4EA96C/4DC4F0投影为1000/max(10,1000+脚本Z)，中心画布一半；不得读到Z后仅画XY。仅标题对象启用此路径，完整剧情透视仍有缺口。投影面不能用未投影XY行列式剔除，偏离视轴的侧立平面仍可见。原ObjectMove的xx/yy是gvar,int，浮点残差会导致大图永久重采样。30Hz采用连续期限、不逐次last=now漂移；logo保持原60Hz目标。单叶花瓣计划须与4000原取样及通用路径最终RGBA比较。Windows新栅格插件对2017 MSVC引擎使用显式cdecl接口；ARM64同头内置，实际APK核对原生注册入口与源码绑定。运行candidate-title-entry和package_animation_probe.py --title-entry，只相关检查，静音，主机更新率不能当作Android实测。见docs/标题入场与30帧修复-2026-11-17.md。

- 0.1.24 用户报告两端进剧情背景消失：bg2～bg4 的 file:none/show:true 经空画布初始化后，KAG 初始 ltOpaque 层盖住 bg1。辅助层须同时满足有图与 show=true 才可见，保留原 show 属性供以后加载，不以整体提亮补偿。背景 own bitmap 有纹理不代表最终可见；标题 Start 的原生命中、真正出现酒窖的单元10、空辅助层的有图/隐藏/清空、真实存读恢复均须比较最终RGBA合成。0.1.23旧包应因合成差异被拒绝，即使背景PNG自身匹配。用 candidate-story-background / package_animation_probe.py --story-background，只相关检查、静音，保留此前标题30Hz。见docs/剧情背景遮挡修复-2026-11-17.md。

- 0.1.25 存读档页码是40×40、50%居中锚点，不能把layout的(510+45*i,40)当左上角；选中图/箭头须一致。Cation.b还有Save/Load局部x=200，缩略图(15,15)、文字(190,12)。Save_Data.b的Title/Date/横线与原alpha是正式素材，不得当作设计稿涂掉；Load用自身Load_Data.b。独立透明点击层负责命中，勿改视觉alpha补输入。common.s的F7白色ARGB传KAG drawText时须去高字节，并保留覆盖采样alpha下的白色RGB。普通/悬停框互换不能叠画两层。运行candidate-save-visual / package_animation_probe.py --save-visual，只相关存读档检查、静音；实际像素、最终合成、原生命中与旧包拒绝必须保留。见docs/存读档布局与白字修复-2026-11-17.md。

- 用户于2026-11-17明确认可0.1.25作为当前制作基线，优先推进后续剧情。保留已满意的画面，只针对明确问题和新增内容改动；不要把尚未验证统称成没做好。0.1.26扩展c02_01a/c02_02a/c02_03a共399单元、291语音调用，下一边界c03_01a，旧序章795单元不重跑。content-scope.json为唯一章节范围，added_chapters驱动convert_content_batch、原调用清单与定向遍历。abmp_contract的动画/过滤器收集不得写死c00三节；新日期动画和mono过滤器须随范围装配。workflow/content-baseline-0.1.25.json与abmp-baseline-0.1.25.json保护原包、旧脚本/素材及旧动画表，扩展只增加内容和正确范围提示。运行candidate-content-batch / package_animation_probe.py --content-batch，保持静音，仅相关测试；记录已有face/发生器等缺口，不以新增通读证明完整还原。见docs/序章后首批剧情接入-2026-11-17.md。

- 0.1.27 用户报告保存后剧情残框、缩略图带字、c00_01b:125开头停顿、effect01白闪仅左上四分之一、字体选择和窗口预览。延迟的 onMouseLeave 不得重新显示已关闭菜单的槽框。原 SaveThumPriority=999 排除1000+消息/UI，截图必须复原各层原可见状态；CFG.layers是带layer字段的记录，不能只隐藏记录本身。旧图带字只允许读入重存，不用当前画面冒充。原 click:3000 可点击结束，waitonly不接受点击；保留自然时长，compile_active_scope仅更新当前六节标签且阅读元数据必须相同。ABMP kind1/14固体矩形按实际范围分配，不将1×1纹理大倍放大，保留原矩阵、颜色、混合及时间并用全屏RGB合成核对。原SetFont调用Windows dlgs.f，手机以原DialogWindow/空白选项素材适配，不能套Yes/No；完整矩形原生命中、三种字体真实像素差和第二进程保留都要测。本地化Windows字体列表可不包含英文别名，显式选择时按枚举解析，未选择保留已认可默认正文。窗口预览BG/Window/Text顺序不得同absolute相互遮挡。用candidate-reported-fixes / package_animation_probe.py --reported-fixes，静音，只查上述及相关调用方。测试连续打开对话框还须等inputUntil和完整转场时间，不以输入锁刚解开就假定全部就绪。见docs/存档闪光与字体修复-2026-11-17.md。

- 0.1.28 用户报告过场后跳过询问回闪、后续剧情仍全屏、默认窗口应黄色。模板模式必须在实际MAIN入口后执行，不得因编译初始window而省略allset；按展开的mode判断。window cls姓名由原NameText(300,538)/20号白字独立输出，正文原Text(300,570)，默认InterfaceDesign=def选bank0黄色框体，禁止合并五套配色或拉伸原224高框。读取windowframe_window.b的Back/Frame/Text锚点，消息框与姓名跟随隐藏/菜单/截图/恢复。fade=cut对应eff.i，须清理普通渐变、捕获动画及sceneOld；skip不清理。优化不能改变双步alpha舍入，包围区域清理/合成须与原绘制中间RGBA比较。使用candidate-window-transition和package_animation_probe.py --window-transition，仅相关检查、静音，手机卡顿未确认前不能声称已彻底解决。
- 用户明确要求测试不得持续积累大文件。主机验证统一用host_process.write_test_xp3：结束删除临时data.xp3、正确保留BMP32 alpha转PNG、每类仅最近两次带标记工作区；不得删除用户存档、正式交付或持久预览。桌面预览固定preview/current复用；旧的未标记目录不自动清理，防止误删。

- 0.1.28 旧档若 mode=window 却存了全屏 margin/frameMode，恢复已保存消息操作后用同一原 reading unit 重建窗口正文与独立姓名；正常窗口和全屏档不改。定向测试构造错误布局时须先 kag.storeFlags() 再写书签，直接 storeBookMark 会写入此前 pcflags，造成假故障。

- 0.1.29 窗口头像不是叠在大立绘上的表情。按原 Face_AutoEvent：中文RepID/NameDivide -> 当前Chara/Chara8e完整文件 -> RepFile的_L_/_M_/_S_转_F_，读取确切face资源；show:false的主立绘仍可供头像选图。模板(188,720)/center:bottom/pri1510，disp:once旁白隐藏，人物刷新在前。窗口姓名[f,1]使用Font[1]的13/AA2/$875D74粉色宽描边，不能只读布局白色或任意填粉；正文不动。用candidate-portrait及package_animation_probe.py --portrait，仅相关静音检查。

- 0.2.0 全剧情接入候选：content-scope 唯一范围为280份原脚本/41882阅读单元，原六节阅读元数据必须保持。流程以root/rootafter/rootapril/select/selectafter/value的原标签程序及include_route为准，不用flat flow串行播放互斥分支。原人物/图像/效果/资源名从成对源脚本验证身份，不能借用相近素材。正常剧情sys.?sr返回ResultStr[0]空串，原ResultStr默认成员须映射slot0。
- KAG属性定界用反引号转义，不接受TJS的反斜杠转义代替；TJS内层字符串仍必须用JSON/TJS字符串编码。原scp sys命令中含中文引号时不得在统一替换中丢掉内层转义。full-expression-contract只证明语法，不证明指令已实现。
- effect/ef01/ef02/textani保持独立对象和原motion名；清理与读档保留全部对象及动画时钟，不让一个对象覆盖其他对象。ABMP素材范围包含模板展开和低层直接加载，不能只找^file。L12_04B使用原Imo_Image[0]/snd[0]、L12_04B_base.b及ShinyMoon音轨，?nt是播放位置，等待>0后启动动画，不是等音轨播放结束。
- 全内容资源为主data.xp3媒体/固定启动器及patch.xp3脚本。主启动器须用字面Unicode注册日文章节自动路径；不能用不存在的Storages.currentDirectory或JSON\u假定TJS能识别。脚本分章节延迟载入，存读必须能重载已释放的章节元数据。Windows验收/固定预览硬链接共享媒体；不得每次复制整包。
- 全内容相关流程见pipeline/full_content_workflow.py；原生新增263章入口、原路由、媒体、存读与表达式语法是不同证据，不等同于逐句或全部视觉1:1。最终检查实际APK及外部ZIP/两份XP3的全部资源哈希与脚本BOM，并用实际交付patch运行相关存读检查。Android16真机待用户验收。
- Windows视频预览须载入krdstheora.dll；旧插件的音量/音轨数量回读不可靠。固定preview/media/op1-silent.ogv保留原视频包，使用经解码验证全零的音轨，保证测试/预览静音；Android仍使用原Vorbis音轨。无音轨OGV会让旧电脑解码器等待，不用它替代生产资源。预览更新必须在旧窗口关闭后一起应用data/patch，不关闭用户窗口、不删除savedata。

- 0.2.0跨章修正：`AVG/header.s`、`footer.s` 必须落到实际 `*MAIN` 入口和 footer 位置的 `QChapter.enter/leave`，对应原 `Avg_Create`/`Avg_Free`；中途 `\sub,@@!Avg_Create/Free` 同映射。`leave` 只释放人物/图像/头像/每章效果/对象参数与超时 pending，必须保留 `fade:catch` 的 oldScene、QTransitions 和正在播放的音频；不得用 `QTitle.clearStory()` 代替章节清理。`show:false` 保留头像选图文件，`hide:true` 同时隐藏普通层和 ABMP 根/子层，`file0:none` 清空文件。露娜CG的 `c02_03a:86` 原作无头像，不加 `FaceDefaultFile` 或按台词特例。旧坏档不做迁移，不能宣称已修复。验证用 `pipeline/verify_chapter_carry.py`，从 `c02_02a` 真实入口跑到 `c02_03a:86`，检查存读/Log/CG后立绘，静音且不调用 `QTitle.clearStory()`。

- 2026-11-25 本轮由当前助手亲自整体验收并封装单 APK，入口为 docs/全游戏验收与单APK交付-2026-11-25.md。0.3.0 内置全部剧情资源；禁止将 ZIP64 APK 或删减/有损素材当成单包交付。TIMG 的一层 XOR/WebP 必须逐图原生解码核对原 RGBA，原 PC 素材不改。实际 APK 的档案/845脚本指纹、BOM、签名与16KB对齐均须验证。QFx.snapshot 必须排除独立的 QMesWait.owner.root 及五个 aux animOwner.root，并恢复原 visible；依据原 SaveThumPriority=999。重复写测试 XP3 前必须 unlink 测试硬链接，不能 wb 写穿共享媒体/预览。保持静音及临时大文件收敛；不要把自动入口检查或电脑通过称为全剧情逐帧/Android16真机已验收。
