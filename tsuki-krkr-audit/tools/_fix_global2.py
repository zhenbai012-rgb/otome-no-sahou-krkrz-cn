# -*- coding: utf-8 -*-
"""一次性工具：给 TJS_HEAD 模板里方法体内引用的全局量加 global. 前缀。

TJS2 会把方法体里的裸标识符编译成对 this 的直接取属性（gpd），取不到就是
void，再取成员即抛「不能将 (void) 转换为 Object 类型」。所以方法体内引用
kag / Layer / Timer / dfAlpha / mbLeft 必须显式走 global。
"""
import pathlib
import re

P = pathlib.Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit\pipeline\build_ui_assets.py")
text = P.read_text(encoding="utf-8")

start = text.index('TJS_HEAD = """')
end = text.index('"""\n\n\ndef build_sysbuttons_ks')
head = text[start:end]

# 只处理 [iscript] 之后的部分，前面的注释不动
iso = head.index("[iscript]")
pre, body = head[:iso], head[iso:]

body = re.sub(r"(?<![\w.])kag\b", "global.kag", body)
body = body.replace("new Layer(", "new global.Layer(")
body = body.replace("new Timer(", "new global.Timer(")
body = re.sub(r"(?<![\w.])dfAlpha\b", "global.dfAlpha", body)
body = re.sub(r"(?<![\w.])mbLeft\b", "global.mbLeft", body)

P.write_text(text[:start] + pre + body + text[end:], encoding="utf-8")
print("global.kag   :", body.count("global.kag"))
print("global.Layer :", body.count("global.Layer"))
print("global.Timer :", body.count("global.Timer"))
print("global.dfAlpha:", body.count("global.dfAlpha"))
print("global.mbLeft:", body.count("global.mbLeft"))
