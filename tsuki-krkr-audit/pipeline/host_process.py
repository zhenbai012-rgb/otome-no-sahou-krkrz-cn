"""Keep hidden legacy Win32 KAG's idle loop awake without sending game input.

Reproduced at the first timed wait: all workers asleep, main thread in
NtUserWaitMessage. A WM_NULL wakes native idle delivery and the same archive
continues. Android's SDL loop and shipped scripts are unchanged.
"""
import ctypes
from ctypes import wintypes
import os
import subprocess
import time

def wait_engine(process,timeout):
    if os.name!='nt':return process.wait(timeout=timeout)
    user=ctypes.WinDLL('user32',use_last_error=True)
    callback=ctypes.WINFUNCTYPE(wintypes.BOOL,wintypes.HWND,wintypes.LPARAM)
    user.EnumWindows.argtypes=[callback,wintypes.LPARAM]
    user.GetWindowThreadProcessId.argtypes=[wintypes.HWND,ctypes.POINTER(wintypes.DWORD)]
    user.PostMessageW.argtypes=[wintypes.HWND,wintypes.UINT,wintypes.WPARAM,wintypes.LPARAM]
    windows=[]
    @callback
    def collect(handle,_):
        pid=wintypes.DWORD();user.GetWindowThreadProcessId(handle,ctypes.byref(pid))
        if pid.value==process.pid:windows.append(handle)
        return True
    deadline=time.monotonic()+timeout;enumerated=0
    while process.poll() is None:
        now=time.monotonic()
        if now>=deadline:raise subprocess.TimeoutExpired(process.args,timeout)
        if now-enumerated>=.25:
            windows.clear();user.EnumWindows(collect,0);enumerated=now
        for handle in windows:
            pid=wintypes.DWORD();user.GetWindowThreadProcessId(handle,ctypes.byref(pid))
            if pid.value==process.pid:user.PostMessageW(handle,0,0,0) # WM_NULL, no input
        try:return process.wait(timeout=min(.02,deadline-now))
        except subprocess.TimeoutExpired:pass
    return process.returncode
