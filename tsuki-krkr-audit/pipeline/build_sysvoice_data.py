"""Generate the R018 system-voice data from the original CP932 tables.

Source facts (read-only, decoded as CP932; never as UTF-8):
  extracted/data11/misc/misc_sysvoice.s
      SystemVoice_Play: snd[15] init -> Load(event[,role]) -> empty result
      returns silently -> snd[15] load result, vtn 1, volume 255, play.
      Stop: snd[15] volume 0 over 250 ms.
      Load: SystemVoiceList.txt; empty template -> ""; role override; random
      from randomlist avoiding the previous index; "name_"+role lookup;
      format template; "ボイス\\"+value+".ogg"; existence check.
  extracted/data11/misc/SystemVoiceList.txt  (and data7 copy)
      maker/maker2/start/load/config/quit/album/music/memory_h/memory_ed have
      templates; save/title/continue/softtitle/try are empty.

The delivered v34 data.xp3 only contains the four *_sp01 (logo) files; the
event voices *_sp02..*_sp07 live in the original data7 archive and are supplied
by the R018 patch.  The generator records the original source identity and the
merged flat storage path used by this port.
"""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
if not (AUDIT / "extracted").is_dir():
    AUDIT = AUDIT.parent
EXTRACTED = AUDIT / "extracted"
RUNTIME = AUDIT / "runtime" / "run" / "data"
OUT = AUDIT / "krkr" / "system" / "qlie_sysvoice_data.tjs"

TABLE11 = EXTRACTED / "data11" / "misc" / "SystemVoiceList.txt"
TABLE7 = EXTRACTED / "data7" / "misc" / "systemvoicelist.txt"
SOURCE_S = EXTRACTED / "data11" / "misc" / "misc_sysvoice.s"
VOICE_DIR = EXTRACTED / "data7" / "ボイス"

EVENT_KEYS = ["maker", "maker2", "softtitle", "start", "load", "save", "config",
              "quit", "title", "album", "music", "memory_h", "memory_ed", "try",
              "continue"]
EMPTY_EVENTS = {"softtitle", "save", "title", "try", "continue"}
ROLES = [("ルナ", "LUN"), ("湊", "MIN"), ("ユルシュール", "UFJ"), ("瑞穂", "MIZ")]


def decode(path: Path) -> str:
    return path.read_bytes().decode("cp932")


def parse_table(text: str) -> dict:
    values = {}
    for raw in text.replace("\r\n", "\n").split("\n"):
        line = raw.strip()
        if not line or "=" not in line:
            continue
        key, value = line.split("=", 1)
        values[key.strip()] = value.strip()
    return values


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def tjs(value, indent: int = 0) -> str:
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, int):
        return str(value)
    if isinstance(value, str):
        return json.dumps(value, ensure_ascii=False)
    if isinstance(value, list):
        return "[" + ",".join(tjs(v) for v in value) + "]"
    if isinstance(value, dict):
        return "%[" + ",".join(json.dumps(str(k), ensure_ascii=False) + "=>" + tjs(v)
                               for k, v in value.items()) + "]"
    raise TypeError(type(value))


def storage_prefix() -> str:
    """The merged flat archive directory holding the original ボイス files."""
    candidates = []
    for root in (RUNTIME, EXTRACTED):
        for voice in root.glob("*/ボイス"):
            names = {p.name.lower() for p in voice.glob("*_sp0*.ogg")}
            want = {f"{code.lower()}_sp0{k}.ogg" for _, code in ROLES for k in range(1, 8)}
            if want <= names:
                candidates.append(voice.relative_to(root).as_posix() + "/")
    candidates = sorted(set(candidates))
    if len(candidates) != 1:
        raise SystemExit("expected one merged voice directory, got " + repr(candidates))
    return candidates[0]


def main() -> int:
    out = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else OUT
    table_text = decode(TABLE11)
    table = parse_table(table_text)
    table7 = parse_table(decode(TABLE7))
    source = decode(SOURCE_S)

    for key in EVENT_KEYS:
        if key not in table:
            raise SystemExit("event missing from original table: " + key)
    for key in EMPTY_EVENTS:
        if table[key] != "":
            raise SystemExit("event must be empty in the original table: " + key)
    expected = {"maker": "%s_SP01", "maker2": "%s_SP02", "start": "%s_SP03",
                "load": "%s_SP04", "config": "%s_SP05", "quit": "%s_SP07",
                "album": "%s_SP06", "music": "%s_SP06", "memory_h": "%s_SP06",
                "memory_ed": "%s_SP06"}
    for key, value in expected.items():
        if table[key] != value:
            raise SystemExit(f"unexpected template for {key}: {table[key]!r}")

    randomlist = table["randomlist"].split(",")
    if randomlist != [name for name, _ in ROLES]:
        raise SystemExit("randomlist differs from the four original roles")
    names = {}
    for name, code in ROLES:
        if table.get("name_" + name) != code:
            raise SystemExit("name lookup differs for " + name)
        names[name] = code
    names["none"] = table["name_none"]
    if names["none"] != "":
        raise SystemExit("name_none must be empty")

    for marker in ("\\vtn,1", "\\v,255", "\\v,0,250", "ボイス\\", ".ogg", "\\fexs"):
        if marker not in source:
            raise SystemExit("original system-voice program lost marker " + marker)

    prefix = storage_prefix()
    files = {}
    for _, code in ROLES:
        for number in range(1, 8):
            suffix = f"%s_SP0{number}".replace("%s", code)
            source_file = VOICE_DIR / f"{code.lower()}_sp0{number}.ogg"
            if not source_file.is_file():
                raise SystemExit("original voice missing: " + str(source_file))
            files[suffix] = dict(
                source=str(source_file.relative_to(AUDIT)).replace("\\", "/"),
                source_bytes=source_file.stat().st_size,
                source_sha256=sha256(source_file),
                storage=prefix + f"{code.lower()}_sp0{number}.ogg",
            )

    data = dict(
        schema="R018-sysvoice-1",
        events={key: table[key] for key in EVENT_KEYS},
        names=names,
        randomlist=randomlist,
        storage_prefix=prefix,
        extension=".ogg",
        local_volume=255,
        stop_ms=250,
        config_close_ms=200,
        sources={
            "extracted/data11/misc/misc_sysvoice.s": sha256(SOURCE_S),
            "extracted/data11/misc/SystemVoiceList.txt": sha256(TABLE11),
            "extracted/data7/misc/systemvoicelist.txt": sha256(TABLE7),
        },
        files=files,
    )
    text = ("// Generated by pipeline/build_sysvoice_data.py from the original CP932\n"
            "// system-voice program and SystemVoiceList. Do not edit by hand.\n"
            "global.QSysVoiceData=" + tjs(data) + ";\n")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(text, encoding="utf-8", newline="\n")
    print(json.dumps(dict(out=str(out), bytes=len(text.encode("utf8")),
                          storage_prefix=prefix, files=len(files),
                          empty=[k for k in EVENT_KEYS if table[k] == ""]),
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())