# -*- coding: utf-8 -*-
"""
从 root*.s 生成章节流程表

root.s 的结构是：

    @@C00_01A
    \\jmp,@@TOP,"Scenario\\本編\\C00_01A.s"
    @@C00_01A_end

标签按顺序排列，所以「下一个文件」= 同一流程表里当前章节之后的第一个章节。
`_RouteFile` 指向当前使用的流程表（root.s / rootafter.s / rootapril.s）。

产物：krkr/system/flowmap.tjs，供运行时解析 \\sub,@@!FilejumpName。
"""
import os, re, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
SRC = ROOT / "scenario_merged"
OUT = ROOT / "krkr" / "system" / "flowmap.tjs"

JMP_RE = re.compile(r'^\\jmp,\s*@@TOP\s*,\s*"([^"]+)"')
LABEL_RE = re.compile(r"^@@([A-Za-z0-9_]+)\s*$")


def norm(path):
    """把 'Scenario\\本編\\C00_01A.s' 规整成工程内的 storage 路径。"""
    p = path.replace("\\", "/")
    low = p.lower()
    for pref in ("scenario/", "script/", "avg/", "avg2/"):
        i = low.find(pref)
        if i >= 0:
            p = p[i + len(pref):]
            break
    p = re.sub(r"\.s$", "", p, flags=re.I)
    return p


def parse_root(path):
    """返回 [(label, storage)]，保持文件内顺序。"""
    out = []
    t = path.read_bytes().decode("cp932", errors="replace")
    lines = t.splitlines()
    for i, ln in enumerate(lines):
        s = ln.strip()
        m = LABEL_RE.match(s)
        if not m:
            continue
        label = m.group(1)
        for nxt in lines[i + 1:i + 4]:
            jm = JMP_RE.match(nxt.strip())
            if jm:
                out.append((label, norm(jm.group(1))))
                break
    return out


def main():
    roots = {}
    for f in sorted(SRC.glob("*.s")):
        entries = parse_root(f)
        if entries:
            roots[f.stem] = entries
            print(f"{f.name:16} 章节 {len(entries):3} 个")

    flow = {}
    for name, entries in roots.items():
        pairs = {}
        for idx, (label, storage) in enumerate(entries):
            nxt = entries[idx + 1][1] if idx + 1 < len(entries) else ""
            pairs[storage] = nxt
        flow[name] = pairs

    # 全库唯一性的补充表：同一文件若只在一个流程表出现，就能全局复用
    flat = {}
    multi = 0
    for name, pairs in flow.items():
        for k, v in pairs.items():
            if k in flat and flat[k] != v:
                multi += 1
                continue
            flat.setdefault(k, v)

    print(f"\n流程表 {len(flow)} 个，唯一条目 {len(flat)} 个，冲突 {multi} 处")

    def tjs_map(d):
        items = ",\n".join(f'\t\t"{k}" => "{v}"' for k, v in sorted(d.items()))
        return "%[\n" + items + "\n\t]"

    parts = ["// 由 tools/build_flowmap.py 生成，不要手改\n"]
    parts.append("global.QFlowFlat = " + tjs_map(flat) + ";\n\n")
    per = []
    for name, pairs in sorted(flow.items()):
        per.append(f'\t"{name}" => ' + tjs_map(pairs).replace("\n\t]", "\n\t\t]"))
    parts.append("global.QFlowByRoot = %[\n" + ",\n".join(per) + "\n];\n")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("".join(parts), encoding="utf-8-sig")
    print(f"写出 {OUT}  ({OUT.stat().st_size} 字节)")

    (ROOT / "flowmap.json").write_text(
        json.dumps({"roots": {k: dict(v) for k, v in flow.items()}, "flat": flat},
                   ensure_ascii=False, indent=1), encoding="utf-8")


if __name__ == "__main__":
    main()
