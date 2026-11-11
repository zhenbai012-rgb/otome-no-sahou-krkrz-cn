import os, re, json
from pathlib import Path

ROOT = Path(r"C:\Users\27828\Desktop\woork\tsuki-krkr-audit")
KRKR = ROOT / "krkr"
SCEN = KRKR / "scenario"
LINE_RE = re.compile(r"^\[(jump|call)\b(.*)\]$")
ST_RE = re.compile(r'storage="([^"]+)"')


def norm(storage):
    s = storage.replace("\\", "/")
    if not s.lower().endswith(".ks"):
        s += ".ks"
    return s


def main():
    existing = set()
    for base, dirs, fs in os.walk(KRKR):
        for f in fs:
            if f.endswith(".ks"):
                existing.add(str((Path(base) / f).relative_to(KRKR)).replace("\\", "/").lower())

    missing = {}
    for base, dirs, fs in os.walk(SCEN):
        for f in fs:
            if not f.endswith(".ks"):
                continue
            for ln in (Path(base) / f).read_text(encoding="utf-8", errors="replace").splitlines():
                m = LINE_RE.match(ln.strip())
                if not m:
                    continue
                sm = ST_RE.search(m.group(2))
                if not sm:
                    continue
                st = norm(sm.group(1))
                if st.lower() not in existing and not st.startswith("_"):
                    missing[st] = missing.get(st, 0) + 1

    print(f"待补占位文件 {len(missing)} 个")
    created = 0
    for st, cnt in sorted(missing.items()):
        path = KRKR / st
        if path.exists():
            continue
        path.parent.mkdir(parents=True, exist_ok=True)
        body = (
            "; 占位文件：原脚本位于未转换的 script/ 目录树（UI 层），\n"
            "; 这里保证跳转目标存在，进入后立即返回，不中断流程。\n"
            "\n*MAIN\n"
            f'[eval exp=\'Q.__stub = "{st}"\']\n'
            "[return]\n"
        )
        path.write_text(body, encoding="utf-8")
        created += 1
        print(f"  + {st}  (被引用 {cnt} 次)")

    json.dump({"stubs": sorted(missing)}, open(ROOT / "stub_report.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    print(f"新建 {created} 个占位文件")


if __name__ == "__main__":
    main()
