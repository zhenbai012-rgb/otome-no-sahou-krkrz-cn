# R008小米14基准复核：完整数据可用，进入成本定位

GPT，2026-11-26。裁决：**DEVICE_BENCHMARK_PROTOCOL_ACCEPTED_PERFORMANCE_INCONCLUSIVE**。手机采集/日志/退出链首次齐全，可结束本轮工具修复；planned仍false，不选S/R/C，不用不同时间轨迹的总耗时比例宣布提速。

## 来源与完整性

原ZIP `E:/app/uuyc/GameViewer/Download/TsukiOtome-ShutterDiag-R008-23127PN0CC.zip`，134053537字节，SHA256 `8c2022085092b28f5fb0eb1cc291cbb5cfb23f10cb72d5851e11aca91d5123b7`。164项/展开142292128字节，163份逐文件收据全部吻合；实际5005/R008-0.1/APK hash及内置identity与已交APK完全相等。原件未改。

只解出当前run及console/metadata到 `D:/Dev/TsukiAndroid/shutter-android-diagnostic/R008-android-20261126-1/device-return`，带来源marker；不再复制ZIP内旧R007的130MB图片。旧正确性仍在原ZIP和此前导出中保留。独立脚本R008-device-review.py、证据R008-device-evidence.json及该目录benchmark-raw.csv可复算，复核零引擎。

当前run `20261126-151152`：小米14/23127PN0CC、Android16/API36、arm64、4096页、1280×720。request60Hz与导出时display120Hz是不同采样时点，不把它们强行改成一致。manifest正确把R007 run排除为旧构建，原始文件仍保留，当前run独立验证。

当前strict validator返回ok/complete=true：12pass、923条逐帧数据、2预热+前漂移+8正式ABBAABBA+后漂移、原始sum/行数/时间/负耗时/清理/日志/checkpoint/输入均成立。最终planned/owners/temps/singles均0，muted=1，资源formal loads=0，cache稳定。memory=-1为unsupported，不能宣称RSS/内存已验证无回退。

## 真实日志与退出

815行logcat/123723字节、SHA 97d5f1f16745f692f07639c24ef4f3d9b3178e0eefc3237e1435aeee45176feb。原始PID22681，514条SDL引擎行/467条非SD行；SD_BOOT与SD_RUN_BEGIN各一并绑定run/mode，12个pass开头/结尾、SD_CLEAN/SD_END齐全，无截断声明。真实设备已证明本应用可以读回自己的引擎logcat。

日志包含MIUI SettingTrigger的mContentExtensionEnabled/NoSuchFieldException，发生于引擎启动前、tag不是SDL，属于系统框架兼容性日志；不删原件，不称整份logcat“零异常”。未发现对应TJS终止或夹具错误，strict规则无失败。OpenGLError.cpp:InitGLES是源文件名，实际行内容为Loaded GLES 3.2，不按文件名误判GL错误。

ApplicationExitInfo原历史与request交叉核对：本次请求精确15:11:52.605，退出15:12:57.298 EXIT_SELF/status0，随后另一USER_REQUESTED条目为额外候选，未覆盖最早退出。源码window_start只使用秒精度15:11:52.000，但选中退出远在精确请求之后，本次无歧义，不为理论精度尾项重新打包。console-source.capture_exit_code=-999是重开时复用已归档日志后重写来源的元数据限制，不是引擎退出码；不据它声称logcat命令exit0。原始内容/首尾/哈希和系统进程退出成立，元数据限制保留。

## 独立复算与可支持的结论

- 前后漂移A单次render中位65与67.5ms，差3.84615%，未触发10%漂移重测，不再要求用户重跑。
- 正式A各pass帧数96/86/88/84，B为86/93/90/92；每个配对的实际anim_ms序列均不同。总耗时比和笼统每帧中位均受“慢时少采样、尾段轻时多采样”影响，不能套主机固定工作量3/4规则认定收益；本轮不再微调planned、不宣告永久淘汰。
- A正式样本按动画时间区间分组：0–1000ms有52次，中位69.5ms、max118；1000–2000ms有83次，中位38ms；2000–3000ms有219次，中位3ms。支持前段工作大幅超过16.7ms帧预算，尾段轻；不是整场景FPS测量。图见R008-device-render-cost.html。
- 正式每pass累计render约1780–1897ms；已有texUploadUs累计差约30–42ms。两者并非同一嵌套互斥阶段，不能相减当residual，upload耗时也不是GPU执行时间。但目前没有“GPU上传调用耗时占主要成本”的证据。真正CPU qlieQuad、数组/矩阵、分配/resize与图层合成各占多少仍未知。
- formal大量raster/resize（每pass约2405–2813次raster、2338–2687次resize）是可追的具体调用链；不能仅按次数确认哪项最耗时。
- 从SD_BOOT到SD_RUN_BEGIN约31秒，是启动/标题就绪期观察，不混入正式pass、不据此改原时长或绕过就绪；标题启动耗时另记后续性能范围。

## 已做的成熟实现源码对照

按用户建议实际读取并固定两份公开一手源码，确切commit/原件SHA/绝对路径见device-evidence.source_comparison及 `source-comparison/sources.json`：

- Kirikiroid2 `d1c2b1259423542c893e0b65eaeb46c848848f2b`，RenderManager_ogl.cpp的OperateTriangles/OperatePerspective，前者通过纹理、顶点及glDrawArrays绘制，后者将quad映射至三角形路径。链接：https://github.com/zeas2/Kirikiroid2/blob/d1c2b1259423542c893e0b65eaeb46c848848f2b/src/core/visual/ogl/RenderManager_ogl.cpp#L3760
- Ren'Py `28cae7246ebdd3e80c566a1f72d64f4f69e2bf35`，gl2shader.pyx的Program.draw先upload mesh buffers、设置原混合状态，再draw_mesh_elements。链接：https://github.com/renpy/renpy/blob/28cae7246ebdd3e80c566a1f72d64f4f69e2bf35/renpy/gl2/gl2shader.pyx#L680

本项目生产emitQuad则把投影四角交CPU qlieQuad写每节点位图，再交现有SDL/OGL后端；后端已有staging/union/稀疏上传fallback。这是架构区别，足以列候选方向；尚未证明直接替换能保持QLIE的三角拆分、仿射UV、半像素、整数混合和存档合成。Kirikiroid2的Perspective用变换矩阵，不能因名字相似直接替换原仿射三角形。先成本分段再选S/R，不重造现成上传合并，也不复制其他引擎算法或忽略许可证。

R009先完成成熟实现的适用性/调用成本映射和最小可执行分段方案，检查已有native计数与时钟能力；没有足够探针前不改生产或新打包，不要求用户为工具重跑。本次手机基准范围已接受；完整PC还原/正式包/平板、内存、GPU执行/呈现均未扩大为通过。
