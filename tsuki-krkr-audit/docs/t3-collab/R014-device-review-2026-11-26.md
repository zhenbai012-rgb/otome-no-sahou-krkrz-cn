# R014 小米14真机复核：完整等价，A收益不足，转B

GPT，2026-11-26。裁决 **A_BELOW_10_PERCENT_KEEP_FALSE_MOVE_B**。用户确认实验开关关闭能进入正常标题；一次自动正确性→fixedab串联与导出有实际数据。A不默认开启，不重测/微调planned，当天进入B生产实验。

## 实际输入与独立复核

原件 `D:/TsukiOtome-R013-Acceptance (1).zip`，319883294字节，SHA256 `62b35b4ab9a8c8793af8245f51c7b7f32f17d2dc86a56aa66305cf05362fef59`。文件名/目录沿用R013，但device.json/运行记录明确是v34 `0.3.2-r014`，APK `020e4f9bebb3d25898bd8081ab551a017e87cac82d0ac34bd5199f8f1b64434c`，与交付相符。小米14 / Android16 API36 / page4096 / arm64。

只读脚本 `R014-device-check.py`，输出 `R014-device-evidence.json`；没有启动引擎、重新测量或展开复制整份ZIP。以`accept/`为唯一canonical运行，`internal/tsuki-integrated/accept/`是重复导出，核对后不重复计数。实际完整解码71对PNG到1280×720 RGBA，逐像素全通道比较，71/71零差异、最大RGBA差均0；39种不同RGBA画面。完整7份trace按长度解析，71帧/142侧节点、时钟、事件、声音语义与计数全相等，包含开关交替、revision替换、seek、取消。两个run均cleanup终态planned/owner/temp/single/screen为0，checkpoint均到exit且EOF自洽。

另完整解码c4的12张控制图，逐点确认revision1匹配原图控制、revision2匹配替换图控制，6点全部成立且控制图确有差异；排除A/B同时使用旧图而假等价。

实际日志按dispatch分离PID27077（correctness）与28466（fixedab），分别1755/842行；各自唯一SD_END ok=1、无SD_FAIL或引擎异常头。普通开始游戏PID17896的AfterInit缺请求异常被捕获，用户实际到标题。导出未提供明确进程exit status，不能伪造EXIT_SELF/0；该缺项如实记录，不延伸日志返工。手机内存接口memory=-1，unsupported，不填0。

## 同轨迹耗时独立复算

12 pass /1062逐点记录；正式ABBAABBA，A/B每pass同一100点0–3000ms数组，drift31点，每点一次render；逐点n/anim与预先数组一致，逐点耗时和pass sum一致。四对固定配对如下，未另配对或挑样本。

| A pass / B pass | A render总ms | B render总ms | 降幅 |
|---|---:|---:|---:|
| 1 / 2 | 3599 | 3225 | 10.3918% |
| 4 / 3 | 3105 | 3210 | -3.3816% |
| 5 / 6 | 3321 | 3102 | 6.5944% |
| 8 / 7 | 3491 | 2986 | 14.4658% |

4对B/A几何平均降幅 **7.2474105169%**，3/4对改善，未达10%门槛。前后A drift中位61→62ms，漂移 **1.6393%**，不触发重测。正式样本合并p95 A70.05/B62ms，仅辅助，不替代主指标。此为固定工作量render成本，不是自然3秒FPS。

每个正式pass：A/B raster5379、resize5051、pixels24407455、loads0一致，仅planned0→108；cache恒4428836B，释放账本干净。手机RSS未导出，因此不能单凭memory=-1宣称全面内存通过。即使像素/事件成立，收益仍不足，故不需要为缺字段再修工具或重复手机运行。

## B的具体选择

现有emit/emitQuad已检查尺寸并缓存精确qSignature/source/revision，简单重复加同类缓存没有依据。读取真机c1原trace重建局部投影的只读估算：1179可见节点中，同slot精确复用28次，扩展到owner范围仍约28；该估算来自序列化矩阵，不当作运行期命中率或分段性能测量。

选择单一B候选：**按尺寸复用既有owner.nodes中的未使用图层**。在每帧保持原绘制顺序/逻辑node id，从同一owner未占用的旧图层中优先取目标精确w/h者，必要时交换数组槽；原光栅/签名/clear/合成逻辑不改。目标是减少真实setImageSize→新位图分配/保留旧图复制，不扩大位图、不增加像素缓存、不改native/GPU。现有native源码可见SetImageSize→ChangeImageSize→SetSizeWithFill→SetSize，每次变尺寸创建新bitmap并按keepimage拷贝；这个成本位于随即被全清零/重绘之前。

B须默认false，A在baseline/candidate两侧均false；先证实真实resize减少，再完整RGBA/事件与固定轨迹≥10%、RSS/节点像素内存/资源无回退。未达标保留false并停止该候选，不再微调A或换多个B算法。R015详细任务落盘后直接委派DSH；用户不用重测本次ZIP。
