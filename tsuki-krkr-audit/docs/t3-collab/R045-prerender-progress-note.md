# 预渲染方向：进度存档（未实施，留给后续轮次）

用户方向：把标题动画"提前绘制"，播放时像放视频一样直接出帧。本轮按用户要求**暂停实施**，只把可行性调查与结论存档。

## 已确认的事实

1. **标题每帧都是全量重绘，且不是版本号造成的。**
   我把 `paint`/`emit` 里"无 qRevision 的源"的版本回退从 `System.getTickCount()` 改成常量（新增 `QABMP.sourceRevision`），测下来光栅数几乎不变（帧 180：6840 vs 6768，帧时 12310 vs 12194 ms）。
   → 原因是每个节点的**变换**每帧都在变，签名必然每帧不同，所以"静态背景只在首帧画一次"这条路走不通。
   该改动**已回退**（无收益、且对场景里其它 ABMP 渲染器有未验证风险）。
2. **TJS 侧不是瓶颈。** 新增 `msrender`/`mstick` 统计后实测：每帧 `QABMP.render` ≈ 0–1 ms，整个 tick ≈ 0–1 ms；而每帧墙钟 63–85 ms。
   → 开销在 native 绘制/呈现路径，不在 ABMP 求值与节点光栅。
3. **原版 ABMP 自带循环段。** `QABMP.normalizeTime` 注释与实现表明 motion 头 +2C 是 repeat end、+30 是 repeat start，`time` 会被取模；也就是说"烤一个周期再循环播放"在数据层是成立的。
4. **鼠标视差是烘进 motion 轨道的。** 轨道里出现 `268435456`/`268435457`（0x10000000/0x10000001），由 `QABMP.value` 解析成 `values[0]`/`values[1]`（标题每帧用 `q.mouseX` 传入）。不是整体平移，而是逐层参与求值 → 烤成视频只能固定一个鼠标位置，会丢失视差，属于可见的保真度损失（项目规则下不可接受，除非产品明确同意）。
5. **整帧缓存内存不可行。** 1280×720×4 = 3.7 MB/帧：
   - 60 fps × 1 s = 221 MB；15 fps × 6 s 循环 = 333 MB；
   - 只烤花瓣节点（约 200×120 ≈ 96 KB/个，约 40 个/帧）一个 6 s 循环也要 ~500 MB。
   设备端图池总共 512 MB，所以"帧缓存"必须压缩，也就是真的要走**视频文件**。
6. **视频路线的已知阻碍：**
   - 宿主没有 ffmpeg（本轮实测 `Get-Command ffmpeg` 为空），要另找编码器（或写 Media Foundation 脚本）；
   - 引擎 Android 播放走 `external/movie-player` 的 `AMediaExtractor`+`AMediaCodec`（mp4/webm 可播），`app.cpp` 也认 `*.mp4;*.webm`；片源需要外部生成后塞进 patch.xp3；
   - 视差（见 4）与"标题从打开时刻起算的时间轴"要一起解决才能无缝循环。
7. **附带发现（与 GPU 无关的 CPU 热点，可单独做）：** `cpu_resize` 约 15–36 次/帧（花瓣包围盒每帧变化触发 `setImageSize` 重建位图）。不是帧时主因，但属于纯浪费，可用固定上限尺寸 + 只改位置/裁剪消掉。

## 如果以后要做，建议的最小可行路线

1. 先在 TJS 侧加"按 (time 量化, mouse 量化) 取帧"的缓存层，只对**标题背景**生效，验证观感；
2. 若接受"固定鼠标位置"，再用宿主编码把同一段循环导出为 mp4/webm（先确认编码器），放进 patch.xp3，作为背景视频层播放；
3. 按钮/NEW 图保持实时层；保留现有 CPU 路径作为配置回退（默认关闭视频）。

## 相关代码入口

- `krkr/system/qlie_abmp.ks`：`normalizeTime`、`samplePlan`/`scalar`、`paint`、`emit`/`emitQuad`、`stats`
- `krkr/system/qlie_title.ks`：`QTitle.tick`（`bgElapsed`、`values`、`QABMP.render`）、`cpuPoseForCapture`
- `tsuki_title_gpu.h` / `SDLOGLDrawDevice.cpp`：根捕获、ledger、Renderer（纹理上传与合成）