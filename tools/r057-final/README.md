# r057 最终版 · 可复现源码包

这个目录是**给未来修改用的**：所有最终生效的脚本、引擎改动、构建脚本都在这里。
二进制素材（`data.xp3`、`title_main.mp4`、APK）不进 git，见文末「素材从哪来」。

## 目录

```
scripts/system/            最终生效的三个脚本（UTF-8，从 r057 patch.xp3 抽出）
    qlie_title.ks          视频标题：vomLayer 视频层 + 六按钮 + 缩放 + 点击跳过 + 硬失败
    sysbuttons.ks          底部按键布局（按文本框是否真的显示选原点）
    config.ks              设置页：署名行（CFGCreditRow）+ 金边背景框 + 点击开浏览器
build/                     构建脚本（按阶段命名，最新版优先）
    xp3_repack.py          流式 XP3 重打包/注入（可处理 4.2 GB）
    xp3_extract.py         流式 XP3 抽取
    build_patch_r056.py    打 patch.xp3（脚本+影片）
    build_data_r053.py     打测试数据集 data.xp3
    build_full_patch_r054.py  全量游戏的 patch 注入
    pipeline_r053_apk.py   打 APK（小包，替换 libkrkrz.so）
    make_apk_r053.py       早期 APK 打包
    build_r057_direct_v2.py   直装单 APK（分片 + manifest，4 GiB 内）
    build_r056_direct_apk.py  直装 v1（有颜色空间崩溃，仅留档）
    make_base_apk.py / make_patch_r057.py  直装链路的子步骤
    probe_big_archive_index.py  只读探测大归档索引（不写设备）
    verify_apk_direct_v2.py   直装包独立校验（非 zip64/对齐/签名/分片 sha）
engine-patch/              引擎改动（krkrz_dev + src/core 子模块）
    01-core-tracked.patch      src/core 已跟踪文件的 diff（20 文件）
    02-movie-player.patch      子模块 external/movie-player 的 diff（8 文件）
    03-outer.patch             外层仓库 diff（cmake/CommonExternals.cmake）
    new-files/                 src/core 下新增的头文件（git 未跟踪，需手动拷入）
```

## 关键改动清单（r053 → r057）

### 脚本
| 文件 | 改动 |
|---|---|
| `qlie_title.ks` | 背景改视频（`VideoOverlay.mode=vomLayer` 绑到层树最底 `absolute=1899999`）；10 s 循环；开头 1.25×→1.0× 1.4 s ease-out；恢复 `skipIntro()`（点击跳过按钮出现动画）；视频失败 `TSR_VIDEO_HARD_FAIL` + throw（**无 ABMP 兜底**）；删掉每 tick 的 `fillRect`+`opacity 254/255` 抖动 |
| `sysbuttons.ks` | `setLayout` 按「文本框是否真的显示」选原点（`frameMode=="window" && sourceMessageShow`）；新增 `relayout()`，`setVisible(true)` 先定位再显示 |
| `config.ks` | 新增 `CFGCreditRow extends Layer`（显式 `font.face=CFG.fontFace(); font.height=-12`，修字形回退）；金边圆角背景框 + `hitType=htMask` 按压态；点击调 `System.shellExecute(url)` |

### 引擎
| 位置 | 改动 |
|---|---|
| `external/movie-player/src/android/TrackPlayer.cpp` | 循环修复：`Play()` 不再强制 `loop=false`；EOS 后不再 `MSG_STOP` 停死 codec（新增 `EnsureCodecStarted`/`SeekAndFlush`，seek 后保留 duration） |
| `external/movie-player/src/android/VideoTrackPlayer.cpp` | **颜色空间崩溃修复**：新增 `is_known_color_standard()`，未知值回退 track 值；转换改用 `conv_color_space()/conv_color_range()`（未知→BT601）；否则高通私有值 130816 会进 `ASSERT(false)` → SIGABRT |
| `generic/base/SystemImpl.cpp` | 把 `System.shellExecute` 注册到非 Windows 分支（Android 走 `SDL_OpenURL`） |
| `sdl3/visual/SDLOGLDrawDevice.cpp` | 标题 GPU 路径（R043–R053 累积，含 `ShowVideo()` 的层树合成） |
| `sdl3/environ/form.cpp`, `sdl3/utils/TickCount.cpp` | 确定性逐帧导出钩子（`/sdcard/tsr-export.txt`）。**注意：这个钩子留在设备上会导致时钟冻结、动画卡住，用前务必删文件** |
| `sdl3/base/storage.cpp` | autopath / movie 相关 |
| `common/visual/*` | 新增 `tsuki_*` 系列头文件（标题捕获/投影/回放/GPU 等） |

### 启动器（Java，`D:\Dev\TsukiAndroid\r013-android`）
- `KrkrzActivity`：无 `assetRoot` 时先找 `<filesDir>/tsuki-integrated`（免软链）
- `TsukiLauncherActivity`：`localGameRoot()` 外部目录优先（记住的 gameRoot → `/sdcard/TsukiOtome` → Documents/Download → `Android/data/<pkg>/files/game`）；数据大小校验放宽到 300 MB；"未找到游戏数据"文案改为"正在从安装包加载资源"

## 怎么复现构建

前置：`D:\Dev\TsukiAndroid`（krkrz_dev 源码、Android 工程 r013-android、SDK/NDK、gradle-cache）。

```powershell
# 1. 引擎库
ninja -C D:/Dev/TsukiAndroid/krkrz_android/app/.cxx/Debug/4l2q2265/arm64-v8a krkrz
#    产物同时在 D:\Dev\TsukiAndroid\probe\build\android\app\intermediates\cxx\Debug\4l2q2265\obj\arm64-v8a\libkrkrz.so

# 2. 打 patch.xp3（脚本 + 影片）
python -X utf8 tools/r057-final/build/build_patch_r056.py

# 3. 打小包 APK（替换 libkrkrz.so）
python -X utf8 tools/r057-final/build/pipeline_r053_apk.py

# 4. 打直装单 APK（需 RELEASE-r056\ 里的 data.xp3 分片源与 patch.xp3）
python -X utf8 tools/r057-final/build/build_r057_direct_v2.py
python -X utf8 tools/r057-final/build/verify_apk_direct_v2.py   # 独立校验
```

脚本里的绝对路径（`D:\Projects\tsuki-otome\...`、`D:\Dev\TsukiAndroid\...`）需要按新机器调整。

## 素材从哪来（不在 git 里）

| 素材 | 来源 | 说明 |
|---|---|---|
| `data.xp3` | 玩家自备（v34 全量包 4,206,065,114 B，sha256 `b38d8cd70aa06348afb3bb08c77aee749537aca6581a96a84420a51636bb6f56`） | 不随仓库分发 |
| `patch.xp3` | 用 `build_patch_r056.py` 从 `scripts/system/*.ks` + 影片生成 | 33 MB |
| `title_main.mp4` | 用户提供的 2560×1440 / 10.033 s / 60fps 主界面循环素材 | 24.9 MB，sha256 `6e36d5db0bf5e0f59e87d1f0df50fe899559fde69792794d39e4bcf620714543` |
| APK / 游戏包 zip | GitHub Release `v0.3.38-r056` 与本地 `RELEASE-r056\`、`RELEASE-r056-direct\` | |

## 极易踩的坑（血泪记录）

1. **`patch.xp3` 新增条目解析不到**：完整游戏 autopath 只注册 `patch.xp3>`、`patch.xp3>system/` 等，**没有 `movie/`**。所以影片必须放 `system/title_main.mp4`。
2. **松散文件不被采纳**：`<游戏目录>/system/*.ks` 不会被优先读取；只有 `patch.xp3` 里**替换**已有条目才生效。
3. **APK 必须是 ZIP**，且 < 4 GiB、非 zip64（zipalign 读不了 zip64）。Python 要 `zipfile.ZIP64_LIMIT = (1<<32)-1`。
4. **`libkrkrz.so` 必须 STORED 不压缩 + 16 KB 对齐**，否则 `INSTALL_FAILED_INVALID_APK: Failed to extract native libraries`。
5. **分片必须 `partNN.bin` 从 part00 连续**，否则启动器报「内置资源分段无效」。
6. **确定性导帧钩子**：设备上若残留 `/sdcard/tsr-export.txt`，`TVPGetTickCount()` 会被冻结，表现为「动画卡住、点一下才动」。排查这类怪象先删这个文件。
7. **MIUI 会拦 adb 全新安装**（`INSTALL_FAILED_USER_RESTRICTED`），覆盖更新可以；需要 `开发者选项 → USB安装`。
8. `run-as` 在 MIUI 上被拒（`setegid ... Operation not permitted`），别指望它改私有目录。

## 验证边界

动态效果（是否在播、是否循环、按钮是否可点、是否闪退）**只能由人实机确认**；截图/日志只能证明"某时刻画面是什么"，不能推断动态行为。