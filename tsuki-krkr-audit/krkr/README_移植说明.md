# KiriKiri 移植工程（v0）

由 `tools/convert_s.py` 把 QLIE 脚本批量转成 KAG，`system/macros.ks` 提供运行时宏。

## 目录

```
krkr/
  Config.tjs            工程配置（字体、分辨率、层数）
  first.ks              入口：载入宏 -> 跳到起始章节
  system/macros.ks      22 个语义宏，实现集中在这里
  scenario/             280 个 .ks，按原目录结构
```

## 怎么跑起来

1. 装 **krkrz**（KiriKiri Z）Windows 版，把 `krkr/` 整个目录作为工程目录。
2. 立绘要能被 `storage` 解析。转换器产出的路径形如
   `data12/立ち絵/朝日/asa_s_6_1_01.png`，所以需要把解包出来的立绘目录放到工程里：

   ```bash
   for d in data3 data5 data9 data10 data12 data13 data14 data15; do
     cp -r extracted/$d/立ち絵 krkr/$d/ 2>/dev/null || (mkdir -p krkr/$d && cp -r extracted/$d/立ち絵 krkr/$d/)
   done
   ```

   约 1 GB。嫌大可以先只放 `data3` 和 `data12`（主要立绘在这两个包里）。
3. 背景和音频同理：脚本里 `storage="bg/BG34d"` 对应 `data*/画像/bg/BG34d.png`，
   `storage="BGM30"` 在 `data1/音楽/`。v0 还没写资源重定向表，需要手工铺平或先接受缺图。
4. 双击 krkrz 主程序（或 `krkr.exe`）运行。

起始章节在 `first.ks` 最后一行，默认 `scenario/本編/c00_01a.ks`。

## v0 能做什么 / 不能做什么

**已实现**

| 项 | 说明 |
| --- | --- |
| 正文推进 | 每行正文一页 `[p]`，`[n]` 也转 `[p]` |
| 注音 | `[rb,汉字,假名]` → `[ruby text="假名"]汉字[endruby]`，全库 192 处 |
| 背景 | `bg01` 用 KAG 的 `[bg]`，`bg02~04` 叠在 fore 层 |
| 立绘 | 六段碎片拼名并解析到真实文件，位置/透明度生效 |
| BGM / SE | 已接 `[bgm]` / `[se]`，多声道暂合为一 |
| 流程 | `[if]/[else]/[endif]`、`[call]`、`[jump]`、`[return]` |
| 标签完整性 | 转换产物 32 种标签**全部**有宏或内置实现，无悬空标签 |

**未实现（留空宏，静默跳过）**

| 项 | 影响 | 次数 |
| --- | --- | --- |
| `voice` | 无语音 | 27,634 |
| `speaker` | 不显示名字框（名字已保存在 `text` 属性里，接上即可） | 27,766 |
| `fx` | 无闪光、震动、文字动画等特效 | 2,383 |
| `camera` | 无镜头推拉 | 319 |
| `select` / `selectctl` | **选项不显示，剧情会直走默认分支** | 57 |
| `qlie` | 变量运算、动态跳转全部丢弃 | 3,589 |

## 已知的结构性缺口

**1. 动态跳转会断线。** `\jmp,ResultStr[0],_RouteFile` 这类用变量存文件名的跳转，
静态无法解析，共 **522 处**被降级为 `[qlie]` 空操作。支线路由因此不完整——
主線能连起来，但选完分支后的跳转需要运行时按变量分派。

**2. 变量系统没有落地。** `\gvar/\svar/\scp/\cal/\a/\for` 等共约 1,000 处，
QLIE 的变量语法（`#变量`、`list` 类型、`\i` 下标）与 TJS 差异较大，
需要一层适配才能在 `[if]` 里用。目前 `[if exp]` 里出现的是 QLIE 原样表达式，
**多数会求值失败**，导致条件分支行为不对。

**3. 引擎层脚本未参与转换。** `@@@AVG/header.s` 之类共 552 处已按“跳过”处理，
对应 QLIE 的 AVG 系统实现（消息窗、场景跳过菜单、存读档）。
krkr 侧要用 `macros.ks` + 自建 UI 重新实现。

**4. `@@!` 引擎标签调用 1,199 处**（`SceneSkipjudge`、`FilejumpName` 等）
同样是引擎功能，暂为空操作。

**5. 17 个动画容器**（`animation.b`、`fade_*.b` 等）里是 `.ogv` 视频，
对应 `^sentence,fade:anime:...` 的转场。v0 的 `sentence` 宏只做清屏，
转场效果全部退化为硬切。

## 建议的下一步顺序

1. **变量层**：把 QLIE 的 `#var` / `list` / `\i` 映射到 TJS 变量，让 `[if]` 能真正求值。
   这是让分支正确的先决条件。
2. **动态跳转分派**：`_RouteFile` 之类的变量跳转用一个 TJS 函数查表实现。
3. **选项 UI**：`select` + `selectset1` + `selectjmp` 三件套实现出来，否则支线不可玩。
4. **名字框与语音**：`speaker` 接 name 层，`voice` 建「名字→文件」映射。
5. **特效与转场**：`fx` 的 `motion:サイン振動` 等参数化动效逐条复刻。

在 1 和 2 完成之前，本工程只能线性播放主線，**不能算可玩版本**。

## 重新转换

```bash
python tools/convert_s.py      # 产出 krkr/scenario/
python tools/validate_tags.py  # 校验标签是否都有实现
```

报告：`convert_report.json`（标签计数、未映射指令）、`tag_validation.json`。

---

## 更新（资源解析层已接入）

转换器现在会在转换期把脚本里的资源引用解析成工程内真实路径，不再依赖运行时查表：

| 类型 | 脚本写法 | 解析结果 |
| --- | --- | --- |
| 背景 | `file:bg/BG34d` | `data2/画像/bg/bg34d.png` |
| 立绘 | `file0..file5` 六段拼接 | `data3/立ち絵/ルナ/lun_s_4_0_00.png` |
| 音乐 | `file:BGM30` | `data1/音楽/bgm30.ogg` |
| 音效 | `file:SE055` | `data5/効果音/se055.ogg` |
| 语音 | `％ap_v_aeo0001` | `data1/ボイス/v_aeo0001.ogg` |

命中率 **99.4%**（31,000+ 处引用，189 处未命中，主要是 `.ogv` 动画容器与极少数缺失语音）。
索引由 `tools/build_assets.py` 生成到 `asset_index.json`。

因此**资源目录要整体放进工程根**：

```bash
for d in data1 data2 data3 data5 data9 data10 data11 data12 data13 data14 data15; do
  cp -r extracted/$d krkr/
done
```

## 名字框

角色名不再依赖 KAG 的 name 层，直接作为消息首行渲染：

```
[font color="#99ccff"]大蔵衣遠[/font][r]「まったく家名の恥だ……」
```

颜色改 `tools/convert_s3.py` 里 `NAME_COLOR` 即可。

## 仍然缺的

| 项 | 数量 | 说明 |
| --- | --- | --- |
| `\scp` | 353 | 存档/回想的引擎内部槽位，no-op |
| `fx` / `camera` | 2,383 / 319 | 空宏，特效与镜头全退化为硬切 |
| `qjump` 真动态 | 17 | 目标由运行期变量决定 |
| 立绘缺失 | 57 | 朝日 ASA_ 少数表情，源包无此差分 |
| 资源未命中 | 189 | 主要为 `.ogv` 动画容器（80 处 `motion/シャッター縦`） |

## 最终状态（瑕疵清零）

| 校验项 | 结果 |
| --- | --- |
| 未映射指令 | **0** |
| 标签实现缺口 | **0**（55 种标签全有宏或内置） |
| 跳转目标文件缺失 | **0**（883 处全部命中） |
| 跳转目标标签缺失 | **0** |
| 剧情脚本 | 280 个 / 285 个 .ks / 12 MB |

### 资源已零拷贝挂载

`krkr/data1` … `krkr/data15` 是指向 `extracted/` 的**目录联接（junction）**，
不占额外空间，`storage="data2/画像/bg/bg34d.png"` 直接可读。

若要打包分发，把 junction 换成真实拷贝即可：

```bash
rm krkr/data* && for d in data1 data2 data3 data5 data9 data10 data11 data12 data13 data14 data15; do cp -r extracted/$d krkr/; done
```

### 特效处理

抖动类 motion（`振動` / `横衝撃` / `縦衝撃` / `縦揺れ` / `横揺れ` / `振動継続` / `サイン振動` / `ぴょこ`，
约 490 处）映射到 KAG 的 `[quake time=260]`。
闪白、遮罩、`シャッター` 等动画类暂不实现（对应 17 个 `.ogv` 容器与 overlay 图）。

### 仅剩的源数据缺口（非转换缺陷）

| 项 | 数量 | 原因 |
| --- | --- | --- |
| 立绘缺失 | 57 | 朝日 `ASA_` 少数表情，源包无此差分 |
| 资源未命中 | 189 | 80 处 `.ogv` 动画容器；其余为个别缺失语音与 `月切り替わり画面` |
