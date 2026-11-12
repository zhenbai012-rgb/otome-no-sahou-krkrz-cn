# -*- coding: utf-8 -*-
"""检查本会话能否真正移动鼠标光标（决定实机点击测试是否可行）。"""
import ctypes
import ctypes.wintypes as w

u = ctypes.windll.user32
pt = w.POINT()
u.GetCursorPos(ctypes.byref(pt))
print("初始光标", pt.x, pt.y)
ok = u.SetCursorPos(300, 300)
print("SetCursorPos 返回", ok)
u.GetCursorPos(ctypes.byref(pt))
print("移动后光标", pt.x, pt.y)
print("屏幕", u.GetSystemMetrics(0), "x", u.GetSystemMetrics(1))
print("能移动:", pt.x == 300 and pt.y == 300)
