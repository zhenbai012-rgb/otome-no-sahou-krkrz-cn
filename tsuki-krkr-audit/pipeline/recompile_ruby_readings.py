"""Recompile active chapters after a text-tag change and publish new readings.

`compile_active_scope.py` requires the reading units to be byte-identical, which
is right for tag-only work.  A text-pipeline change (here: `[rb,base,ruby]`
readings spread over the base run instead of being attached to the first
character) legitimately alters the inline tags of a few units, so this step
re-converts the active chapters, proves the *visible* text is unchanged and
publishes the new reading table used by the packaged runtime.
"""
import hashlib
import json
import re
from pathlib import Path

from convert_s3 import (Converter, OUT, SRC, build_asset_index, build_include_index,
                        build_select_index, load_assets, load_flow)

ROOT = Path(__file__).resolve().parents[1]
TAG_RE = re.compile(r"\[[^\]]*\]")


def plain(text):
    return TAG_RE.sub("", text or "")


def main():
    scope = json.loads((ROOT / "android/probe/content-scope.json").read_text(encoding="utf8"))
    units_path = ROOT / "build/reader-units.json"
    units = json.loads(units_path.read_text(encoding="utf8"))
    converter = Converter(build_asset_index(), build_include_index(), load_flow(),
                          build_select_index(), load_assets())
    changed = []
    for name in scope["chapters"]:
        relative = name.removeprefix("scenario/")
        key = relative.removesuffix(".ks")
        converter.convert_file(SRC / relative.replace(".ks", ".s"), OUT / relative)
        fresh = converter.reader_units[key]
        old = units[key]
        assert len(fresh) == len(old), (key, len(fresh), len(old))
        for new, prev in zip(fresh, old):
            assert new["name"] == prev["name"], key
            assert new["voice"] == prev["voice"], key
            assert new["mode"] == prev["mode"], key
            assert new["pageStart"] == prev["pageStart"], key
            # Only tag layout may change; the characters the reader shows must not.
            assert plain(new["text"]) == plain(prev["text"]), (key, prev["text"], new["text"])
            if new["text"] != prev["text"]:
                changed.append(dict(chapter=key, pageStart=prev["pageStart"],
                                    before=prev["text"], after=new["text"]))
        units[key] = fresh
    assert not converter.unknown and not converter.missing, (converter.unknown, converter.missing)
    assert not converter.unresolved and not converter.actor_missing, (converter.unresolved, converter.actor_missing)
    units_path.write_text(json.dumps(units, ensure_ascii=False, separators=(",", ":")), encoding="utf8")
    result = dict(ok=True, chapters=scope["chapters"], changed_units=len(changed), changes=changed,
                  rule="[rb,base,ruby] reading spread over the base characters, visible text identical",
                  reader_units_sha256=hashlib.sha256(units_path.read_bytes()).hexdigest(),
                  fidelity_complete=False)
    target = ROOT / "build/fidelity/ruby-readings-source.json"
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf8")
    print(json.dumps({k: v for k, v in result.items() if k != "changes"}, ensure_ascii=False))
    for item in changed:
        print(item["chapter"], item["pageStart"], item["before"][:60], "=>", item["after"][:60])


if __name__ == "__main__":
    main()
