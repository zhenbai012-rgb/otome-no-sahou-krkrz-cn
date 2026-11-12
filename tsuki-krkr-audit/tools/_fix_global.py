# -*- coding: utf-8 -*-
"""一次性工具：把 build_ui_assets.py 里 TJS_HEAD 模板中的裸 SysButtons
改成 global.SysButtons。

原因（本项目已踩过）: TJS2 函数体内裸标识符先按 this 解析，
SysButtons.init() 里的 SysButtons 会变成 this.SysButtons -> void，
随后取成员就抛「不能将 (void) 转换为 Object 类型」。
改用 global.SysButtons 可完全回避 this 绑定问题。
"""
import pathlib
import re

P = pathlib.Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit\pipeline\build_ui_assets.py")
text = P.read_text(encoding="utf-8")

start = text.index('TJS_HEAD = """')
end = text.index('"""\n\n\ndef build_sysbuttons_ks')
head = text[start:end]

# 已在 global. 后面的不再重复加
new_head = re.sub(r"(?<!global\.)\bSysButtons\.", "global.SysButtons.", head)
P.write_text(text[:start] + new_head + text[end:], encoding="utf-8")
print("替换处数:", len(re.findall(r"global\.SysButtons\.", new_head)))
