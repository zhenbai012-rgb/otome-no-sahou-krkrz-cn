"""Prepare a lossless, source-backed config resource set, without UI redrawing.

This exports every object command (including unsupported ones) for the new
renderer. It does not claim that the old config.ks implements these objects.
"""
import csv
import hashlib
import io
import json
from pathlib import Path
import re
import shutil

from convert_s3 import decode_script, scenario_lines
from qlie_abdata import read_first_abdata

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/source-config"
NATIVE = ROOT / "extracted/data11/script/config"
CN = ROOT / "extracted_cn/script/config"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def resolve_asset(name):
    rel = name.replace("\\", "/").lower()
    # Patches contain only replacements. Resolve unchanged entries through
    # lower-priority packs as QLIE does, rather than assuming data11 is complete.
    packs = sorted((p for p in (ROOT / "extracted").glob("data*") if re.fullmatch(r"data\d+", p.name)),
                   key=lambda p: int(p.name[4:]), reverse=True)
    for base in [ROOT / "extracted_cn"] + packs:
        path = base / "script/config" / rel
        if path.is_file():
            return path.resolve()
    return None


def export():
    if not (CN / "basic_frame.png").is_file():
        raise RuntimeError("Run extract_cn_patch_assets.py first")
    OUT.mkdir(parents=True, exist_ok=True)
    assets, objects, sources, unresolved = {}, [], {}, []
    for page in ("common", "basic", "text", "sound", "voice", "term"):
        path = NATIVE / ("layout_" + page + ".s")
        sources[path.relative_to(ROOT).as_posix()] = sha(path.read_bytes())
        current = None
        for line_number, raw in enumerate(scenario_lines(decode_script(path.read_bytes())), 1):
            line = raw.strip()
            if line.startswith("\\ret") or line.startswith("@@!Layout_"):
                current = None
            if line.startswith("\\scp,"):
                current = dict(page=page, name=line[5:], source=path.relative_to(ROOT).as_posix(),
                               line=line_number, commands=[])
                objects.append(current)
            elif current is not None and line.startswith("\\"):
                command, _, rest = line[1:].partition(",")
                values = next(csv.reader(io.StringIO(rest), skipinitialspace=True)) if rest else []
                current["commands"].append(dict(tag=command, values=values, raw=raw, line=line_number))
                if command not in ("l", "li", "l2", "ls"):
                    continue
                refs = [v for v in values if Path(v).suffix.lower() in (".png", ".b", ".wav", ".ogg")]
                for reference in refs:
                    found = resolve_asset(reference)
                    if found is None:
                        unresolved.append(dict(source=current["source"], line=line_number, reference=reference))
                        continue
                    relative = found.relative_to(ROOT).as_posix()
                    if relative in assets:
                        continue
                    raw_bytes = found.read_bytes()
                    destination = OUT / "resource" / relative
                    destination.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copy2(found, destination)
                    assert destination.read_bytes() == raw_bytes
                    record = dict(source=relative, sha256=sha(raw_bytes), bytes=len(raw_bytes),
                                  output=destination.relative_to(OUT).as_posix())
                    if raw_bytes.startswith(b"abmp"):
                        tag, metadata = read_first_abdata(raw_bytes)
                        meta_path = destination.with_name(destination.name + ".abdata.bin")
                        meta_path.write_bytes(metadata)
                        record.update(animation_section=tag, metadata_bytes=len(metadata),
                                      metadata_sha256=sha(metadata), requires_container_replay=True)
                    assets[relative] = record
    # Preserve all translated dictionary pages, not only the initial one.
    for path in CN.glob("term_p*.png"):
        relative = path.relative_to(ROOT).as_posix()
        destination = OUT / "resource" / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(path, destination)
        assets[relative] = dict(source=relative, sha256=sha(path.read_bytes()),
                               bytes=path.stat().st_size, output=destination.relative_to(OUT).as_posix())
    defaults = CN / "default.txt"
    sources[defaults.relative_to(ROOT).as_posix()] = sha(defaults.read_bytes())
    vals = dict(line.split("=", 1) for line in defaults.read_bytes().decode("gb18030").splitlines() if "=" in line)
    report = dict(schema=1, basis="original extracted scripts and Chinese overlay assets",
                  renderer_complete=False, sources=sources, defaults=vals, objects=objects,
                  assets=list(assets.values()), unresolved=unresolved,
                  unsupported_policy="preserve and report; no guessed positions, repainting or flattened animations")
    (OUT / "manifest.json").write_text(json.dumps(report, ensure_ascii=False, indent=2),
                                       encoding="utf-8", newline="\n")
    print(json.dumps(dict(objects=len(objects), assets=len(assets), unresolved=len(unresolved),
                          default_font=vals.get("FontName"), renderer_complete=False), ensure_ascii=False))


if __name__ == "__main__":
    export()
