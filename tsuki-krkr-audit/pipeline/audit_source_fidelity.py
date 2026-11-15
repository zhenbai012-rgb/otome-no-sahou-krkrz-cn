"""Inventory known non-equivalent behavior; static tag support is not fidelity."""
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

from convert_s3 import CMD_RE, decode_script, scenario_lines, split_params
from fix_dpng import convert as decode_dpng
from qlie_abdata import read_first_abdata

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "build/source-fidelity-audit"


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    counts, examples = Counter(), {}
    deferred_keys = {
        "chara": {"scalex", "scaley", "align", "mulcolor", "time", "move", "fade"},
        "bg": {"scalex", "scaley", "align", "time", "move", "fade", "motion", "pri"},
        "sentence": {"fade", "wait"},
    }
    files = sorted((ROOT / "scenario_cn").rglob("*.s"))
    for path in files:
        for number, line in enumerate(scenario_lines(decode_script(path.read_bytes())), 1):
            match = CMD_RE.match(line)
            if not match:
                continue
            name, args = match.group(3, 4)
            kind = "chara" if re.fullmatch(r"chara\d+", name) else "bg" if re.fullmatch(r"bg\d+", name) else name
            params, _, _ = split_params(args)
            for key in sorted(deferred_keys.get(kind, set()) & params.keys()):
                issue = kind + "." + key
                counts[issue] += 1
                if len(examples.setdefault(issue, [])) < 4:
                    examples[issue].append(dict(source=path.relative_to(ROOT).as_posix(), line=number, raw=line))
    macros = (ROOT / "krkr/system/macros.ks").read_text(encoding="utf-8")
    empty_macros = []
    for match in re.finditer(r'\[macro name="([^"]+)"\](.*?)\[endmacro\]', macros, re.S):
        body = "\n".join(s for s in match[2].splitlines() if not s.strip().startswith(";"))
        if not body.strip():
            empty_macros.append(match[1])
    generated_calls = Counter()
    for path in (ROOT / "krkr/scenario").rglob("*.ks"):
        for name in re.findall(r"\[([A-Za-z_]\w*)\b", path.read_text(encoding="utf-8")):
            if name in empty_macros or name == "qjump":
                generated_calls[name] += 1
    flash = ROOT / "extracted/data2/画像/effect/フラッシュ.b"
    tag, metadata = read_first_abdata(flash.read_bytes())
    (OUT / "flash.abdata.bin").write_bytes(metadata)
    mask = ROOT / "extracted/data4/fade/wipe_02.png"
    png = decode_dpng(mask.read_bytes())
    (OUT / "wipe_02.png").write_bytes(png)
    previous = json.loads((ROOT / "convert_report.json").read_text(encoding="utf-8"))
    config = json.loads((ROOT / "build/source-config/manifest.json").read_text(encoding="utf-8"))
    report = dict(
        scenario_files=len(files), parameter_occurrences=dict(counts), parameter_examples=examples,
        parameter_note="Original parameters requiring fidelity review, including partially implemented sentence fades/waits; counts are occurrences, not missing files.",
        partial_implementation={"sentence":"Numeric overlap/rule transitions, native masks/power and explicit minimum waits implemented; remaining modes/skip semantics pending",
                                "chara":"QActors handles exact raster selection, retained 2D geometry/default base anchor and RGB/alpha timelines; named/nested/extended animation and other transforms pending. Fuzzy expression substitution removed.",
                                "bg01":"Original AVG/AVG2 image templates, retained source, 2D position/scale/anchor and supported easing implemented; color/rotation/concurrent transitions still pending",
                                "effect":"Keyword-based guessed quakes/flashes removed; general effect01.b motions deferred"},
        empty_compatibility_macros=empty_macros,
        empty_or_inert_macro_calls=dict(generated_calls),
        macro_note="Empty compatibility definitions alone are not failures when the converter emits native tags; inspect actual call sites.",
        previous_conversion_counts=previous["tag_counts"],
        flash=dict(source=flash.relative_to(ROOT).as_posix(), source_bytes=flash.stat().st_size,
                   sha256=hashlib.sha256(flash.read_bytes()).hexdigest(), section=tag,
                   animation_data_bytes=len(metadata), metadata_sha256=hashlib.sha256(metadata).hexdigest(),
                   image_extraction_only_is_insufficient=True, keyframe_runtime_implemented=True,
                   validation_script="pipeline/verify_qlie_effects.py", android_device_verified=False),
        wipe=dict(source=mask.relative_to(ROOT).as_posix(), sha256=hashlib.sha256(mask.read_bytes()).hexdigest(),
                  original_type="DPNG", decoded_png_sha256=hashlib.sha256(png).hexdigest(),
                  script="scenario_cn/本編/c00_01a.s", directive="^sentence,fade:rule:300:wipe_02",
                  runtime_transition_implemented=True, validation_script="pipeline/verify_full_kag.py", android_device_verified=False),
        config=dict(objects=len(config["objects"]), resources=len(config["assets"]),
                    unresolved=config["unresolved"], current_ui_uses_repainted_controls=False,
                    source_asset_manifest="build/source-config/manifest.json", renderer_complete=False),
        fidelity_verified=False,
    )
    (OUT / "report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8", newline="\n")
    print(json.dumps(dict(scenario_files=len(files), parameter_occurrences=dict(counts),
                          empty_macros=empty_macros, flash_metadata_bytes=len(metadata),
                          source_config_resources=len(config["assets"]), fidelity_verified=False), ensure_ascii=False))


if __name__ == "__main__":
    main()
