# R022 可转交卡点报告（GPT校正后）

## 目标与现状

在krkrz中，仅标题P_Sakura/随后合页，把CPU节点逐像素变换与必要的有序合成移到GPU。原TJS时钟/随机/粒子数/画质/UV/整数混合/层序/事件不变；完整RGBA零差异，正常帧不readback，CPU失败回退不重复事件。R022已停止、默认false、无APK/手机收益；R023不派。

生产文件 `D:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual/tsuki_title_gpu_gl.h`，after SHA256 `ac17da03aab72df95e8362839497aa79aa3bcb371d534f83dcf6113afeba6dd6`。精确补丁 `D:/Projects/tsuki-otome/tsuki-krkr-audit/docs/t3-collab/R022-native-gpu-gl.patch`；主仓提交6e61153。native是用户dirty树，不可reset/stash/盲套HEAD总diff。

## 已可靠验证 / 不可靠之处

共享生产头在桌面WGL实际执行7个人工op，真实P_Sakura源图79×66。RGB仅5例相同，alpha255有365像素max1，affine有2547像素RGB max223。**原报告称完整RGBA通过是错的**：比较器只比RGB，harness又在保存前把GPU alpha全改255；原GPU alpha已丢失。完整RGBA没有验收通过例。实际标题PETAL/层序/整帧/回退/性能均未测。

只改共享shader头，没有补depth0通用粒子登记；因此接入未完成，不能用新增设备自动解决。实际CPU oracle是旧2017 Windows宿主，而不是已证明同版本/同kernel的AndroidCPU参考。

## 最小复现数据 / 源码

工作根 `D:/Projects/tsuki-otome`；测试源码：

- `tsuki-krkr-audit/docs/t3-collab/r022/r022_op_oracle.py`
- `tsuki-krkr-audit/docs/t3-collab/r022/r022_op_harness.cpp`
- `tsuki-krkr-audit/docs/t3-collab/r022/r022_op_compare.py`（只比RGB，不能用于RGBA验收）
- `tsuki-krkr-audit/docs/t3-collab/R022-review-recompute.py`（只读重算并标记alpha已丢失）

原始CPU BMP和源图 `.local/r022-oracle/cap/`；GPU保存数据 `.local/r022-oracle/gpu/`；CPU原始oracle另在 `tsuki-krkr-audit/r019-work/run/r022-op-oracle/r022/`。完整hash与首差见 `R022-review-evidence.json`。

最终测试二进制是 `.local/r022-oracle/r022_op_harness_final.exe` / `4f4d768b…`，其中6段当前生产GLSL字面量均匹配；不带 `_final` 的exe是另一个实验版本，不可混用。

只读复算：

```powershell
python D:/Projects/tsuki-otome/tsuki-krkr-audit/docs/t3-collab/R022-review-recompute.py
```

原GPU harness构建/执行由DSH完成，GPT未重跑；仅供外部复现（先修alpha保存/比较边界，不能把旧脚本当通过门禁）：

```text
g++ -O2 -std=c++17 -DTSUKI_TITLE_GL_DESKTOP -o r022_op_harness.exe r022_op_harness.cpp -ID:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual -lopengl32 -lgdi32 -luser32
.local/r022-oracle/r022_op_harness_final.exe --dir .local/r022-oracle/cap --out <带marker的新目录>
```

仿射精确输入：源79×66，node120×110，`affineCopy(src,0,0,79,66,true,0.8,0.2,-0.15,0.9,40,30,stLinear)`；node在(30,20)以omAlpha/255合到200×160、底色0xff203040。首差(78,53)：CPU RGB(32,48,64)，GPU(33,49,65)；差异bbox[68,53,123,122]，RGB max223。DSH做过tx/ty−1…+1共25组及+0.5源偏移，无等价改善，已撤回；不可再盲扫。

alpha255：源在(30,20)以omAlpha/255合到同底色；首差(44,28) CPU(254,253,253)，GPU(255,254,254)。SSE2/标量分组是未证假设，需要实际源函数/分组证据。

## 生产接入问题

`qlie_abmp.ks` 的 `simpleParticlePlan(a)` 对depth<=0拒绝；真实标题P_Sakura depth0落入generic tree，而当前GPU登记仍在fast/simple leaf路径，失败会Abort。应如何沿原generic tree/emit携带源纹理/矩阵/clip身份到GPU像素后端而不修改原粒子算法？实际层序必须取自发生混合前的真实绘制调用；R021的children dump错误，不能当最终op流。

## 执行环境边界

当前adb devices为空，SDK标准目录无emulator；可用MinGW g++、Android SDK cmake/ninja；所检位置无cl/Windows SDK与已配置同源桌面引擎。CMake有x86/x64/arm64 Windows presets，并非强制32位；SDL3 Android native库不能直接由2017 Windows宿主运行。新实验so83f97693…仅编译，不装包、不当Android证据。

## 希望外部给出的具体建议

1. 针对上述真实CPU输入，指出应比较的CPU span/UV/整数舍入/alpha核，以及精确修正；不要建议调epsilon、忽略alpha或降低画质。
2. 给出depth0 generic emit＋GPU纹理/真实合成的最小接入边界与事务回退方式，避免全引擎重写和GPU→CPU往返。
3. 给出本机可执行同源生产回调的最小宿主方案（Windows或Android），列清是否需新工具链/完整宿主构建；在现有“不全量native重建”边界下无法做的部分明确交用户决定，不把开Device hub写成唯一办法。

停止规则：同问题30分钟无实质进展/同错8次，不另开编号重置。本报告供外部建议/具体环境决定，当前不会继续改shader或派合页。
