# R014 隔离 Android 构建输入（v34）

复用 R013 已验证的隔离工程 `D:/Dev/TsukiAndroid/r013-android`（Java/res/manifest/gradle，
不含 native 源码、`.cxx`、`build`、`.gradle`），只替换本目录的 `app-config.json` 和
`android/java/jp/wamsoft/krkrz/ShutterAcceptEngineActivity.java`：

- `versionCode=34`、`versionName=0.3.2-r014`、`baseName=TsukiOtome-Android-R014`；
- 包名仍为 `local.tsukiotome.probe`，签名仍用正式 0.3.0 同证书；
- 三库 native 仍取自已验证的 R013 `jniLibs/arm64-v8a`，本轮不重编；
- 独立验收 Activity 在 `onDestroy` 结束 `:shutteraccept` 自有进程，原因见
  `docs/t3-collab/R014-report-2026-11-26.md`（启动异常时 Activity 被销毁但没有
  `System.exit()`，启动器按进程存在性等待会卡住 correctness → fixedab 串联）。

构建后由 `pipeline/build_r014_apk.py` 流式嵌入 `D:/Dev/TsukiAndroid/r014-stage/`
的 `data.xp3`/`patch.xp3` 并验签；正式 0.3.0 交付和 R013 失败实包不动。