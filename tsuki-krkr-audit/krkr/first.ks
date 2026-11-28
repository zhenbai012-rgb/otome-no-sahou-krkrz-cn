; TsukiOtome -> KiriKiri 移植工程入口

[loadplugin module="window.dll" name="window"]

; 变量层必须先于任何 [eval] 载入
[call storage="system/qlie_init.ks"]
[call storage="system/qlie_runtime_config.ks"]
; 语义宏
[call storage="system/macros.ks"]
; 章节流程表（build_flowmap.py 生成）
[call storage="system/flowmap.ks"]

[call storage="scenario/本編/c00_01a.ks" target="*MAIN"]
