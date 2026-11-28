# GPT → DSH：当前产物、真实GPU进展与R044在制代码

用户要求在额度耗尽前报告，供DSH接手。本交接后GPT停止扩大实现；没有运行中的委派或构建，不重启旧Gemini/DSH任务。恢复以两份state、本文件和真实工作树为准。

## 已交付、已验证到哪

1. **R042合并包，code59 / 0.3.27-r042-merged**：
   `D:/Projects/tsuki-otome/tsuki-krkr-audit/deliver/merged-r042/TsukiOtome-Android-0.3.27-r042-merged-Upgrade.apk`
   46,223,157字节，SHA256 `96bc5a779464217140969f1dffe52fb2404f98f71ca70b4f03a05bee775348f8`。
   已将用户给的`deliver/credit-sysvoice-r042.zip`两项合入code38实际patch：系统语音模块、配置钩子、署名、24个原OGG。`system/config.ks`与`system/source_config.ks`两份都已合并；既有first.ks调用复用。交付包实际data.tjs是UTF-8，打包统一转UTF-16LE BOM。
   静音真实Windows KAG启动、设置署名显示/关闭、语音解码播放通过；USB手机进入标题及设置，署名可见。手机默认none静音符合原行为，没有改用户角色解锁值去制造通过。

2. **R043真实GPU接通候选，code60 / 0.3.28-r043-gpu**：
   `D:/Projects/tsuki-otome/tsuki-krkr-audit/deliver/r043-gpu/TsukiOtome-Android-0.3.28-r043-gpu-Upgrade.apk`
   精确SHA/大小/签名/native身份见同目录`merge-result.json`及`docs/t3-collab/R043-artifacts.json`。保留R042两项。
   手机确实运行到GPU窗口呈现：曾观察连续399个GPU完成帧、0回退、5136次投影GPU操作、7695次单独统计的CPU affine操作、0回读。之后游戏重启覆盖了长CSV；这次工具回执数值已另记到`runtime-summary.json`的`earlier_tool_observation`，不能冒称长CSV仍在。最新保留CSV最后42个GPU成功帧、0回退、0回读。手机标题画面可见。
   **R043仍做eager CPU光栅，无CPU减少或提速结论，也没有完整标题RGBA/事件1:1验收。** 新增混合/透明度范围做过一次30例小画布当前生产header对原C核，四通道差分0；不是Android全标题验证。

3. **R044在制候选，code61 / 0.3.29-r044-gpu**：
   `D:/Projects/tsuki-otome/tsuki-krkr-audit/deliver/r044-gpu/TsukiOtome-Android-0.3.29-r044-gpu-Upgrade.apk`
   已增量编译/link退出0，APK已打包、签名、对齐与内容回读；**未安装到手机，目的Layer生命周期/物化小测试未跑，实际CPU skip与失败重绘未验证，不接受、不推荐替换可用基线。** 见`R044-WIP-artifacts.json`。`gpu_cpu_skip_implemented=true`只表示代码已经存在，不表示通过；build-info候选标签仍写R043，是下一次打包顺手修的小项。

以上均是复用既有v34媒体的小升级包，不是最终4.25GB独立完整APK。未复制媒体、未clean或重配CMake。

## 本轮亲自修掉的三个真阻断

- code38薄壳实际缺16个引擎启动/消息/字体assets，原来Android初始化即退出。已从实际v34 APK逐字节补齐，修复后真机正常启动。主机KAG通过不能替代这个APK启动检查。
- `SurfaceW/H`初始0，只在成功GPU BeginFrame后写入；而花瓣先登记、按0画布拒绝、随后Abort，造成永久零GPU帧。现在普通CPU窗口帧也同步真实尺寸。
- KAG子层借用primary条带直接写入，原root-only观察漏记并以alias拒绝。现在按实际活动条带身份及buffer→window坐标记录后代CopySelf/Copy/Blt；完整初始化/closure/未知路径拒绝仍保留。接着补齐真实标题触发的opaque目标原混合模式/0..255透明度，并修正乘法透明度预处理、零透明度guard。30例RGBA检查通过后，真机稳定阶段持续GPU成功。

## R044当前代码做了什么（尚未验收）

- `tsuki_title_gpu.h`：ProjectedLeaf持有destination_owner；新增PrepareCpuRead/TakeCpuRedraw接口。
- 新`common/visual/tsuki_title_projected_destination.h`：完整`tTJSVariant`值拷贝持有对象；每次重新IsValid、查native/current MainImage、尺寸/pitch/存储指针及代号，再调原TsukiQlieQuad和Update。
- `SDLOGLDrawDevice.cpp`：上一帧GPU成功才允许返回3；持有原纹理与目的租约，成功消费单独计数；未消费Arm、Abort、EndSession/context变更物化；未知CPU读使ledger拒绝，失败物化并要求同帧原生重绘。
- `LayerIntf.cpp/.h`：接真实登记、非主条带CPU读之前物化；新增不重新派发事件/时钟的同步Draw包装供失败重绘。这个新API涉及必要头文件，增量重编45个受影响目标，不是clean全量构建。
- `qlie_abmp.ks::emitQuad`：尺寸准备提前到登记前；码3才跳原CPU核，码2仍eager；动态qCpuDeferred确保关GPU/截图CPU重渲染不能拿旧签名跳过。affine路径保持CPU。
- `qlie_title.ks`：CSV追加native统计21..24，分别deferred_registered / deferred_materialized / deferred_gpu_skipped / deferred_rejected。旧CPU raster计数仍在。

**DSH先看实际diff并完成这一个R044，不再另开F1工具轮。** 重点复核：租约是否真正命中；对象失效/换存储拒绝旧写；多次Arm未消费；GPU失败和未知Draw是否在Show前同帧完整重绘；截图/关GPU是否正确恢复；CPU affine与原纹理projected计数不得混用。代码尚未跑这些检查，不能依据编译/码3/标签就写提速通过。

## 接手入口与命令

- 简短接手任务：`docs/t3-collab/R044-DSH-resume-2026-11-29.md`。
- R044主仓实际源：`krkr/system/qlie_abmp.ks`、`qlie_title.ks`。
- native实际独立仓：`D:/Dev/TsukiAndroid/krkrz_dev/src/core`；R044四个修改文件及一个新helper见`R044-GPT-WIP-manifest.json`。
- R044增量补丁：`R044-GPT-native-WIP.patch`；helper副本`r044-native/tsuki_title_projected_destination.h`。完整before在`.local/r044-gpt-before/`，不要按整个native仓reset/stash。
- R043补丁：`R043-GPT-native.patch`，为R043单独基线，不能与R044在制源混称。R043小RGBA证据`R043-blend-evidence.json`；可运行`python -X utf8 docs/t3-collab/r043_blend_check.py`，不要重跑历史回归脚本。
- 打包脚本`pipeline/build_r042_merged_apk.py`为公共实现；`build_r043_gpu_apk.py`、`build_r044_gpu_apk.py`包装候选。**当前native库和主仓源是R044 WIP，不要现在运行R043脚本覆盖已保存的code60包。** R044打包命令：`python -X utf8 pipeline/build_r044_gpu_apk.py`，先确认源与库已同步编译。
- native增量命令：`D:/Dev/TsukiAndroid/sdk/cmake/3.22.1/bin/ninja.exe -C D:/Dev/TsukiAndroid/krkrz_android/app/.cxx/Debug/4l2q2265/arm64-v8a krkrz`。日志`.local/r043-gpu-device/r044-native-build.log`。
- ARM输出：`D:/Dev/TsukiAndroid/probe/build/android/app/intermediates/cxx/Debug/4l2q2265/obj/arm64-v8a/libkrkrz.so`，现在是R044，未经过真机验收；不能当正式库或code60库。

## USB手机与操作注意

ADB：`D:/Dev/TsukiAndroid/sdk/platform-tools/adb.exe`。serial `4938daea`，实际型号2201123C/cupid、Android15，不能写成小米14/Android16。包名`local.tsukiotome.probe`。现安装code60，未安装code61；GPU偏好已恢复最初false，停在启动器。

资源在`/data/user/0/local.tsukiotome.probe/files/tsuki-integrated/`，`data.xp3`4206065114字节，继续复用。`run-as local.tsukiotome.probe`可以读该应用诊断文件。不要清数据或覆盖存档。正常覆盖安装使用`adb install -r <apk>`。

启动器：`adb shell am start -n local.tsukiotome.probe/jp.wamsoft.krkrz.TsukiLauncherActivity`。随后先`uiautomator dump`读当前“开始游戏”文字的bounds，再点击；界面会横竖屏重排，不能复用旧坐标。曾因布局变化误启动两次旧自动验收，已停止、清除本次继续运行标记；未宣称其完成或通过，不应继续旧71帧。相关本轮生成目录为accept下`R013-20261128-234245-correctness`和`R013-20261128-234736-correctness`，未擅自清理其他目录。

现有统计`upload_bytes`是signed32累计值，会溢出；已登记known limitation，不据它计算带宽。启动器说明文字仍带0.3.3，属已有展示小项。GPU默认关、完整RGBA/原参数与功能目标不放宽。

## dirty与协作

主仓已有DSH语音/头像/reader/audio/启动器及旧打包脚本dirty，native也有大量既有dirty。GPT只修改本轮明示文件，禁止add-A/reset/stash或提交整个native仓。用户提供的隔离zip已合入产物，不要顺便把这些其它dirty全装进去。

用户最新授权：GPU必要时GPT亲自实施、简单任务交DSH；现在用户要交接报告。当前无运行子任务；未重新派DSH或Gemini。若由主线程新派DSH，按T3先查能力、选实际可用DSH模型，一次一个writer；若本文件由DSH本人接手，直接实施，不再委派。
