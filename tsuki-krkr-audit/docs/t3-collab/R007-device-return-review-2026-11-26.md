# R007小米14回传复核与进度说明

GPT，2026-11-26。裁决：**DEVICE_PIXEL_TRACE_EQUIVALENCE_CONFIRMED_LOGGING_INCOMPLETE**。实际设备数据已越过R006的18对停点；不能签成严格全项通过，更不是性能优化完成。

原ZIP：`E:/app/uuyc/GameViewer/Download/TsukiOtome-ShutterDiag-R007-23127PN0CC.zip`，134024495字节，SHA256 `91275cfd22c3d8899ffa583df7b9e5285ec5ba513c06dbea781eeb4f39c11ef1`。156项、展开142008836字节，逐文件收据全部匹配。只读原件，安全解包位于`D:/Dev/TsukiAndroid/shutter-android-diagnostic/device-imports/R007-return-xiaomi14-20261126`，带来源marker；旧导出不改。

## 本次真机确证

- 实际为5003/R007-0.1，不是后来交付5004/0.2。APK SHA、内置identity、源码/资源/native指纹与真实5003 APK完全对应。0.2只修checkpoint字段，不据版本差异要求重复正确性。
- 最新run为20261126-135737，小米14/23127PN0CC、Android16/API36、arm64、4096字节页。完整6 case、62帧、62对原始1280×720 PNG、6控制组；当前validator重读像素与trace，节点8298、时钟124、事件46、声音22，A/B等价。GPT另外用Pillow/numpy逐对重算全部RGBA：62/62对diff_pixels=0、max_rgba全0。39种不同图像，不是常量黑图。对隔离owner子树的结论不能扩大为最终游戏所有底图/混合/上下层还原。
- 264条checkpoint到stage=exit/done=62/62，begin→exit为97453ms；包含截图/PNG/trace写出，是诊断采集耗时，不是3秒动画运行耗时或手机FPS。原生文本往返成功；SD_CLEAN owners/temps/singles/planned均0、muted=1；SD_END ok=1、SD_EOF齐全。
- raw ApplicationExitInfo记录13:59:41.423 EXIT_SELF/status0，对应本次13:57:37请求之后124.423秒，且没有中间其他run，支持本次真实正常退出。没有把旧退出回执套进本次。
- 用户本次未另行确认屏幕显示过程，故只确认采集完成及实际像素/语义，不擅自宣布肉眼黑屏反馈已撤销。

## 仍缺的证据

strict correctness仅报`console: missing complete console log`。ZIP既无引擎console也无console-source，不能排除未记入fixture的宿主异常。Java当前找不到文件就静默return，尚无搜索/启用错误回执。不能用SD_END或新造空日志补通过。

ZIP另含R006的083831旧基准，顶部identity却为R007；validate_export据真实旧request正确拒绝build/data mismatch。这是导出混版本归属问题，不是本次62帧不同。旧基准并非新R007基准，不能拿来作本次收益决策。

strict=False诊断解析返回ok/complete=true但device_pass=false；它仅用于分离本次缺日志以外的失败，不能作为严格验收。当前帮助/注释宣称allow-incomplete使complete=false，与实现不符，R008一并小修。

## 到哪一步、为什么耗时

已有0.3.0全内容单APK候选及历史包校验；280源剧本/41882阅读单元是范围证据，并不等于全路线通关和PC中文版逐项还原。本轮从R001到R004主要收口可信主机测量；R005到R007制作并返修手机采集。现在首次有小米14完整正确性图像与语义，尚未有同版本、完整日志支持的手机性能决策。

此前计时混入快照、失败门禁漏判，实施回报PASS经独立复核仍须返工；Android又出现启动UI污染、低效文本BMP写出、写失败后idle无终态及日志遗漏。这些是实际工具缺陷，增加了返工；不能都归因于目标严格。GPT应承担测试边界前置不足和用户测试成本的管理责任。后续只补确证缺口，不再为小记录变更重跑62帧或重复Windows收益测试。

游戏卡顿与诊断黑屏/久等分开：当前生产粒子路径逐粒子在TJS做随机/采样/数组与矩阵，再走emit/qlieQuad CPU位图及后端合成上传，存在大量每节点工作。源码证明这些工作存在，但没有有效分段手机数据，不能确认CPU采样、CPU光栅或上传谁占主导，更不能宣称GPU已满或改GPU必好。生产planned仍false，本轮没有将性能候选装进正式包，因此旧正式包卡顿没有理由因诊断工具修复自动消失。

剩余顺序：补最小日志/导出归属→手机无截图基准及必要分段→只选一条S/R/C优化路线→正确性/真实场景混合与两设备相关验证→递增完整候选→全功能/全路线缺口核实及小米14/平板验收。历史未映射指令、菜单/存读、Skip边界等必须届时读源码核实，不能直接把旧数字算成新增未完成工作。

R008只补日志与归属、给出下一次手机基准采集包；保留本次62帧为有效像素证据，不要求用户现在重跑。独立脚本与逐对证据见同目录R007-device-return-review.py / R007-device-return-evidence.json。复核零引擎；一次脚本误用result decoder读progress终止，改为UTF16读取后完成，没有修改被测数据。
