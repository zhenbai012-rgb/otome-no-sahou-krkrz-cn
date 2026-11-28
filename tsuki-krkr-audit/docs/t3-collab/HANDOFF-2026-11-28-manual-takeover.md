> 历史交接，当前状态已被`HANDOFF-2026-11-29-GPT-to-DSH.md`及两份state覆盖。R043已真机接通GPU，R044在制交DSH；下文停止范围不覆盖最新授权。

# 人工接管：当前进度、剩余实现与源码入口

最新状态：F1曾派发Gemini，用户随后在子线程明确要求“取消，清理你的产出”。已独立核验两份native文件回到F1-before，新增helper/临时工作目录已删除；清理完成，无active writer，不重启。见`R022-S28F1-Gemini-cancel-review-2026-11-28.md`及证据JSON。当前实验lib已按回退源码重新链接，其身份记录在最新state，不等于code38内库。

下文为人工接管时的技术进度；其中“F1尚未派发”仅描述当时历史，派发与取消以以上最新状态为准。用户要求自行制作；自动派发停止。

## 实际进度

**标题樱花/合页的可感知提速尚未实现或验证。** 当前仍执行CPU eager qlieQuad，GPU打开阶段还有完整CPU输入成本，不能把编译、组件小图或安装包当优化完成。

已有可复用实现：

- 原纹理投影单节点GPU光栅/部分混合与小画布四通道等价证据；有序root primitive账本、条带绑定/闭合、GPU批消费。完整标题native/GLES窗口仍未验证，不能由小图外推。
- code38可玩实验升级包：真实GPU开关默认关、当前patch/native绑定、统计CSV与ZIP导出；依赖已准备v34媒体，不是最终独立完整APK。
- 同代CPU回放已接Finish可信GPU失败→shared_ptr holder→ReplayTarget→原纹理上传；GPT补实际生产header小图测试，原纹理-only、跨两条带、Copy/Blt完整RGBA相同、单node一次光栅、坏输入/异常不发布和holder控制通过。测试用薄bitmap/TJS外壳和core C模板，不是ARM窗口运行。

尚未有任何deferred叶返回码3或真实CPU调用减少。S28F没有生产改动，不计进度；F1只是把下一项缩小为可实施的目的Layer安全持有和CPU物化。

## 还剩的主要工作

1. **安全目的Layer/物化入口（F1）**：从真实param[0]持有完整tTJSVariant，复制构造自动AddRef；每次物化重新IsValid/NativeInstanceSupport、MainImage/尺寸/存储身份校验，调用原CPU核并Update。不能保存可解引用的悬空Layer指针。
2. **第一次真正省CPU**：增加明确deferred返回码，正确准备节点尺寸/dirty签名，跳过被替代qlieQuad；未消费、Abort/关闭/截图/context变更都必须物化；未知Draw/不可信账本还需Show前有界原生CPU重绘，不能只靠可信账本回放。此部分仍是核心开发，不是小修收尾。
3. **扩大与标题验收**：先证明一叶成功与所有失败回退，再扩展支持的projected花瓣，保留CPU affine fallback；完整标题RGBA/事件、缓存与资源生命周期、真实GPU命中和帧时间分布检查。现有GPU上传/单op绘制还需按实际瓶颈优化，不能保证接通就达到目标。
4. **合页复用**：将成熟路径接到原合页motion/P_Light/P_Sakura，保留时钟/随机/层序/混合/事件；合页目前没有GPU成品或手机收益。
5. **交付与真机**：两设备Android16验证；最终完整资源单APK装配/身份/签名/16KB及相关功能验收。当前小升级包不等于最终交付，PC中文版完整1:1也尚未整体验收。

工程量不能诚实表示为“只差几行/已完成某百分比”。标题后端仍有数个核心实现与设备验证环节，合页及最终交付另算；按数天级开发与验证风险安排更现实，精确排期需先跑通真实窗口并解决安全defer。

## 当前可玩包

`E:/tsuki-r022-s28d-1/TsukiOtome-Android-0.3.6-r022-s28d-Upgrade.apk`

code38；48,980,159 B；SHA256 `9604e5674cf1d0a99a8fe775ec0d6fd7aca4f5bfb839a4ef046767e9801c2c45`。同签名覆盖安装、复用v34 media。它**不含后续E1源码全部改动**，也不是提速版。

## 接手先看

- `R022-S28F1-task-dsh-2026-11-28.md`：下一项最小实现，尚未派发。
- `R022-S28F-review-2026-11-28.md`：为何F未实施，以及实际可用TJS引用/Layer API。
- `R022-S28E1-review-2026-11-28.md`、review-evidence、reviewed-native-manifest：最近有效CPU回放与精确源基线。
- `r022s28e1/review.py`：可运行的小图/holder复核；原始结果`.local/r022s28e1-review/`。
- `R022-S28D-reviewed-artifacts.json`：code38实际包身份；不要用DSH-original包的旧清单。

## 主要源文件

主仓：`tsuki-krkr-audit/krkr/system/qlie_abmp.ks`（emitQuad/登记/CPU raster）、`qlie_title.ks`（Arm/capture/关闭/状态）、`android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java`（开关/导出）。

native独立Git仓：`D:/Dev/TsukiAndroid/krkrz_dev/src/core`。重点`common/visual/LayerIntf.cpp`、`tsuki_title_gpu.h`、`tsuki_title_root_capture.h`、`tsuki_title_root_replay.h`、`sdl3/visual/SDLOGLDrawDevice.cpp`。GPU实验源是既有dirty+本轮未提交源，**根仓commit不会自动包含这些native修改**；精确patch/manifest在主仓docs中。

交接前根仓HEAD `e83ef36d07b8e5ce06987b9a2ef83cb4edb0b6c8`。当前另外存在启动器/语音/reader/faces/audio/打包脚本等未提交改动及旧S12 WIP；未将它们视为本轮GPU成果，也未覆盖、暂存或提交。不要reset/stash整个工作树。

## 构建入口

薄Java/资源/预编译库工程：`D:/Projects/tsuki-otome/.local/r022s28c-project`；JAVA_HOME=`D:/Dev/TsukiAndroid/jdk/jdk-21.0.13+9`，GRADLE_USER_HOME=`D:/Dev/TsukiAndroid/gradle-cache`；`gradlew :app:assembleDebug --offline --no-daemon --no-watch-fs`。需先按实际新源码重建小patch/同步Java/native，不要直接装配旧assets。

native增量缓存：`D:/Dev/TsukiAndroid/krkrz_android/app/.cxx/Debug/4l2q2265/arm64-v8a`，ninja在`sdk/cmake/3.22.1/bin/ninja.exe`；只编受影响TU/link，避免公共CMake/json重配、clean和媒体复制。默认输出lib是**未验收实验库**，不是正式CPU库，不得误覆盖正式交付。

本交接后不再自动实施或派发；用户明确要求恢复时再按真实state/工作树核对。
