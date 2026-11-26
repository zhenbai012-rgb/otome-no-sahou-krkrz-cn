# R013 小米14回传：共同启动链失败

GPT，2026-11-26 19:25左右收到回传并只读解析。裁决 **DEVICE_BOOT_FAILED_BEFORE_QABMP**。撤回R013可玩候选的继续安装请求；不构成A算法失败，也没有手机收益结论。planned保持默认false。

## 原件及事实

- 用户附件：`C:/Users/27828/.t3/userdata/attachments/26424315-2d0b-41e5-bb94-a2ef253127e3-580361a7-a458-4e62-97ec-cb180c3e719e-zip.zip`
- 395026字节，SHA256 `820c1209a7d8e8608eec38acacf0c5255ad4cd0e6f97ada5b9b4515addd2fcb8`。
- device.json：小米14 23127PN0CC / Android16 API36 / page4096 / arm64，版本33；APK hash `c9fd50819b161532f0ca863c4dcbd8402ef93abc4839746dd18e8da1ff774498`，与实际交付完全一致。ready.json绑定media与patch亦符合交付版本。
- 用户报告：正常开始游戏，无论实验开关开关均闪退到桌面或启动器。ZIP仅含correctness请求，没有结果trace/PNG/benchmark。不能给正确性/性能PASS。

## 可定位的原始错误

`logcat.txt` 2026-11-26 19:20:26.262–.263，PID3839 / TID9077，验收进程：

```
==== An exception occured at startup.tjs(4)[(top level script) global], VM ip = 89 ====
#(4) global.TsukiTouchInput=true;System.drawThreadNum=4;Debug.logLocation=System.dataPath;if(global.TsukiLogToFile===true)Debug.startLogToFile();
00000089 gpd %2, %1.*13 // *13 = (string)"TsukiLogToFile"
未找到 Member "TsukiLogToFile"
trace : startup.tjs(1)[(top level script) global] <-- startup
```

字体三文件在此前已实际载入，没有Font.addFont失败证据；之后引擎`Finished main function`并退出Activity。11月15日其他PID的SIGABRT是旧日志；MIUI ContentCatcher反射报错也不能替代此明确TJS启动异常。

GPT从实际R013 APK反解patch.xp3的startup.tjs，确认同样第4行，没有typeof初始化/guard。发生于Initialize/AfterInit/first.ks/QABMP之前，普通游戏与自动验收共用此入口；这能解释开关两态均失败，但日志中可直接证明的是本次验收启动。

## 复核缺口与下一步

R013曾明确记录没有用实际Android bootstrap做主机启动，实际验收却沿用Windows startup，未覆盖共同入口的缺省全局变量读取。该宿主证据不能支撑手机可启动结论。没有把Font.addFont无法在Windows运行作为检查其后脚本语义的理由，应将实际Android启动前缀在可控、最小platform差异下运行，并保持本次缺省变量负例。

R014交DSH修复实际生产启动链，仅处理这个启动阻塞及直接相关的独立engine退出/普通启动路径，重出含完整资源的候选；不动planned算法/native/画质/时长，不回到纯工具轮。生产源码需要可追踪的启动默认值/guard实现，实际APK反解确认。手机收益未测不据此淘汰A，不要求用户继续装R013/5007。
