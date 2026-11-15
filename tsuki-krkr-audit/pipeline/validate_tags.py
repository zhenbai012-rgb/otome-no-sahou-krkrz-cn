import os, re, collections, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
KRKR = ROOT / "krkr"

# KAG3 内置标签：优先从引擎源码动态提取，避免静态表过时
# （旧表里把 bg / ld / se / endruby 当成内置，实际 KAG3 根本没有；
#   又漏了 layopt / playse / playbgm 等真实标签，曾造成误报）
CONTROL = {
    "if", "else", "elseif", "endif", "ignore", "call", "jump", "return",
    "macro", "endmacro", "label", "emb", "iscript", "endscript", "eval",
    "wait", "l", "p", "r", "cm", "ct", "er", "s", "link", "endlink",
    "ruby", "font", "deffont", "resetfont", "glyph", "title", "loadplugin",
    "playbgm", "stopbgm", "playse", "stopse", "fadebgm", "fadese",
    "image", "layopt", "position", "quake", "stopquake", "trans", "stoptrans",
    "wt", "current", "backlay", "forelay", "commit", "freeimage", "ptext",
    "locklink", "unlocklink", "nowait", "history", "defstyle", "resetstyle",
    "style", "locate", "hact", "endhact", "indent", "endindent", "graph",
    "delay", "clickskip", "cancelskip", "autowc", "button", "endbutton",
    "save", "load", "clearvar", "clearsysvar", "move", "stopmove",
}
FALLBACK = {
    "cm", "ct", "p", "l", "r", "er", "wait", "quake", "font", "ruby",
    "if", "else", "elseif", "endif", "call", "jump", "return", "link",
    "endlink", "button", "image", "position", "layopt", "trans",
    "stopbgm", "playbgm", "stopse", "playse", "eval", "emb", "loadplugin",
    "history", "macro", "endmacro", "locate", "current", "glyph", "deffont",
    "title", "nowait", "locklink", "unlocklink", "ptext", "freeimage",
}


def kag3_builtin():
    src = ROOT / "runtime" / "run" / "data" / "system" / "MainWindow.tjs"
    if src.exists():
        t = src.read_text(encoding="utf-8")
        found = set(re.findall(
            r"^\t([A-Za-z_]\w*)\s*:\s*function\s*\(elm\)", t, re.M))
        if len(found) > 80:
            return found | CONTROL
    return FALLBACK | CONTROL


BUILTIN = kag3_builtin()
for runtime_script in (KRKR/"system").glob("*.ks"):
    BUILTIN.update(re.findall(r'global\.kag\.tagHandlers\.(\w+)\s*=\s*function',runtime_script.read_text(encoding="utf-8")))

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
    if missing:raise SystemExit(1)


if __name__ == "__main__":
    main()
