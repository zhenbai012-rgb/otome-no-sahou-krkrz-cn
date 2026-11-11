# -*- coding: utf-8 -*-
"""
从早期阶段已解包好的中文文本导出中文剧本。

来源：C:\\Users\\27828\\Desktop\\woork\\dialogue_extract\\chinese-texts.json
      早期已成功逆向 KID Fans Club 汉化 EXE 的 overlay（zlib + 索引，
      indexMD5 / fileBounds / zlibAdler32AndLengths 全部 passed），
      把 281 个中文 .s 解码成 GB18030 文本存进了 json。

本脚本把 game=01 的 Scenario\* 导出到 scenario_cn/，统一 UTF-8，
供 convert_s3.py 用 QLIE_SRC=scenario_cn 读取。
"""
import json, os, re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEXTS = Path(r"C:\Users\27828\Desktop\woork\dialogue_extract\chinese-texts.json")
OUT = ROOT / "scenario_cn"

def build_mojibake_map():
    """汉化版把 Shift-JIS 路径按 GBK 保存，产生固定误码。

    反向推导：正确名 --cp932编码--> 字节 --gb18030解码--> 误码名。
    数据源是本机实际解包出来的目录名，不靠人工猜。
    """
    names = set()
    # 剧本目录
    jp = ROOT / "scenario_merged"
    if jp.is_dir():
        for d in jp.iterdir():
            if d.is_dir():
                names.add(d.name)
    # 立绘角色目录
    import os
    for pack in ("data12", "data13", "data3", "data5", "data9",
                 "data10", "data14", "data15"):
        base = ROOT / "extracted" / pack / "立ち絵"
        if base.is_dir():
            for d in base.iterdir():
                if d.is_dir():
                    names.add(d.name)
    mapping = {}
    for real in names:
        try:
            bad = real.encode("cp932").decode("gb18030")
        except Exception:
            continue
        if bad and bad != real:
            mapping[bad] = real

    # 图片文件名（effect/ 等）同样可能有误码
    for img in (ROOT / "extracted").glob("data*/画像/*/*"):
        if img.is_file() and img.suffix.lower() in (".png", ".jpg", ".bmp"):
            names.add(img.stem)

    # 关键：汉化版剧本里的语音标记 ％、名字括号 【】、标点等
    # 沿用了原版 Shift-JIS 字节，早期按 GB18030 导出时被解成生僻汉字。
    # 反推还原后，27k+ 处名字行与语音行才能被转换器正确识别。
    # 全角 ASCII（＠ 尤其关键：QLIE 名字用【角色＠身份】格式）＋ 日文标点
    syms = ("％【】「」『』、。！？…ー～・※♪"
            "＠＃＄＆＊＋，－．／：；＜＝＞＼＾＿｜￣"
            "＂＇（）０１２３４５６７８９")
    for sym in syms:
        try:
            bad = sym.encode("cp932").decode("gb18030")
        except Exception:
            continue
        if bad and bad != sym:
            mapping[bad] = sym
    # 长串优先，避免短串先替换破坏长串
    return sorted(mapping.items(), key=lambda kv: -len(kv[0]))


MOJIBAKE = build_mojibake_map()


def fix_text(text):
    for bad, real in MOJIBAKE:
        text = text.replace(bad, real)
    return text


def norm_entry(entry):
    p = entry.replace("\\", "/")
    if p.lower().startswith("scenario/"):
        p = p[len("scenario/"):]
    return fix_text(p)


def main():
    if not TEXTS.exists():
        raise SystemExit(f"找不到中文文本：{TEXTS}")
    data = json.loads(TEXTS.read_text(encoding="utf-8"))
    cn = [x for x in data
          if x.get("game") == "01"
          and x.get("entry", "").lower().startswith("scenario\\")]
    print(f"误码还原表 {len(MOJIBAKE)} 条（样例 {MOJIBAKE[:3]}）")
    print(f"game=01 中文剧本 {len(cn)} 个")

    OUT.mkdir(parents=True, exist_ok=True)
    n = 0
    for rec in cn:
        rel = norm_entry(rec["entry"])
        dst = OUT / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        text = rec.get("text") or ""
        # 内容里引用的路径 / 立绘目录名同样有误码
        text = fix_text(text)
        dst.write_text(text, encoding="utf-8")
        n += 1
    print(f"导出 {n} 个到 {OUT}")

    # 报告：哪些文件名与日文版不一致
    jp = {p.relative_to(ROOT / "scenario_merged").as_posix()
          for p in (ROOT / "scenario_merged").rglob("*.s")}
    cnset = {p.relative_to(OUT).as_posix() for p in OUT.rglob("*.s")}
    print(f"日文版 {len(jp)} / 中文版 {len(cnset)}")
    print("仅中文版有:", sorted(cnset - jp)[:10])
    print("仅日文版有:", sorted(jp - cnset)[:10])


if __name__ == "__main__":
    main()
