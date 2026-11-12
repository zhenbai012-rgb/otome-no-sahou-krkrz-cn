# -*- coding: utf-8 -*-
"""
把 KAG3 的 Config.tjs 改写成原版《近月少女的礼仪》界面参数。

所有数值来源：
  extracted/data0/system/etc/game.dat                 ScreenWidth/Height = 1280x720
  extracted/data12/avg2/imoscripter_template_message.txt  fontsize 24 / textarea 920x300
  extracted/data7/avg/window/layout_window.s         名字框 20px 白色、按钮坐标
  extracted/data7/avg/window/windowframe_full__1.png 框体配色

Config.tjs 里这些项默认被 `;` 注释掉；启用的同时改值。
每次 stage_run.py 会从 KAG3 模板重拷 Config.tjs，所以本脚本必须在装配后运行。
"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CFG = ROOT / "runtime" / "run" / "data" / "system" / "Config.tjs"

# key -> 新值（TJS 字面量）
VALUES = {
    # --- 窗口尺寸（原版 1280x720，KAG3 默认 640x480 是界面差异的最大来源）---
    "scWidth":  "1280",
    "scHeight": "720",

    # --- 层数 ---
    "numCharacterLayers": "16",
    "numMessageLayers":   "4",
    "numSEBuffers":       "6",   # buf0=语音, buf1-3=SE

    # --- 消息窗框体 ---
    "frameGraphic": '"msgwindow"',  # 模板 $window01 / WindowFrame_Window,
    "frameColor":   "0x1a1020",
    "frameOpacity": "0",     # 按钮已合成进框体图，叠色会把它压暗,

    # --- 文字区内边距：原版 textarea 920x300，(1280-920)/2 = 180 ---
    "marginL": "180",
    "marginT": "44",
    "marginR": "180",
    "marginB": "60",   # 按钮合成在框底，文字区止于框内 240,

    # --- 消息层位置：底部 300px 通栏 ---
    "ml": "0",
    "mt": "420",
    "mw": "1280",
    "mh": "300",

    # --- 排版（原版 fontsize 24，白字，非粗体，明朝体）---
    "defaultAutoReturn":  "true",
    "marginRCh":          "2",
    "defaultFontSize":    "24",
    "defaultLineSpacing": "8",
    "defaultPitch":       "0",
    "userFace":           '"SimHei,黑体,Microsoft YaHei,SimSun,ＭＳ Ｐ明朝"',
    "defaultChColor":     "0xffffff",
    "defaultBold":        "false",

    # --- 隐藏 KAG3 自带菜单栏（原版是自绘按钮）---
    "menu.visible": "false",
}

KEY_RE = re.compile(r"^(\s*);([A-Za-z_][\w.]*)\s*=")


def apply(path=CFG):
    path = Path(path)
    if not path.exists():
        raise FileNotFoundError(f"找不到 {path}，先跑 stage_run.py")
    lines = path.read_text(encoding="utf-8").splitlines()
    out, hits = [], {}
    for ln in lines:
        m = KEY_RE.match(ln)
        if m and m.group(2) in VALUES:
            key = m.group(2)
            indent = m.group(1)
            # 保留行尾注释，替换整行的赋值部分
            comment = ""
            cm = re.search(r"//.*$", ln)
            if cm:
                comment = "  " + cm.group(0)
            out.append(f"{indent}{key} = {VALUES[key]};{comment}")
            hits[key] = hits.get(key, 0) + 1
        else:
            out.append(ln)
    path.write_text("\n".join(out) + "\n", encoding="utf-8")

    missing = [k for k in VALUES if k not in hits]
    print(f"Config.tjs 改写 {len(hits)} 项 / 共 {len(VALUES)} 项")
    if missing:
        print("  未命中的键（可能模板版本不同，需人工检查）:", ", ".join(missing))
    return hits, missing


if __name__ == "__main__":
    apply()
