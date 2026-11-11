# -*- coding: utf-8 -*-
"""
建立素材索引：文件名主干（小写） -> extracted 内的真实相对路径

覆盖四类：
  背景/立绘贴图  画像/<子目录>/<name>.<ext>   脚本引用 file:bg/BG34d
  音乐           音楽/<name>.ogg              脚本引用 file:BGM30
  音效           効果音/<name>.ogg            脚本引用 file:SE055
  语音           ボイス/<name>.ogg            脚本引用 ％ap_v_aeo0001
"""
import os, json, re
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
E = ROOT / "extracted"
OUT = ROOT / "asset_index.json"

IMG_EXT = (".png", ".jpg", ".bmp")
AUD_EXT = (".ogg", ".wav")


def scan(sub, exts, depth=2):
    """在 extracted/*/<sub>/ 下收集文件，返回 {小写主干: 相对路径}"""
    idx = {}
    for d in sorted(os.listdir(E)):
        base = E / d / sub
        if not base.is_dir():
            continue
        for root, dirs, files in os.walk(base):
            rel = Path(root).relative_to(base)
            if len(rel.parts) >= depth:
                continue
            for f in files:
                if not f.lower().endswith(exts):
                    continue
                stem = os.path.splitext(f)[0].lower()
                subkey = "/".join(p.lower() for p in rel.parts)
                full = f"{subkey}/{stem}" if subkey else stem
                parts = [x for x in (rel.as_posix().split("/") + [f]) if x and x != "."]
                val = "/".join([d, sub] + parts)
                idx.setdefault(full, val)
                idx.setdefault(stem, val)
    return idx


def main():
    index = {
        "img": scan("画像", IMG_EXT),
        "music": scan("音楽", AUD_EXT),
        "se": scan("効果音", AUD_EXT),
        "voice": scan("ボイス", AUD_EXT),
        "sprite": {},
    }
    # 立绘单独建：角色目录/文件名
    for d in ["data12", "data13", "data3", "data5", "data9", "data10", "data14", "data15"]:
        base = E / d / "立ち絵"
        if not base.is_dir():
            continue
        for ch in os.listdir(base):
            p = base / ch
            if not p.is_dir():
                continue
            for f in os.listdir(p):
                if f.lower().endswith(IMG_EXT):
                    index["sprite"].setdefault(
                        (ch + "/" + f).lower(), f"{d}/立ち絵/{ch}/{f}")

    # DPNG 容器 KAG3 读不了，索引改指向 fix_dpng.py 生成的标准 PNG 副本
    dpmap_path = ROOT / "dpng_map.json"
    if dpmap_path.exists():
        dpmap = json.loads(dpmap_path.read_text(encoding="utf-8"))
        for kind in ("img", "music", "se", "voice", "sprite"):
            index[kind] = {k: dpmap.get(v, v) for k, v in index[kind].items()}
        print(f"DPNG 索引改写：{len(dpmap)} 个可用副本")

    for k, v in index.items():
        print(f"{k:8} {len(v):6} 条")

    json.dump(index, open(OUT, "w", encoding="utf-8"), ensure_ascii=False)
    print(f"写出 {OUT} ({OUT.stat().st_size//1024} KB)")


if __name__ == "__main__":
    main()
