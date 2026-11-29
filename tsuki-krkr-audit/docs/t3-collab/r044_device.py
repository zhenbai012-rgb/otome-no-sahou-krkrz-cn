"""Small USB driver for the R044 title GPU check.

Only uses adb + the app's own diagnostics: no root, no data wipe, no archive
replacement.  Subcommands are deliberately separate so the title screen can be
driven step by step (config open/close, screenshots, CSV pulls).

    python -X utf8 docs/t3-collab/r044_device.py cfg --gpu on
    python -X utf8 docs/t3-collab/r044_device.py launch
    python -X utf8 docs/t3-collab/r044_device.py tap-text "开始游戏"
    python -X utf8 docs/t3-collab/r044_device.py csv --tag gpu-on
    python -X utf8 docs/t3-collab/r044_device.py shot --tag title
    python -X utf8 docs/t3-collab/r044_device.py tap --x 640 --y 500
    python -X utf8 docs/t3-collab/r044_device.py logcat --tag gpu-on
"""
from pathlib import Path
import argparse
import json
import subprocess
import sys
import time
import xml.etree.ElementTree as ET

ADB = Path('D:/Dev/TsukiAndroid/sdk/platform-tools/adb.exe')
SERIAL = '4938daea'
PKG = 'local.tsukiotome.probe'
LAUNCHER = f'{PKG}/jp.wamsoft.krkrz.TsukiLauncherActivity'
ROOT = '/data/user/0/local.tsukiotome.probe/files/tsuki-integrated'
HERE = Path(__file__).resolve().parent
AUDIT = HERE.parents[1]
WORK = AUDIT.parent / '.local/r044-device'
WORK.mkdir(parents=True, exist_ok=True)


def adb(*args, binary=False, check=True):
    result = subprocess.run([str(ADB), '-s', SERIAL, *map(str, args)], capture_output=True)
    if check and result.returncode:
        raise SystemExit(f'adb {" ".join(map(str, args))} failed: '
                         + result.stderr.decode('utf8', 'replace')[-1500:])
    return result.stdout if binary else result.stdout.decode('utf8', 'replace')


def app(*args, binary=False, check=True):
    """Run a shell command as the app, so its private files are readable."""
    quoted = ' '.join(f'"{a}"' if ' ' in str(a) else str(a) for a in args)
    return adb('shell', f'run-as {PKG} {quoted}', binary=binary, check=check)


def pull_app_text(path):
    result = adb('shell', f'run-as {PKG} cat {path}', check=False)
    return result


def cfg_bytes(gpu_on):
    text = ('# TsukiOtome runtime config\r\n'
            '# accepted values: only exact lowercase true/false\r\n'
            'shutter_planned=false\r\n'
            f'title_gpu={"true" if gpu_on else "false"}\r\n')
    return b'\xff\xfe' + text.encode('utf-16-le')


def stage_cfg(gpu_on):
    tmp = WORK / 'tsuki-runtime.cfg'
    tmp.write_bytes(cfg_bytes(gpu_on))
    adb('push', str(tmp), '/data/local/tmp/tsuki-runtime.cfg')


def cmd_cfg(args):
    """Write the strict UTF-16LE runtime config the scripts consume."""
    stage_cfg(args.gpu == 'on')
    adb('shell', f'run-as {PKG} cp /data/local/tmp/tsuki-runtime.cfg {ROOT}/tsuki-runtime.cfg')
    print(adb('shell', f'run-as {PKG} cat {ROOT}/tsuki-runtime.cfg', check=False).replace('\x00', ''))


def cmd_play(args):
    """Tap 开始游戏 and re-apply the staged config in the same shell call.

    The launcher's startGameAndFinish() rewrites tsuki-runtime.cfg with only
    shutter_planned, which would silently drop title_gpu.  The game reads the
    file once, seconds later during first.ks, so rewriting it immediately after
    the tap keeps the requested preference without touching the APK.
    """
    stage_cfg(args.gpu == 'on')
    adb('shell', 'uiautomator dump /sdcard/ui.xml')
    xml = adb('shell', 'cat /sdcard/ui.xml')
    (WORK / 'ui-play.xml').write_text(xml, 'utf8')
    bounds = find_bounds(xml, '开始游戏')
    if not bounds:
        raise SystemExit(f'开始游戏 not found (see {WORK / "ui-play.xml"})')
    x = (bounds[0] + bounds[2]) // 2
    y = (bounds[1] + bounds[3]) // 2
    copies = '; '.join([f'run-as {PKG} cp /data/local/tmp/tsuki-runtime.cfg {ROOT}/tsuki-runtime.cfg'] * 6)
    print(f'tap 开始游戏 at {x},{y} then re-apply title_gpu={args.gpu}')
    adb('shell', f'input tap {x} {y}; {copies}')
    time.sleep(args.wait)


def cmd_launch(args):
    adb('shell', f'am force-stop {PKG}')
    time.sleep(1)
    adb('shell', f'am start -n {LAUNCHER}')
    time.sleep(args.wait)


def cmd_game(args):
    """Start the game directly.

    The launcher's "开始游戏" rewrites tsuki-runtime.cfg with only
    shutter_planned, which would drop title_gpu; starting KrkrzActivity with
    the same assetRoot keeps the config this check just wrote.
    """
    adb('shell', f'am force-stop {PKG}')
    time.sleep(1)
    adb('shell', f'am start -n {PKG}/jp.wamsoft.krkrz.KrkrzActivity '
                 f'--es assetRoot {ROOT}/')
    time.sleep(args.wait)


def cmd_dump(args):
    adb('shell', 'uiautomator dump /sdcard/ui.xml')
    xml = adb('shell', 'cat /sdcard/ui.xml')
    path = WORK / f'ui-{args.tag}.xml'
    path.write_text(xml, 'utf8')
    try:
        root = ET.fromstring(xml)
    except ET.ParseError:
        print(xml[:2000])
        return
    for node in root.iter('node'):
        text = node.get('text') or ''
        if text.strip():
            print(f"{node.get('bounds')}  {text!r}")


def find_bounds(xml, needle):
    try:
        root = ET.fromstring(xml)
    except ET.ParseError:
        return None
    for node in root.iter('node'):
        if (node.get('text') or '').strip() == needle:
            raw = node.get('bounds', '')
            # [x1,y1][x2,y2]
            nums = [int(v) for v in raw.replace('][', ',').strip('[]').split(',')]
            return nums
    return None


def cmd_tap_text(args):
    adb('shell', 'uiautomator dump /sdcard/ui.xml')
    xml = adb('shell', 'cat /sdcard/ui.xml')
    (WORK / 'ui-tap.xml').write_text(xml, 'utf8')
    bounds = find_bounds(xml, args.text)
    if not bounds:
        raise SystemExit(f'text not found: {args.text!r} (see {WORK / "ui-tap.xml"})')
    x = (bounds[0] + bounds[2]) // 2
    y = (bounds[1] + bounds[3]) // 2
    print(f'tap {args.text!r} at {x},{y} bounds={bounds}')
    adb('shell', f'input tap {x} {y}')


def cmd_tap(args):
    print(f'tap {args.x},{args.y}')
    adb('shell', f'input tap {args.x} {args.y}')


def cmd_shot(args):
    remote = '/sdcard/r044shot.png'
    adb('shell', f'screencap -p {remote}')
    local = WORK / f'shot-{args.tag}.png'
    adb('pull', remote, str(local))
    adb('shell', f'rm -f {remote}')
    print(local)


def read_csv():
    out = adb('shell', f'run-as {PKG} cat {ROOT}/title-gpu-runtime.csv', check=False)
    return out.replace('\r\n', '\n').replace('\x00', '')


def cmd_csv(args):
    text = read_csv()
    local = WORK / f'csv-{args.tag}.csv'
    local.write_text(text, 'utf8')
    print(text[-4000:])
    print(local)


def cmd_ready(args):
    print(adb('shell', f'run-as {PKG} cat {ROOT}/ready.json', check=False))


def cmd_logcat(args):
    adb('shell', 'logcat -d -v time')
    out = adb('shell', 'logcat -d -v brief')
    lines = [ln for ln in out.splitlines()
             if any(k in ln for k in ('TITLE_GPU', 'TSR_CFG', 'QLIE_PERF', 'krkrz', 'DEBUG'))]
    local = WORK / f'logcat-{args.tag}.txt'
    local.write_text('\n'.join(lines), 'utf8')
    print('\n'.join(lines[-80:]))
    print(local)


def cmd_kill(args):
    adb('shell', f'am force-stop {PKG}')


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('cfg'); p.add_argument('--gpu', choices=['on', 'off'], required=True)
    p.set_defaults(func=cmd_cfg)
    p = sub.add_parser('launch'); p.add_argument('--wait', type=float, default=5)
    p.set_defaults(func=cmd_launch)
    p = sub.add_parser('game'); p.add_argument('--wait', type=float, default=20)
    p.set_defaults(func=cmd_game)
    p = sub.add_parser('play')
    p.add_argument('--gpu', choices=['on', 'off'], default='on')
    p.add_argument('--wait', type=float, default=20)
    p.set_defaults(func=cmd_play)
    p = sub.add_parser('dump'); p.add_argument('--tag', default='ui')
    p.set_defaults(func=cmd_dump)
    p = sub.add_parser('tap-text'); p.add_argument('text')
    p.set_defaults(func=cmd_tap_text)
    p = sub.add_parser('tap'); p.add_argument('--x', type=int, required=True); p.add_argument('--y', type=int, required=True)
    p.set_defaults(func=cmd_tap)
    p = sub.add_parser('shot'); p.add_argument('--tag', required=True)
    p.set_defaults(func=cmd_shot)
    p = sub.add_parser('csv'); p.add_argument('--tag', required=True)
    p.set_defaults(func=cmd_csv)
    p = sub.add_parser('ready'); p.set_defaults(func=cmd_ready)
    p = sub.add_parser('logcat'); p.add_argument('--tag', required=True)
    p.set_defaults(func=cmd_logcat)
    p = sub.add_parser('kill'); p.set_defaults(func=cmd_kill)
    args = ap.parse_args()
    args.func(args)


if __name__ == '__main__':
    main()