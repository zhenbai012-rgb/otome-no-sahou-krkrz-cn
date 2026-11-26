# R006 小米14首次真机导出：正确性未完成，进入R007定向修复

用户确认小米14/Android16：正确性检查一直黑屏，3秒基准有画面。原ZIP保留在附件目录，解包只写带marker的 `D:/Dev/TsukiAndroid/shutter-android-diagnostic/device-imports/R007-xiaomi14-20261126`。附件路径/SHA见R007-device-evidence.json/source，逐文件hashes全部核对通过。实际APK SHA与已交R006完全一致；型号23127PN0CC、Android16/API36、4096字节页；manifest刷新率120Hz，运行请求60Hz，这两项是不同采集时点，不自行认定失配。

实际两次run（不要按聊天顺序假设运行顺序）：

- `20261126-083831` benchmark：有result.trace.bmp，12pass/663帧、两组ABBAABBA、SD_CLEAN与SD_END ok=1；System.renderStats supported=1/effective=1且observed。没有console和process回执，不能据END反推出真实退出状态。
- `20261126-083942` correctness：无result、无trace归档、无终态，仅首case的00..17共18对PNG；对完整RGBA独立比较，17对相同，00首对不同。首A图有底部系统按钮和粉色标题控件，首B黑底且无同一UI；后续如06_A确有标题樱花画面。图片不全黑不代表用户屏幕显示正常，更不能据17对相同宣称正确性通过。

额外已定位的协议缺陷：实际 `SD_PLATFORM platform=android openGLES=320 os=Linux 6.1.138-android14-11-g0c3d559bcd85-ab14529422 processors=8 exe_bits=64` 含空格OS字符串，严格字段解析把内核版本当无等号字段。debug strict=False解析只报此一失败；保持原始错误，不放宽严格解析来强行通过。需要编码字段并向后明确解析旧R006的OS段。

定位方向（尚非根因结论）：capture两侧仍分callback、系统UI尚在启动状态，首帧A/B很可能混入不同启动UI；结束capture后root立即隐藏，实际呈现时可能没有可见动画，吻合黑屏但仍须追代码确认。尾部18对之后缺3001ms帧及trace，可能停在最后采集或文本BMP归档；现有writeText按每3字符调用一次fillRect，约百万字符归档会产生大量脚本/native绘制调用，且无阶段持久进度，不能凭导出确定卡点。

本机源码已找到现成TJS Array.save原生文本写出：core/common/tjs2/tjsArray.cpp的save使用TJSCreateTextStreamForWrite（约386行起），有机会替代逐像素编码，无需新增native接口。此为已读源码线索，尚未运行验证。日志路径也需实际核查，core/common/utils/LogCore.cpp在TVPLogLocation下追加文件名；不能假设一定在Java当前查找的root/krkr.console.log。

结论：**DEVICE_CORRECTNESS_INCOMPLETE_WITH_FIRST_PAIR_DIFF**，基准是实际采集观察，暂不作收益/路线决策、不启用planned。R007优先修测试设施采集/就绪/进度/导出；不把未知问题当生产算法差异修复。用户暂无需重跑或测平板，先交修正小包给GPT复核。
