# R057：直接进入游戏 / 系统语音现状 / 后台返回续玩

三项都在真机（`4938daea`）验证过。包：`deliver/r045-cpu/TsukiOtome-Android-0.3.30-r045-gpu-only-Upgrade.apk`
（SHA256 `c740ab78a04c7f4cc3744d5f3a192e5ee84c3523b1d29ae65c911e2e1778bd7b`，code 62，已签名）

## 1. 去掉启动器界面，直接进入游戏 ✅

改动（不需要重编 DEX，改的是清单 + 设备侧资源根）：

1. `.local/r022s28c-project/app/src/main/AndroidManifest.xml`（打包用的模板）：
   - `jp.wamsoft.krkrz.KrkrzActivity` 取得 `MAIN/LAUNCHER` 与 `USB_DEVICE_ATTACHED` 两个 intent-filter，`exported=true`，`launchMode=singleTask`；
   - `TsukiLauncherActivity` 保留但不再带 launcher filter（仍可用 adb 起，供验收工具用）。
   - 打包断言不变（resources.arsc 仍与基线一致，`all_packaged_entries_readback=true`）。
2. 设备侧资源根：`KrkrzActivity` 在没有 `assetRoot` extra 时会退到 `<filesDir>/assets`，
   因此建了软链：`/data/user/0/local.tsukiotome.probe/files/assets -> .../files/tsuki-integrated`。
   日志确认生效：`TSR_CFG ... path=file://./data/user/0/local.tsukiotome.probe/files/assets/tsuki-runtime.cfg`。

实测：点图标 → 橘子闪屏 → 标题，**不再出现启动器界面**；`title_gpu=0` 的 cfg 仍被读到。

注意（重要）：这个软链在应用私有目录里。**覆盖安装不会丢**；但如果「清除应用数据」或重装后数据被清空，
软链会消失，游戏会因为找不到 `data.xp3` 而起不来。届时需要：重新用启动器准备一次资源，
或重建软链（`adb shell run-as local.tsukiotome.probe ln -sfn /data/user/0/local.tsukiotome.probe/files/tsuki-integrated /data/user/0/local.tsukiotome.probe/files/assets`）。
要彻底免掉这个前置条件，需要在 Java 层让 `KrkrzActivity` 自己找 `files/tsuki-integrated`——那需要能重编 DEX，本仓库没有该工程。

## 2. 系统语音：有，但当前是「关闭」状态 ⚠️

- 资源齐：补丁里 24 个语音 OGG（`data7/ボイス/*.ogg`）+ `system/qlie_sysvoice.ks`（10 181 字符）+ `first.ks` 里的调用 + 设置页「语音设定」；
- 触发正常：点标题 Start 时日志出现 `QSYSVOICE silent event=start name=none reason=none`，
  说明事件解析链路通了，但 `global.QSysVoice.selected()` 返回的是 **"none"**（默认值，即系统语音关闭），
  所以 `d.names["none"]` 无码 → `reason=none` → 静音。

开启方式（用户侧）：标题 → **Config → 语音设定 → 系统语音**，选一个角色（或「随机」）。
若要**默认开启**，改 `system/source_config.ks` 里 `SystemVoice` 的出厂默认值即可——需要我先确认目标角色再改。

## 3. 后台返回继续游玩 ✅（在进程仍存活的前提下）

- 清单里 `KrkrzActivity` 已带完整 `configChanges`，并新增 `launchMode=singleTask`；
- 实测：标题中按 HOME → 8 秒后点图标返回 → 回到同一标题；剧情里按 HOME → 8 秒/60 秒后返回 →
  **回到同一个画面（跳过确认框仍在）**，不是重启；
- 边界：若系统在长时间后台后回收了进程，返回时会冷启动到标题——这是 Android 行为，
  要做到真正「续玩」需要引擎级的状态快照（当前没有）。

## 复现命令

```powershell
python -X utf8 pipeline/build_r045_cpu_apk.py          # 会重建 r045 shell 的清单
adb install -r deliver/r045-cpu/TsukiOtome-Android-0.3.30-r045-gpu-only-Upgrade.apk
adb shell run-as local.tsukiotome.probe ln -sfn /data/user/0/local.tsukiotome.probe/files/tsuki-integrated /data/user/0/local.tsukiotome.probe/files/assets
adb shell monkey -p local.tsukiotome.probe -c android.intent.category.LAUNCHER 1
```