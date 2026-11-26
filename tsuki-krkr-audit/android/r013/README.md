# R013 隔离 Android 构建输入（可复现）

本目录只保存本轮**应用在用户 native 工作树之外的窄变更**，不包含 native 源码。
原 `D:/Dev/TsukiAndroid/krkrz_android` 树保持只读；实际构建使用隔离副本
`D:/Dev/TsukiAndroid/r013-android`（由该树复制 Java/res/manifest/gradle，排除
`app/src/main/cpp`、`.cxx`、`build`、`.gradle`）。

## 与原树的差异

1. `app-config.json`
   - `applicationId=local.tsukiotome.probe`（沿用正式 0.3.0 包名）
   - `versionCode=33`、`versionName=0.3.1-r013`
   - 无 `cmake` 段；`assetPack` 仅复制 core resource 与 `android-res` overlay。
2. `app/build.gradle`（见 `app.build.gradle.r013`）
   - 删除 `ndkVersion`、`externalNativeBuild`（CMake 块以 `if (false)` 保留审计），
     `prefab=false`。
   - native 三库来自 `app/src/main/jniLibs/arm64-v8a/`，直接取自已验证的
     `TsukiOtome-Android-Probe-0.3.0-integrated-debug.apk`：
     `libSDL3.so 2358640 / d7a17c37…`、`libc++_shared.so 1253544 / cd617628…`、
     `libkrkrz.so 15826576 / e024ffef…`。本轮不重编 native。
3. `AndroidManifest.r013.xml`
   - 新增 `jp.wamsoft.krkrz.ShutterAcceptEngineActivity`，`android:process=":shutteraccept"`，
     使验收 fixture 的 `System.exit()` 只结束独立进程，启动器存活并可串联
     correctness → fixedab → 导出。普通游戏仍由 `KrkrzActivity` 主进程启动。

Java 源文件（同时提交在本仓库 `android/java/jp/wamsoft/krkrz/`）：

- `TsukiLauncherActivity.java`：候选开关“合页优化（实验）”（默认关）、一次自动验收、
  结果导出；正常开始游戏保留。
- `ShutterAcceptEngineActivity.java`：独立进程引擎宿主。
- `AcceptanceResultTail.java`：有界读取大结果文件时保留文件头编码及UTF-16对齐；与启动器一起复制进隔离工程。

GPT复核后的交付仅使用 `E:/tsuki-r013-20261126-2/`；候选staging为 `D:/Dev/TsukiAndroid/r013-stage`（媒体只硬链接）。目录1保留为未接受历史产物，不用于安装。复核及真机步骤见 `docs/t3-collab/R013-review-2026-11-26.md` 与 `R013-device-steps-2026-11-26.md`。

## 构建命令（本机实测）

```powershell
$env:JAVA_HOME='D:\Dev\TsukiAndroid\jdk\jdk-21.0.13+9'
$env:GRADLE_USER_HOME='D:/Dev/TsukiAndroid/gradle-cache'
$env:PROJECT_DIR='D:/Dev/TsukiAndroid/r013-android'
$env:KRKRZ_BASE='D:/Dev/TsukiAndroid'
cd D:/Dev/TsukiAndroid/r013-android
D:/Dev/TsukiAndroid/gradle-cache/wrapper/dists/gradle-9.3.1-bin/b72xasweu654fclpst9ions07/gradle-9.3.1/bin/gradle.bat --no-daemon assembleDebug
```

Gradle 9.3.1 wrapper 的 `distributionUrl` 指向不存在的本地 zip；使用已解压的同一
发行版可直接构建。产物：

`D:/Dev/TsukiAndroid/r013-android/build/android/app/outputs/apk/debug/TsukiOtome-Android-R013-0.3.1-r013-debug.apk`

随后由 `pipeline/build_r013_apk.py` 流式嵌入正式 data.xp3/patch.xp3、16KB 对齐、
签名并核验。正式 4.25GB 原件
`D:/Game/TsukiOtome_Android_Full/0.3.0-integrated/TsukiOtome-Android-0.3.0-Full.apk`
未覆盖。

## 边界

- 该隔离工程只复用已验证 native 库，不引入 R010/R011 probe。
- 不安装到设备、不改用户设备或存档；Android 真机结论必须由用户实测。
