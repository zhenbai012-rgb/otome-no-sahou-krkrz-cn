import difflib, pathlib
pairs = [
 ("toaru_accelerator_0.4.10", "toaru_accelerator_0.4.11_perfect"),
 ("toaru_accelerator_0.4.9", "toaru_accelerator_0.4.10"),
]
base = pathlib.Path(r"C:\Users\27828\Desktop\woork\versions")
for old, new in pairs:
    print("="*20, old, "->", new)
    for rel in ["toaru_lv5/scripts/appearance.lua", "toaru_lv5/main.lua", "toaru_lv5/metadata.xml"]:
        a = (base/old/rel)
        b = (base/new/rel)
        if not a.exists() or not b.exists():
            print("missing", rel); continue
        al = a.read_text(encoding="utf-8").splitlines()
        bl = b.read_text(encoding="utf-8").splitlines()
        d = list(difflib.unified_diff(al, bl, fromfile=old+"/"+rel, tofile=new+"/"+rel, lineterm=""))
        print("\n".join(d) if d else f"identical: {rel}")
