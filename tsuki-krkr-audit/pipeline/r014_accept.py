"""Shared R014 build inputs: version identity plus the tracked Android bootstrap.

R014 changes exactly two generated scripts versus the accepted R013 candidate:

  * startup.tjs: the production Android prefix now comes from
    krkr/system/tsuki_android_startup.tjs (typeof guard/default false);
  * system/tsuki_accept_config.tjs: only app version/build identity (34).

No planned algorithm, native library, media, first.ks or acceptance behavior is
changed.
"""
from __future__ import annotations

from pathlib import Path

import r013_accept as R

VERSION_CODE = 34
VERSION_NAME = "0.3.2-r014"
BUILD_ID = "R014-0.3.2-r014"

STARTUP_PREFIX = R.AUDIT / "krkr/system/tsuki_android_startup.tjs"
STAGE = Path("D:/Dev/TsukiAndroid/r014-stage")
OLD_PREFIX = (
    'global.TsukiTouchInput=true;System.drawThreadNum=4;'
    'Debug.logLocation=System.dataPath;if(global.TsukiLogToFile===true)'
    'Debug.startLogToFile();\n')


def build_config() -> dict:
    old = (R.VERSION_CODE, R.VERSION_NAME, R.BUILD_ID)
    R.VERSION_CODE, R.VERSION_NAME, R.BUILD_ID = VERSION_CODE, VERSION_NAME, BUILD_ID
    try:
        return R.build_config()
    finally:
        R.VERSION_CODE, R.VERSION_NAME, R.BUILD_ID = old


def config_script(config: dict) -> bytes:
    text = ("// R014 acceptance identity/tables/times (generated). Fixed arrays are the\n"
            "// accepted R012 arrays; hashes are checked at build time and logged on device.\n"
            "global.SD_CFG=" + R.tjs_literal(config) + ";\n")
    return R.unicode_script(text)


def startup_prefix_text() -> str:
    return STARTUP_PREFIX.read_text(encoding="utf-8").replace("\r\n", "\n").rstrip("\n") + "\n"