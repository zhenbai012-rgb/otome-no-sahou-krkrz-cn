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
import atexit
from pathlib import Path

_test_archives=set()
def _compact_test_runs():
    """Discard reproducible archives; retain two compact marked runs per suite."""
    import json,shutil,struct
    from PIL import Image
    root=Path('D:/Dev/TsukiAndroid').resolve()
    for archive in _test_archives:
        run=archive.parent.resolve()
        if not run.is_relative_to(root) or run==root:continue
        archive.unlink(missing_ok=True)
        (run/'patch.xp3').unlink(missing_ok=True)
        for bitmap in run.rglob('*.bmp'):
            try:
                raw=bitmap.read_bytes()
                if raw[:2]==b'BM' and struct.unpack_from('<H',raw,28)[0]==32:
                    offset=struct.unpack_from('<I',raw,10)[0];w,h=struct.unpack_from('<ii',raw,18)
                    im=Image.frombytes('RGBA',(w,abs(h)),raw[offset:],'raw','BGRA',0,-1 if h>0 else 1)
                    im.save(bitmap.with_suffix('.png'))
                else:
                    with Image.open(bitmap) as im:im.save(bitmap.with_suffix('.png'))
                bitmap.unlink()
            except (OSError,ValueError):pass
        marker=run/'.host-test-workspace.json'
        marker.write_text(json.dumps(dict(transient_archive_removed=True)),encoding='utf8')
        # Only our newly marked random-run siblings; never user saves/preview.
        if len(run.name)==32 and all(c in '0123456789abcdef' for c in run.name):
            siblings=sorted((p for p in run.parent.iterdir() if p.is_dir() and len(p.name)==32 and all(c in '0123456789abcdef' for c in p.name) and (p/'.host-test-workspace.json').is_file()),key=lambda p:(p/'.host-test-workspace.json').stat().st_mtime,reverse=True)
            for old in siblings[2:]:
                if old.resolve().is_relative_to(run.parent.resolve()):shutil.rmtree(old)

def write_test_xp3(path,files):
    """Explicit temporary-test writer. Persistent desktop previews use the other writer."""
    path=Path(path).resolve()
    root=Path('D:/Dev/TsukiAndroid').resolve()
    if not path.is_relative_to(root) or path.name!='data.xp3' or 'preview' in path.parts:
        raise ValueError('Test archive must stay in its disposable host workspace')
    if not _test_archives:atexit.register(_compact_test_runs)
    _test_archives.add(path)
    return write_silent_xp3(path,files)

def write_split_test_xp3(path,files):
    """A tiny per-run patch plus a hard link to the shared immutable main XP3."""
    from full_payload import shared_assets,collect
    archive,_=shared_assets(collect())
    # A fixture can launch several processes in the same run directory. Its
    # previous data.xp3 is a hard link to shared immutable media: opening it with
    # wb would truncate every linked preview. Detach before writing test bytes.
    path=Path(path)
    if path.exists():
        root=Path('D:/Dev/TsukiAndroid').resolve()
        if not path.resolve().is_relative_to(root) or 'preview' in path.resolve().parts:
            raise ValueError('Refusing to detach non-test archive')
        path.unlink()
    write_test_xp3(path,files)
    patch=path.with_name('patch.xp3');os.replace(path,patch);os.link(archive,path)

def write_silent_xp3(path,files):
    """Mute isolated test mixer output, preserving real decoding/timing/volumes.

    Production Android packaging never calls this host-only adapter.
    """
    from stage_android_probe import write_xp3
    raw=files['startup.tjs']
    encoding='utf-16' if raw.startswith((b'\xff\xfe',b'\xfe\xff')) else 'utf-8-sig'
    prelude=('global.TsukiHostMuted=true;WaveSoundBuffer.globalVolume=0;'
             'if(WaveSoundBuffer.globalVolume!=0)throw "Host audio mute failed";'
             'Debug.message("HOST_AUDIO_MUTED final mixer=0; decoding and channel volume unchanged");\n')
    muted=dict(files)
    muted['startup.tjs']=b'\xff\xfe'+(prelude+raw.decode(encoding)).encode('utf-16-le')
    return write_xp3(path,muted)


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
