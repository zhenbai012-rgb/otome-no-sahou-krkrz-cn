; ============================================================
; TsukiOtome -> KiriKiri 语义宏
;
; 原则：这里【只】定义 KAG3 不存在的标签。
; 绝不能定义与原生同名的宏（playse/stopse/playbgm/stopbgm/image/
; position/cm/p/l/layopt 等），否则宏体里再调用同名标签会无限递归，
; 窗口直接「未応答」。这个坑已经踩过一次。
; ============================================================


; ---------- 语音 ----------
; 转换期已把 ％voice 解析成真实 ogg 路径。
; 注意：不能写成 [playse ...] 以外的自定义名，否则与名称冲突。
[macro name="voice"]
[playse storage=&storage]
[endmacro]


; ---------- 消息窗 ----------
[macro name="msgshow"]
[endmacro]


; ---------- 表情贴图（^face）----------
; QLIE 的 face 是叠在角色上的小图，层位未定，v0 静默跳过
[macro name="faceimg"]
[endmacro]

[macro name="facehide"]
[endmacro]


; ---------- 特效 ----------
; 特效已在转换期直接输出 KAG3 原生标签（quake / image+wait / freeimage），
; 这里保留空宏仅为兼容历史产物；绝不在宏里用 [if exp="mp.xxx==..."] 分支，
; 实测该写法条件恒真，且 voice 宏曾因参数替换失败导致异常。
[macro name="fx"]
[endmacro]


; ---------- 镜头 ----------
[macro name="camera"]
[endmacro]


; ---------- 变量层辅助（配合 system/qlie_init.ks）----------
[macro name="qscp"]
[eval exp='Q.copy(Q, mp.dest, mp.src)']
[endmacro]


; ---------- 流程占位 ----------
; 静态解析不了的目标（17 处），记一笔不中断
[macro name="qjump"]
[eval exp='Q._jumpMiss = mp.from']
[endmacro]

[macro name="qfilejump"]
[endmacro]


; ---------- 选项 ----------
[macro name="select"]
[endmacro]

[macro name="selectctl"]
[endmacro]


; ---------- 存档标记 ----------
[macro name="savepoint"]
[endmacro]

[macro name="scenetitle"]
[endmacro]


; ---------- 低频变量/UI 操作 ----------
; ---------- 引擎层调用占位 ----------
; \sub,@@!XXX 这类由 QLIE 的 AVG 系统提供，krkr 侧无对应实现
[macro name="qlie"]
[endmacro]


[macro name="qop"]
[endmacro]


[return]
