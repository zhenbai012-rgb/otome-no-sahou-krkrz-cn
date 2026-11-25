# 章节 checkpoint 已读判定修复（2026-11-25）

## 1. 问题

`QScenes.checkpoint()` 和 `judge()` 都把 `current` 自动 `complete()`。返回标题后
`current` 仍保留，再次进入同一段时 `checkpoint()` 先把旧段写成已读，`judge()`
随即显示跳过询问。

## 2. 修改

- `QScenes.current` / `pending` 改为 checkpoint 键：`file#index`。
- 转换器为同一文件的每个 `^checkpoint` 生成递增 index。
- `checkpoint()` 只完成 **pending**（前一个 checkpoint），并把它替换为当前键；
  不再在进入时完成当前段。
- `judge()` 只查询当前 checkpoint 键，不修改完成标记。
- `complete()` 只完成 `pending`，不完成任意 `current`。
- 新增 `QScenes.resetFlow()`，清除临时 current/pending/lock，不清持久化
  `sf.qSceneSeen`。
- 返回标题、开始新流程、Continue、读档、April 清理调用 `resetFlow()`；
  系统中断/普通转场不调用。
- 同文件多个 checkpoint 使用独立 index，不再压成文件名。
- 原 `lock` 继续参与 `judge()` 资格判断。

转换后示例：

```text
[eval exp='global.QScenes.checkpoint("アフター/as_00", 0, 0)']
```

## 3. 验证

`verify_scene_seen.py`：**8 项通过**。

- 未读 → 返回标题语义（resetFlow）→ 再进同段：`ResultInt=0`，未写已读；
- 第二次重入仍未读；
- 未读 A → 进 B：A 不被标记；
- 正常到下一个 checkpoint：前一段被完成；
- 已完成段再进：按原规则询问；
- `lock=1` 时询问被锁定；
- resetFlow 清空临时上下文。

回归：

- `verify_title_skip.py`：42 项通过；
- `verify_chapter_carry.py`：47 项通过。

未做实际标题按钮返回/再次进入同一段的完整画面流程；本轮用隔离
checkpoint 上下文验证边界，未直接证明实际 UI 点击链。

旧版误写入的 `sf.qSceneSeen["アフター/as_00"]` 不会自动清除；新键为
`アフター/as_00#0`，不沿用旧文件名标记，但未自动删除旧键。

## 4. 交付

- APK：37,873,695 字节，
  SHA256 `ddb8fd8085812b4148a3c272bd5157c5f3903d79923d25747cdc103fecf85e05`。
- 资源包：6,265,753,351 字节，
  SHA256 `a87b15f4ed4fe5fcc4a661054f87931a9849a235ba93e7cfbb3dad72fbd8eb9d`。
- 实际 `patch.xp3` 已核对 `checkpoint(..., 0, 0)`、`resetFlow` 和
  `QScenes.current`。

Android 真机待验证。