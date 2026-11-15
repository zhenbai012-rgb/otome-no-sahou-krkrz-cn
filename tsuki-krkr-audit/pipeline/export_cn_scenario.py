# -*- coding: utf-8 -*-
"""
从早期阶段已解包好的中文文本导出中文剧本。

来源：C:/Users/27828/Desktop/woork/dialogue_extract/chinese-texts.json
      早期已成功逆向 KID Fans Club 汉化 EXE 的 overlay（zlib + 索引，
      indexMD5 / fileBounds / zlibAdler32AndLengths 全部 passed），
      把 281 个中文 .s 解码成 GB18030 文本存进了 json。

本脚本把 game=01 的 Scenario 剧本导出到 scenario_cn/，统一 UTF-8，
供 convert_s3.py 用 QLIE_SRC=scenario_cn 读取。

误码还原分三层：
  1) 目录名 / 图片名 / 音频名：正确名 cp932 编码 -> gb18030 解码，正向反推
  2) 全角符号：＠ 用于【角色＠身份】，％ 用于语音标记，【】用于名字
  3) 音效名：中日剧本的 SE/BGM 指令序列一一对应，按序取日文原名 ——
     部分名字含 ー ～ ・ 等符号，在 cp932 与 gb18030 里码位不同，
     正向反推覆盖不全，序列对齐是 100% 准确的兜底
"""
import json, os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEXTS = Path("C:/Users/27828/Desktop/woork/dialogue_extract/chinese-texts.json")
OUT = ROOT / "scenario_cn"
JP = ROOT / "scenario_merged"
BS = chr(92)          # 反斜杠；用 chr 避免源码里的转义字面量


def collect_real_names():
    """收集剧本里可能引用的全部真实资源名（正确名）。"""
    names = set()
    # 剧本目录
    if JP.is_dir():
        for d in JP.iterdir():
            if d.is_dir():
                names.add(d.name)
    # 立绘角色目录
    for pack in ("data12", "data13", "data3", "data5", "data9",
                 "data10", "data14", "data15"):
        base = ROOT / "extracted" / pack / "立ち絵"
        if base.is_dir():
            for d in base.iterdir():
                if d.is_dir():
                    names.add(d.name)
    # 图片文件名（effect/ 等）
    for img in (ROOT / "extracted").glob("data*/画像/*/*"):
        if img.is_file() and img.suffix.lower() in (".png", ".jpg", ".bmp"):
            names.add(img.stem)
    # 音频文件名
    for pattern in ("data*/効果音/*", "data*/BGM/*", "data*/音楽/*"):
        for aud in (ROOT / "extracted").glob(pattern):
            if aud.is_file():
                names.add(aud.stem)
    return names


def build_mojibake_map():
    """正确名 --cp932编码--> 字节 --gb18030解码--> 误码名。

    注意：names 必须在构建 mapping 之前全部收集完。旧版本把图片名
    加进 names 的时机晚于循环，导致那批还原从未生效。
    """
    mapping = {}
    for real in collect_real_names():
        try:
            bad = real.encode("cp932").decode("gb18030")
        except Exception:
            continue
        if bad and bad != real:
            mapping[bad] = real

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
    return mapping


def audio_seq(text):
    """按出现顺序提取 seN / bgm / music01 指令的 file: 名。"""
    out = []
    for ln in text.splitlines():
        s = ln.strip()
        if len(s) < 2 or s[0] not in (BS, "^"):
            continue
        body = s[1:]
        head = body.split(",", 1)[0].strip().lower()
        is_se = head.startswith("se") and head[2:].isdigit()
        if not (is_se or head.startswith("bgm") or head == "music01"):
            continue
        params = body.split(",", 1)[1] if "," in body else ""
        f = ""
        for part in params.split(","):
            part = part.strip()
            if part.lower().startswith("file:"):
                f = part[5:].strip().strip('"')
                break
        out.append(f or "(stop)")
    return out


def build_audio_map(records):
    """中日剧本指令序列对齐，还原被误码的音效名。

    实测：中文与日文剧本的 SE 指令序列逐条一一对应（c00_01a 为 43:43）。
    汉化 EXE 把 Shift-JIS 音效名按 GBK 保存，产生 45 种误码、108 次引用；
    其中含 ー ～ ・ 的名字正向反推无法还原，用序列对齐可全部命中。
    """
    cn_seq = {}
    for rec in records:
        rel = norm_entry(rec["entry"]).replace(BS, "/").lower()
        cn_seq[rel] = audio_seq(rec.get("text") or "")

    mapping = {}
    paired = 0
    for jp in JP.rglob("*.s"):
        rel = jp.relative_to(JP).as_posix().lower()
        cn = cn_seq.get(rel)
        if cn is None:
            continue
        jp_names = audio_seq(jp.read_bytes().decode("cp932", errors="replace"))
        if len(cn) != len(jp_names):
            continue
        paired += 1
        for bad, real in zip(cn, jp_names):
            if bad in ("(stop)", "none", "") or real in ("(stop)", "none", ""):
                continue
            if bad == real:
                continue
            if any(ord(c) > 127 for c in bad):
                mapping[bad] = real
    print("  序列对齐：配对 %d 个剧本，还原 %d 个音效名" % (paired, len(mapping)))
    return mapping


def motion_seq(text):
    """按出现顺序提取 ^effect,motion: 的名字。"""
    out = []
    for ln in text.splitlines():
        s = ln.strip()
        if s.lower().startswith("^effect,motion:"):
            v = s.split(",", 1)[1].split(":", 1)[-1].split(",")[0].strip()
            out.append(v)
    return out


def build_fx_map(records):
    """中日剧本 ^effect,motion: 指令序列对齐，还原被误码的特效名。

    日文原版有 16 种 motion（振動 / 横衝撃 / フラッシュ点滅 ...）。
    正向 cp932->gb18030 只能覆盖 12 种，含「点滅」「２」的字节在 gb18030
    里解码失败；序列对齐是 100% 准确的兜底，也是纯粹以原版文件为依据。
    """
    cn_seq = {}
    for rec in records:
        rel = norm_entry(rec["entry"]).replace(BS, "/").lower()
        cn_seq[rel] = motion_seq(rec.get("text") or "")
    mapping = {}
    for jp in JP.rglob("*.s"):
        rel = jp.relative_to(JP).as_posix().lower()
        cn = cn_seq.get(rel)
        if cn is None:
            continue
        jp_names = motion_seq(jp.read_bytes().decode("cp932", errors="replace"))
        if len(cn) != len(jp_names):
            continue
        for bad, real in zip(cn, jp_names):
            if bad != real:
                mapping[bad] = real
    print("  motion 名对齐：还原 %d 种" % len(mapping))
    return mapping


MOJIBAKE = sorted(build_mojibake_map().items(), key=lambda kv: -len(kv[0]))


def fix_text(text):
    # 长串优先，避免短串先替换破坏长串
    for bad, real in MOJIBAKE:
        text = text.replace(bad, real)
    return text


def norm_entry(entry):
    p = entry.replace(BS, "/")
    if p.lower().startswith("scenario/"):
        p = p[len("scenario/"):]
    return fix_text(p)


def main():
    if not TEXTS.exists():
        raise SystemExit("找不到中文文本：" + str(TEXTS))
    data = json.loads(TEXTS.read_text(encoding="utf-8"))
    cn = [x for x in data
          if x.get("game") == "01"
          and x.get("entry", "").lower().startswith("scenario" + BS)]

    # 序列对齐结果并入还原表（同键以对齐结果为准），再按长度重排
    audio = build_audio_map(cn)
    fx = build_fx_map(cn)
    merged = dict(MOJIBAKE)
    merged.update(audio)
    merged.update(fx)
    MOJIBAKE[:] = sorted(merged.items(), key=lambda kv: -len(kv[0]))
    print("误码还原表 %d 条（音频 %d / 特效名 %d）" % (
        len(MOJIBAKE), len(audio), len(fx)))
    print("game=01 中文剧本 %d 个" % len(cn))

    OUT.mkdir(parents=True, exist_ok=True)
    n = 0
    for rec in cn:
        rel = norm_entry(rec["entry"])
        dst = OUT / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        text = fix_text(rec.get("text") or "")
        # Keep genuine blank-line sentence boundaries; do not turn CRLF into
        # CRCRLF on Windows (that splits names/commands away from dialogue).
        text = text.replace("\r\n", "\n").replace("\r", "\n")
        dst.write_text(text, encoding="utf-8", newline="\n")
        n += 1
    print("导出 %d 个到 %s" % (n, OUT))

    jp = {p.relative_to(JP).as_posix() for p in JP.rglob("*.s")}
    cnset = {p.relative_to(OUT).as_posix() for p in OUT.rglob("*.s")}
    print("日文版 %d / 中文版 %d" % (len(jp), len(cnset)))
    print("仅中文版有:", sorted(cnset - jp)[:10])
    print("仅日文版有:", sorted(jp - cnset)[:10])


if __name__ == "__main__":
    main()
