import os, re, collections, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
MERGED = ROOT / "scenario_merged"

CMD = re.compile(r"^\s*([\\^])([A-Za-z_][A-Za-z0-9_]*)\s*,?(.*)$")
BRACKET = re.compile(r"\[([^\[\]]{0,24})\]")

def main():
    params = collections.defaultdict(collections.Counter)
    samples = collections.defaultdict(list)
    inline = collections.Counter()
    inline_sample = collections.defaultdict(list)
    bare = collections.Counter()
    labels = 0
    files = 0

    for root, dirs, fs in os.walk(MERGED):
        for fn in fs:
            if not fn.endswith(".s"):
                continue
            files += 1
            t = open(os.path.join(root, fn), "rb").read().decode("cp932", errors="replace")
            for raw in t.splitlines():
                line = raw.strip()
                if not line:
                    continue
                if line.startswith("@@"):
                    labels += 1
                    continue
                m = CMD.match(raw)
                if m:
                    sig, name, rest = m.group(1), m.group(2), m.group(3).strip()
                    key = sig + name
                    if rest:
                        for part in rest.split(","):
                            part = part.strip()
                            if not part:
                                continue
                            if ":" in part:
                                k = part.split(":", 1)[0]
                                params[key][k] += 1
                            else:
                                params[key]["<positional>"] += 1
                    else:
                        bare[key] += 1
                    if len(samples[key]) < 3:
                        samples[key].append(line[:150])
                else:
                    for code in BRACKET.findall(line):
                        inline[code] += 1
                        if len(inline_sample[code]) < 2:
                            inline_sample[code].append(line[:120])

    print(f"文件 {files}  标签 {labels}")
    print("\n=== 指令参数键 ===")
    for cmd, cnt in sorted(params.items(), key=lambda x: -sum(x[1].values())):
        total = sum(cnt.values())
        print(f"{cmd:14} 总 {total:5}  " + "  ".join(f"{k}={v}" for k, v in cnt.most_common(9)))
    print("\n=== 无参指令 ===")
    for cmd, n in bare.most_common(12):
        print(f"  {cmd:14} {n}")
    print("\n=== 行内控制码 [..] ===")
    for code, n in inline.most_common(30):
        print(f"  [{code}] {n}   例: {inline_sample[code][0][:80] if inline_sample[code] else ''}")

    json.dump({
        "params": {k: dict(v) for k, v in params.items()},
        "bare": dict(bare),
        "inline": dict(inline),
        "samples": {k: v for k, v in samples.items()},
    }, open(ROOT / "script_schema.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)

if __name__ == "__main__":
    main()
