import os, re, collections, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
KRKR = ROOT / "krkr"

# KAG 内置标签（不需要自定义宏）
BUILTIN = {
    "cm", "ct", "p", "l", "r", "er", "wait", "quake", "font", "ruby", "endruby",
    "if", "else", "elseif", "endif", "ignore", "endif",
    "call", "jump", "return", "link", "endlink", "button", "endbutton",
    "bg", "image", "position", "ld", "cl", "trans", "delay", "stoptrans",
    "bgm", "stopbgm", "fadeinbgm", "fadeoutbgm", "se", "stopse", "sebuf",
    "eval", "emb", "loadplugin", "history", "macro", "endmacro",
    "locate", "style", "current", "graph", "backlay", "foreground", "commit",
    "wt", "hr", "nowait", "locklink", "unlocklink", "config", "save", "load",
}

TAG_RE = re.compile(r"^\[([a-zA-Z_][a-zA-Z0-9_]*)")


def main():
    macros = set()
    for f in (KRKR / "system").glob("*.ks"):
        for ln in f.read_text(encoding="utf-8").splitlines():
            m = re.match(r'\s*\[macro\s+name="([^"]+)"', ln)
            if m:
                macros.add(m.group(1))

    emitted = collections.Counter()
    files = 0
    for base, dirs, fs in os.walk(KRKR / "scenario"):
        for fn in fs:
            if not fn.endswith(".ks"):
                continue
            files += 1
            for ln in (Path(base) / fn).read_text(encoding="utf-8").splitlines():
                m = TAG_RE.match(ln.strip())
                if m:
                    emitted[m.group(1)] += 1

    missing = {k: v for k, v in emitted.items() if k not in macros and k not in BUILTIN}
    print(f"扫描 {files} 个 .ks")
    print(f"宏已定义 {len(macros)} 个: {sorted(macros)}")
    print(f"\n产出标签共 {len(emitted)} 种，总 {sum(emitted.values())} 次")
    print("\n=== 有宏或内置支持 ===")
    for k, v in sorted(emitted.items(), key=lambda x: -x[1]):
        if k not in missing:
            src = "macro" if k in macros else "builtin"
            print(f"  {k:14} {v:7}  <- {src}")
    print("\n=== 缺少实现的标签 ===")
    if not missing:
        print("  （无）")
    for k, v in sorted(missing.items(), key=lambda x: -x[1]):
        print(f"  {k:14} {v:7}")

    json.dump({"files": files, "emitted": dict(emitted), "macros": sorted(macros),
               "missing": missing},
              open(ROOT / "tag_validation.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
