# -*- coding: utf-8 -*-
r"""把 QLIE 的 UI 布局脚本（layout_*.s）解析成结构化表。

原版每个 UI 画面（config / saveload / albummode / memorymode / title …）都是
「\scp,对象名」开一段，后面跟若干属性指令。手抄坐标既慢又容易错，所以这里
把属性抽成 dict，供 build_ui_assets 直接生成素材与 TJS。

    py -3.14 pipeline/parse_ui_layout.py                # 解析全部已知画面
    py -3.14 pipeline/parse_ui_layout.py config         # 只解析一个

产物：build/ui_layout.json
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "build" / "ui_layout.json"

# 画面名 -> 布局文件（相对 extracted/）
SCREENS = {
    "saveload": ["data11/script/saveload/layout_save.s",
                 "data11/script/saveload/layout_load.s"],
    "title":    ["data11/script/title/layout.s"],
    "config":   ["data11/script/config/layout_common.s",
                 "data11/script/config/layout_basic.s",
                 "data11/script/config/layout_text.s",
                 "data11/script/config/layout_sound.s",
                 "data11/script/config/layout_voice.s",
                 "data11/script/config/layout_term.s"],
    "album":    ["data11/script/albummode/layout.s"],
    "memory":   ["data11/script/memorymode/layout.s"],
}

SCP_RE = re.compile(r"^\\scp,(.+?)\s*$")
KV_RE = re.compile(r"^\\([a-z]+)(?:,|\s+)(.*)$")


def unquote(s):
    s = s.strip()
    if len(s) >= 2 and s[0] == '"' and s[-1] == '"':
        return s[1:-1]
    return s


def parse_file(path):
    """返回 [ {name, base, frames, pos, pri, action, arg, text, textsize, ...} ]"""
    text = path.read_bytes().decode("cp932", errors="replace")
    objs, cur = [], None
    for raw in text.splitlines():
        line = raw.strip()
        if not line:
            continue
        m = SCP_RE.match(line)
        if m:
            cur = {"name": m.group(1), "frames": {}, "pos": None}
            objs.append(cur)
            continue
        if cur is None:
            continue
        m = KV_RE.match(line)
        if not m:
            continue
        key, rest = m.group(1), m.group(2)

        if key == "l":                       # 底图 / 容器
            parts = [unquote(p) for p in rest.split(",")]
            cur["base"] = parts[0]
            if len(parts) > 1:
                cur["extra"] = parts[1:]
        elif key == "li":                    # 图像槽 N
            mm = re.match(r'(\d+)\s*,\s*(.*)$', rest)
            if mm:
                # 键统一用字符串：JSON 往返后本来就是字符串，避免下游两种写法
                cur["frames"][mm.group(1)] = unquote(mm.group(2))
        elif key == "p":                     # x,y,pri
            nums = [n for n in rest.split(",") if n.strip()]
            if len(nums) >= 2:
                cur["pos"] = [int(float(nums[0])), int(float(nums[1]))]
                if len(nums) >= 3:
                    cur["pri"] = int(float(nums[2]))
        elif key == "us":                    # 动作
            cur["action"] = unquote(rest.split(",")[0])
        elif key == "ui":                    # 动作参数
            try:
                cur["arg"] = int(float(rest.strip()))
            except ValueError:
                cur["arg"] = rest.strip()
        elif key == "ts":                    # 文本区
            cur["textsize"] = [int(float(v)) for v in rest.split(",") if v.strip()]
        elif key == "o":                     # 文本内容
            cur["text"] = unquote(rest)
        elif key == "m":                     # 帧号
            try:
                cur["frame"] = int(float(rest.strip()))
            except ValueError:
                pass
        elif key in ("sp", "vtn", "tab"):
            cur[key] = rest.strip()
        elif key in ("d", "e", "cc", "ck", "mc", "ns", "kwl", "lk", "fo", "mi"):
            cur.setdefault("flags", []).append(key)
    return objs


def main():
    only = sys.argv[1] if len(sys.argv) > 1 else None
    result = {}
    for name, files in SCREENS.items():
        if only and only != name:
            continue
        objs = []
        for rel in files:
            p = ROOT / "extracted" / rel
            if not p.exists():
                print("  缺少", rel)
                continue
            for o in parse_file(p):
                o["src"] = Path(rel).stem
                objs.append(o)
        result[name] = objs
        btns = [o for o in objs if o.get("action")]
        print("%-9s 对象 %3d / 带动作 %3d / 布局文件 %d"
              % (name, len(objs), len(btns), len(files)))

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(result, ensure_ascii=False, indent=1), encoding="utf-8")
    print("->", OUT)


if __name__ == "__main__":
    main()
