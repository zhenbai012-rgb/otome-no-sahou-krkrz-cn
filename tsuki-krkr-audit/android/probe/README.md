# Android 16 兼容性小样

本目录保存安卓独立应用的项目配置。正式版验收要求见 `../../docs/目标与安卓小样验收.md`。

构建环境、上游源码、缓存与原生编译产物放在 `D:/Dev/TsukiAndroid/`，与 PC 装配目录隔离。
小样数据包由单独的装配脚本生成；其内容是用于兼容性验收的测试范围，不代表完整游戏。

固定上游：

- `wamsoft/krkrz_android`：构建模板（实际提交记录见构建清单）。
- `wamsoft/krkrz_dev`：**master** 提交 `21d20e9745e13c9ffe68ae2eb012548afe73aaa8`。
- 核心 `wamsoft/krkrz`：提交 `7d91ba56bcfe241df349b01badd915a156bc47cf`。

不要切换 `krkrz_dev/develop`：2026-11-12 实测该分支引用的 `wamsoft/krkrz_develop` 核心仓库返回 404。
