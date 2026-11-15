# Galgame 安卓移植技术笔记

> 整理时间：2026-11-11
> 用途：拿到任意一款 galgame，快速判断能否在手机上跑、该走哪条路、成本多少。

---

## 一、核心认知：四种移植范式

"移植"这个词被滥用得很厉害。实际存在的方案只有四类，技术原理和成本差着几个数量级。

### 范式 1：原生运行时重实现（Runtime Reimplementation）

**原理**：用 C/C++/Rust 重新实现引擎的解释器，直接读取原版封包和脚本，不经过 Windows。

**代表项目**：

| 引擎 | 运行时 | 状态 |
|---|---|---|
| KiriKiri | Kirikiroid2 / krkrsdl3 / Kirikiroid2Yuri | 成熟，分支活跃 |
| NScripter | ONScripter 系列（原版、Jh、Yuri、Plus、MiNE） | 成熟，分支极多 |
| Artemis | Artroid+ / Tyranor | 成熟 |
| Ren'Py | 官方 Android 支持 / JoiPlay | 成熟 |
| AliceSoft System3.x | xsystem35 / xsystem35-sdl2 | 成熟 |
| AliceSoft System4 | xsystem4 / xsystem4-android | 可用 |
| Siglus | siglus_rs（Tyranor-Next 内置） | 可用 |
| FVP | rfvp | 可用 |
| ShiinaRio | OpenShiina | 可用 |
| RPG Maker 2000/2003 | EasyRPG | 成熟 |
| RPG Maker XP/VX/VXA | JoiPlay / mkxp-z | 成熟 |

**关键判定**：**这些引擎全部是开源的，或者有人从零写了兼容实现**。KiriKiri 源码公开（GPLv2），Ren'Py 本身就支持 Android，NScripter 有 ogapee 的 ONScripter，AliceSoft 系有 kichikuou 的逆向工程。

**用户成本**：装 APK，把游戏目录拷进去，点击启动。约 10 分钟。

### 范式 2：Wine 转译（Translation Layer）

**原理**：不碰游戏文件，用 Box64（x86→ARM 指令转译）+ Wine（Windows API 实现）+ DXVK/WineD3D（Direct3D → Vulkan/OpenGL）把 Windows 版原封不动跑起来。

**代表项目**：

| 项目 | 形态 | 特点 |
|---|---|---|
| Winlator | 独立 APK，直接安装 | 门槛最低，支持骁龙/天玑/麒麟，内置控制器配置 |
| Mobox | Termux 脚本 | 效率更高，对 galgame 适配好，限 Adreno 600+ |
| ExaGear | 商业模拟器（已停更） | 仅 x86 32 位，Mali GPU 兼容差，老方案 |

**用户成本**：1～2 小时调参。需要处理字体、音频延迟、D3D 包装层选择。

**适用范围**：几乎所有无强 DRM 的 Windows galgame。2D + D3D9 的引擎成功率最高。

### 范式 3：引擎迁移（Engine Porting / Remake）

**原理**：解包 → 反编译脚本 → 翻译成新引擎的脚本语言 → 重新打包资源。

**典型路径**：`原引擎封包` → GARbro 解包 → 脚本反编译 → 翻译为 KAG3（KiriKiri）或 Ren'Py → 重新打包成 `.xp3` 或 `.rpa`。

**成本**：单个作品 3 周～6 个月（取决于脚本量和演出复杂度）。

**风险**：演出语义在翻译中容易失真，存档格式要重做，汉化文本要重新对齐。

**适用场景**：原引擎既无运行时、Wine 又跑不动（强 DRM、依赖特定驱动、需要在线验证）。

### 范式 4：官方移植 + 主机模拟

**原理**：厂商出了 PSV / Switch / 手机版，用 Vita3K、PPSSPP、Eden 等模拟器跑。

**优势**：质量最高，有官方触屏适配和画面优化。

**判定**：先查 VNDB 看该作品有没有主机版，有的话这条路的体验通常优于所有民间方案。

---

## 二、引擎识别：看文件特征，5 秒判断

拿到一个游戏目录，先找特征文件。这是最实用的硬技能。

| 特征文件 / 目录 | 引擎 | 归属层级 |
|---|---|---|
| `data.xp3`、`startup.tjs`、`*.ks` | KiriKiri | 第一层 |
| `nscript.dat`、`nscript.___`、`*.nsa`、`*.sar` | NScripter | 第一层 |
| `system.ini` + `*.pfs` + `*.ast` | Artemis | 第一层 |
| `Gameexe.dat` + `Scene.pck` | Siglus | 第一层 |
| `Gameexe.ini` + `SEEN.TXT`（或 `SEEN####.TXT`） | RealLive / AVG32（Key 系） | 第一层 |
| `*.ald`、`System39.ain`、`*.wai` | AliceSoft System3.x | 第一层 |
| `System40.ini`、`AliceStart.ini`、`*.ain` | AliceSoft System4 | 第一层 |
| `*.hcb`、`*.bch`、`graph.bin`、`voice.bin` | FVP | 第一层 |
| `index.html` + `tyrano/` | TyranoScript | 第一层 |
| `*.rgssad` / `*.rgss2a` / `*.rgss3a` | RPG Maker XP/VX/VXA | 第一层 |
| `*.rpa` + `game/script.rpy`（或 `.rpyc`） | Ren'Py | 第一层 |
| **`data0.pack`…`dataN.pack` + `エンジン設定.exe` + `*.pso`** | **QLIE（WillPlus / Navel 系）** | **第二层** |
| `*.int`、`*.cst`、`*.hg3`、`config/startup.xml` | CatSystem2 | 第二层 |
| `yscfg.dat`、`pac/*.ypf`、`*.ymv`、`YS*.DLL` | YU-RIS | 第二层 |
| `*.arc` + `*.ns2`、`*.bgi` | BGI / Ethornell | 第二层 |
| `*.mjo` + `*.arc` | Majiro | 第二层 |
| `*.ykc` / `*.ykg` / `*.yks` | Yuka System | 第二层 |
| 加密封包、无公开格式、脚本为二进制 | 自研引擎 | 第三层 |

### 补充识别技巧

1. **看 exe 的 ProductName**（右键属性 → 详细信息）。QLIE 引擎会直接写 `QLIE`。
2. **看配置程序名**。`エンジン設定.exe` 是 WillPlus 系（QLIE/AdvHD）的独有标志。
3. **看 DLL 组合**。`TheoraLib.dll` + `wuvorbis.dll` 是 QLIE 的音频视频栈。
4. **看是否有 `.pso` 文件**。是 D3D9 像素着色器，说明引擎用 D3D9 渲染——对 Wine 是好消息。
5. **看 `script/` 目录**。如果只有一两个空目录，说明脚本全在封包里；如果有一堆 `.ks`/`.txt`，说明脚本外置，改起来容易。

---

## 三、决策流程

```
拿到游戏目录
    │
    ├─ 找特征文件 → 确定引擎
    │
    ├─ 在第一层清单里？
    │   └─ 是 → 装对应模拟器，拷贝目录，启动 ................ 10 分钟
    │
    ├─ 在第二层清单里？
    │   ├─ 是 → 检查渲染 API
    │   │        ├─ D3D9 / 2D → Winlator 可行性高 ........... 1~2 小时
    │   │        └─ D3D11+ / 3D → 成功率下降，性能吃紧
    │   └─ 有强 DRM / 在线验证 / 硬件加密狗 → 放弃转换，考虑串流
    │
    └─ 第三层 / 未知
        ├─ 有社区解包工具 → 评估脚本可读性
        │   ├─ 脚本是文本 → 引擎迁移可行 ................... 3 周~2 个月
        │   └─ 脚本是字节码 → 需先逆向 VM ................. 数月起
        └─ 无任何工具 → 只能串流或等官方移植
```

---

## 四、为什么第一层和第二层的分界线在这里

这不是随机的。**决定一个引擎有没有原生运行时的，是"有没有人愿意投入"，而不是"技术上难不难"**。

### 有原生运行时的共同特征

1. **引擎开源**：KiriKiri（GPLv2）、Ren'Py（MIT）、TyranoScript（开源）
2. **结构简单到可以重写**：NScripter 的脚本是纯文本命令，ONScripter 是从零写的兼容实现
3. **用户基数大**：KiriKiri 上有 Fate、月姬、寒蝉，做一次运行时节省无数人的事
4. **官方支持**：Ren'Py 原生支持 Android 导出

### QLIE 为什么没有

1. **闭源商业引擎**，无公开文档，无 SDK
2. **脚本是自定义字节码**（`.ws2`），不是文本。反编译需要先逆向指令集
3. **封包加密**，连索引都要先破
4. **但渲染简单**（D3D9 + 2D 精灵），Wine 兼容性反而好

第 4 点是关键：**Wine 已经"够用"了，进一步压低了做原生运行时的动力**。这是一个典型的技术经济学结论——不是做不到，是不划算。

### 反面案例：AliceSoft System4

它的封包和脚本同样复杂，但因为有 **kichikuou** 这样的人持续投入，硬是做出了 `xsystem4` 和 `xsystem4-android`。说明瓶颈在人力，不在技术。

---

## 五、工具链清单

### 解包 / 重打包

| 工具 | 覆盖范围 |
|---|---|
| **GARbro** | 万能解包器，支持上百种 galgame 封包格式，包括 QLIE、KiriKiri、Siglus、CatSystem2 |
| RxQLIE | QLIE 专用，解包 + 部分脚本处理 |
| KrkrExtract | KiriKiri 专用，解包 + 重打包 + 补丁 |
| arc_unpacker | 多格式命令行解包器 |
| asd / als | AliceSoft 系专用 |
| Yuka 工具组（yukatool2） | Yuka System 解包/打包 |

### 脚本处理

| 引擎 | 工具 / 方式 |
|---|---|
| KiriKiri | `.ks` 是文本，直接改；`.tjs` 可用 TJS 反编译器 |
| NScripter | `.txt` 文本，改完用 ns2 打包 |
| QLIE | `.ws2` 字节码，需专用反编译器，公开工具支持有限 |
| Siglus | 有社区反编译器 |
| Majiro | MajiroTools（汇编/反汇编） |
| Yuka | yukatool2（反编译/编译） |

### 汉化相关

1. **字体**：把中文 TTF 塞进引擎字体目录，或在配置里指定字体名
2. **编码**：日系引擎多用 Shift-JIS，汉化需转 GBK 或改引擎编码表
3. **文本长度**：中文比日文短，通常不溢出；但标点宽度差异会导致换行位置变化

---

## 六、本案例定位：近月少女的礼仪

| 项目 | 结论 |
|---|---|
| 引擎 | QLIE（WillPlus / Omegavision 系） |
| 判定依据 | `ProductName = QLIE`、`エンジン設定.exe`、`*.pso`、`TheoraLib.dll` |
| 所属层级 | **第二层（Wine 转译）** |
| 原生运行时 | **不存在**。Tyranor-Next 这类整合模拟器也把它归为"外置 Winlator" |
| 渲染 API | Direct3D 9 + 像素着色器缩放 |
| 视频 | Ogg Theora，明文 `.ogv`，自带 `TheoraLib.dll` 解码 |
| 音频 | Ogg Vorbis（`wuvorbis.dll`）+ DirectSound |
| 资源规模 | 16 个 `data*.pack`，约 5.5 GB |
| 唯一可行路线 | Winlator / Mobox 跑 Windows 原版 |

### Winlator 配置要点（针对 QLIE）

| 参数 | 建议值 | 原因 |
|---|---|---|
| 容器分辨率 | 1280×720 | 与 `config.txt` 的 `AspectWidth/Height` 一致 |
| 显卡驱动 | 骁龙选 Turnip，天玑/麒麟选 VirGL | Turnip 仅支持 Adreno |
| D3D 包装层 | 先 DXVK，失败换 WineD3D | DX9 两者都支持，兼容性优先 |
| Box64 预设 | Performance | 2D 游戏无压力，无需 Stability |
| 音频延迟 | 60～90 ms | 低于 60 ms 易爆音 |
| `FPSDeactiveDecay` | 改为 `0` 或 `1` | 默认 `20`，失焦时帧率降到 1/20，易误判为卡顿 |
| `MovieDecoder` | 保持 `2`，黑屏时试其他值 | 控制视频解码路径 |
| 字体 | 拷入 `msgothic.ttc` / `simsun.ttc` / `msyh.ttc` | 引擎写死 `ＭＳ ゴシック` |
| 目录名 | **改为纯 ASCII** | 中文/日文路径在 Wine 下是常见故障点 |

---

## 七、验证清单（任何路线通用）

无论走哪条路，按这个顺序验收：

1. **能否进标题画面**（引擎初始化、资源加载、渲染、音频四条链路全通）
2. **OP 能否播完**（视频解码 + 音画同步）
3. **立绘快速切换是否掉帧**（纹理上传性能）
4. **按住 Ctrl 跳过是否错乱**（演出队列、定时器）
5. **存档 → 读档是否完整恢复**（立绘位置、BGM、背景、文本）
6. **自动播放节奏是否可接受**（帧循环计时精度）
7. **长时间运行是否过热降频**（转译层持续负载）

前 3 项通过，基本判定可玩；5、6 项决定长期体验。

---

## 八、常见误区

1. **"模拟器能跑所有 galgame"** —— 不能。模拟器是引擎专用的，装错模拟器等于没装。
2. **"Wine 能跑就不用移植"** —— 功能能跑 ≠ 体验好。音频延迟、字体渲染、触屏映射都无法完美。
3. **"解包就能汉化/移植"** —— 解包只是第一步。脚本是字节码时，后面还有数月工作量。
4. **"体积大就一定要裁剪"** —— galgame 的资源通常被索引整体引用，按章节裁剪往往导致引擎报错。
5. **"安卓模拟器性能不够"** —— 对 2D galgame 来说，性能从来不是瓶颈，兼容性调参才是。
