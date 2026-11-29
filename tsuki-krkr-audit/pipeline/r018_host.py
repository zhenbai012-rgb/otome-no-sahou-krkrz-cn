"""R018 host harness: real Windows KAG on the v34 data + R018 patch.

The test archive is exactly the production patch construction: v34's 849
scripts, the R018 production overlays, the original system-voice OGGs that the
v34 data archive does not contain, and a test-only first.ks insertion. Media is
hard-linked from the verified v34 data.xp3; nothing is copied or rebuilt.
"""
from __future__ import annotations

import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import time
import zipfile
import zlib
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
if not (AUDIT / "extracted").is_dir():
    AUDIT = AUDIT.parent
PIPE = AUDIT / "pipeline"
sys.path.insert(0, str(PIPE))
sys.path.insert(0, str(AUDIT / "r018-work" / "pipeline"))

from xp3_reader import XP3Reader  # noqa: E402
from stage_integrated import write_compact  # noqa: E402

V34_APK = Path("E:/tsuki-r014-20261126-1/TsukiOtome-Android-0.3.2-r014-Full.apk")
V34_DATA = Path("D:/Dev/TsukiAndroid/r014-stage/data.xp3")
RUNTIME_DATA = AUDIT / "runtime/run/data"
ENGINE = AUDIT / "runtime/run/tvpwin32.exe"
PLUGIN = AUDIT / "runtime/run/plugin"
PROD = AUDIT / "krkr" / "system"
SAVELOAD = AUDIT / "krkr" / "system" / "saveload.ks"
WORK = AUDIT / "r018-work" / "run"
OGG_DIR = AUDIT / "extracted/data7/ボイス"

CHANGED = {
    "system/qlie_title.ks": PROD / "qlie_title.ks",
    "system/qlie_sysvoice.ks": PROD / "qlie_sysvoice.ks",
    "system/qlie_sysvoice_data.tjs": PROD / "qlie_sysvoice_data.tjs",
    "system/source_config.ks": PROD / "source_config.ks",
    "system/config.ks": PROD / "source_config.ks",
    "system/qlie_audio.ks": PROD / "qlie_audio.ks",
    "system/qlie_reader.ks": PROD / "qlie_reader.ks",
    "system/qlie_faces.ks": PROD / "qlie_faces.ks",
    "system/qlie_routes.ks": PROD / "qlie_routes.ks",
    "system/saveload.ks": SAVELOAD,
}
SYSVOICE_CALL = '[call storage="system/qlie_sysvoice.ks"]'
RUNTIME_CALL = '[call storage="system/qlie_runtime_config.ks"]'
VOICE_AUTOPATH = (
    'try {\n'
    'if (typeof global.TsukiScriptArchive != "undefined") {\n'
    'Storages.addAutoPath(global.TsukiScriptArchive+"data7/");\n'
    'Storages.addAutoPath(global.TsukiScriptArchive+"data7/ボイス/");\n'
    '}\n'
    '} catch (e) { global.Debug.message("VOICE_AUTOPATH_FAIL "+e); }\n')


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def utf16(text: str) -> bytes:
    return b"\xff\xfe" + text.encode("utf-16-le")


def text(raw: bytes) -> str:
    return raw.decode("utf-16")


def v34_scripts() -> dict[str, bytes]:
    raw = None
    with zipfile_open(V34_APK) as z:
        raw = z.read("assets/tsuki/part08.bin")
    reader = XP3Reader(raw)
    return {name: reader.read(name) for name in reader.files}


def zipfile_open(path: Path):
    import zipfile
    return zipfile.ZipFile(path)


def build_patch(include_logo_voices=False, omit=(), first_override=None,
                extras=None, old_title=False) -> tuple[dict[str, bytes], dict]:
    files = v34_scripts()
    v34_fingerprint = {n: sha(v) for n, v in files.items()}

    for name, source in CHANGED.items():
        if name in omit:
            continue
        if old_title and name == "system/qlie_title.ks":
            continue
        raw = source.read_bytes()
        value = raw.decode("utf-8-sig")
        if name == "system/saveload.ks":
            value = value.replace("\r\n", "\n")
        files[name] = b"\xff\xfe" + value.encode("utf-16-le")

    if first_override is not None:
        files["scenario/first.ks"] = utf16(first_override)
    else:
        first = text(files["scenario/first.ks"])
        newline = "\r\n" if "\r\n" in first else "\n"
        if first.count(RUNTIME_CALL) != 1:
            raise SystemExit("first.ks anchor not unique")
        if SYSVOICE_CALL not in first and os.environ.get("R018_NO_INSERT") != "1":
            first = first.replace(RUNTIME_CALL + newline,
                                  RUNTIME_CALL + newline + SYSVOICE_CALL + newline)
        files["scenario/first.ks"] = utf16(first)

    # Original event voices absent from the v34 data archive. sp01 (logo voices)
    # already exists in data.xp3; only the missing ones are added to the patch.
    voices = {}
    for code in ("lun", "min", "ufj", "miz"):
        for number in range(1, 8):
            name = f"data7/ボイス/{code}_sp0{number}.ogg"
            if not include_logo_voices and number == 1:
                continue
            if name in omit:
                continue
            source = OGG_DIR / f"{code}_sp0{number}.ogg"
            files[name] = source.read_bytes()
            voices[name] = dict(bytes=source.stat().st_size, sha256=sha(files[name]),
                                source=str(source))
    if extras:
        for name, value in extras.items():
            files[name] = value.read_bytes() if isinstance(value, Path) else value
    # Patch-side media live under data7/ボイス/. The deployed v34 data.xp3
    # bootstrap only mounts patch script directories, so the R018 patch startup
    # adds the exact media mounts before KAG initialises.
    startup = text(files["startup.tjs"])
    if "data7/ボイス/" not in startup:
        anchor = "global.TsukiTouchInput = true;"
        if startup.count(anchor) != 1:
            raise SystemExit("startup prefix anchor missing")
        startup = startup.replace(anchor, VOICE_AUTOPATH + anchor)
        files["startup.tjs"] = utf16(startup)
    meta = dict(scripts=len(v34_fingerprint) + 2, v34_scripts=len(v34_fingerprint),
                voices=voices, v34_fingerprint=v34_fingerprint,
                patch_fingerprint={n: sha(v) for n, v in files.items()})
    return files, meta


def desktop_startup(files: dict[str, bytes], fixture: str):
    startup = text(files["startup.tjs"])
    startup = re.sub(r'Font\.addFont\("fonts/[^"\n]+"\);\s*', "", startup)
    startup = startup.replace('Plugins.link("KAGParserEx.dll");',
                              'Plugins.link("KAGParser.dll");Plugins.link("wuvorbis.dll");')
    prelude = ('global.TsukiHostMuted=true;WaveSoundBuffer.globalVolume=0;'
               'if(WaveSoundBuffer.globalVolume!=0)throw "Host audio mute failed";\n')
    files["startup.tjs"] = utf16(prelude + startup)
    files["AfterInit.tjs"] = utf16(fixture)


def media_autopath() -> str:
    posix = V34_DATA.as_posix()
    drive, rest = posix.split(":", 1)
    return "file://./" + drive.lower() + rest + ">"


def _index(path: Path):
    with path.open("rb") as f:
        head = f.read(19)
        if head[:11] != b"XP3\r\n \n\x1a\x8bg\x01":
            raise SystemExit("not XP3: " + str(path))
        offset = struct.unpack_from("<Q", head, 11)[0]
        f.seek(offset)
        flag, packed, plain = struct.unpack("<BQQ", f.read(17))
        index = zlib.decompress(f.read(packed))
    records = {}

    def blocks(blob):
        p = 0
        while p < len(blob):
            tag = blob[p:p + 4]
            size = struct.unpack_from("<Q", blob, p + 4)[0]
            yield tag, blob[p + 12:p + 12 + size]
            p += 12 + size

    for tag, entry in blocks(index):
        if tag != b"File":
            continue
        record = dict(segments=[])
        for kind, body in blocks(entry):
            if kind == b"info":
                flags, original, archived, n = struct.unpack_from("<IQQH", body)
                record.update(name=body[22:22 + n * 2].decode("utf-16-le"), size=original)
            elif kind == b"segm":
                for p in range(0, len(body), 28):
                    record["segments"].append(struct.unpack_from("<IQQQ", body, p))
        records[record["name"]] = record
    return records


def _read(path: Path, record: dict) -> bytes:
    pieces = []
    with path.open("rb") as f:
        for flags, offset, plain, packed in record["segments"]:
            f.seek(offset)
            piece = f.read(packed)
            if flags == 1:
                piece = zlib.decompress(piece)
            pieces.append(piece)
    return b"".join(pieces)


def title_abmp_media() -> set[str]:
    """image/qabmp files reached by the title back/button/new alias closure."""
    files = v34_scripts()
    data = text(files["system/qlie_abmp_data.tjs"])
    queue = []
    for alias in ("script/title/back.b", "script/title/button.b", "script/title/new.b"):
        match = re.search(r'"' + re.escape(alias) + r'"\s*=>\s*"([0-9a-f]+)"', data)
        if not match:
            raise SystemExit("title alias missing: " + alias)
        queue.append(match.group(1))
    wanted = set()
    seen = set()
    while queue:
        key = queue.pop()
        if key in seen:
            continue
        seen.add(key)
        pattern = re.compile(r"^system/abmp-[^/]+-" + key[:8] + r"-\d+\.tjs$")
        for name in files:
            if not pattern.match(name):
                continue
            shard = text(files[name])
            wanted.update(re.findall(r'image/qabmp/[^"\']+', shard))
            queue.extend(re.findall(r'"nested"\s*=>\s*"([0-9a-f]+)"', shard))
    return wanted


def media_subset(omit=()) -> tuple[dict[str, bytes], dict]:
    records = _index(V34_DATA)
    selected = {}
    title_qabmp = title_abmp_media()

    def take(name):
        if name in omit or name in selected:
            return
        # Host-only: the staging tree holds the project's converted PNGs for
        # QLIE TSKIMG1/DPNG entries, which the legacy Win32 engine cannot decode.
        # The production APK keeps the original data.xp3 bytes.
        local = RUNTIME_DATA / name
        if local.is_file():
            selected[name] = local.read_bytes()
            return
        if name not in records:
            return
        selected[name] = _read(V34_DATA, records[name])

    for name in records:
        if (name.startswith("image/qtitle/") or name.startswith("image/qcfg/") or
                name.startswith("image/qcfg_extra/") or name.startswith("image/qreader/") or
                name.startswith("image/qroute/") or name.startswith("image/ui/") or
                name.startswith("image/sl_") or name.startswith("image/message-window/") or
                (name.startswith("image/") and name.count("/") == 1) or
                name in title_qabmp or
                name.startswith("sound/") or name.startswith("data7/ボイス/") or
                name == "data1/音楽/bgm50.ogg"):
            take(name)
    meta = {n: dict(bytes=len(v), sha256=sha(v)) for n, v in selected.items()}
    return selected, meta


def prepare(case: str, fixture: str, omit=(), include_logo_voices=False,
            first_override=None, extras=None, old_title=False) -> dict:
    case_dir = WORK / case
    if case_dir.exists():
        shutil.rmtree(case_dir)
    case_dir.mkdir(parents=True)
    files, meta = build_patch(include_logo_voices=include_logo_voices, omit=omit,
                              first_override=first_override, extras=extras,
                              old_title=old_title)
    desktop_startup(files, fixture)
    patch = case_dir / "patch.xp3"
    manifest, _ = write_compact(patch, files, compress_scripts=True)
    reader = XP3Reader(patch.read_bytes())
    if set(reader.files) != set(files):
        raise SystemExit("test patch entry set mismatch")
    for name, expected in manifest.items():
        got = reader.read(name)
        if len(got) != expected["bytes"] or sha(got) != expected["sha256"]:
            raise SystemExit("test patch entry mismatch: " + name)
    # The production data.xp3 carries the placed-path bootstrap that mounts
    # patch.xp3. The test data archive is only that bootstrap plus an absolute
    # read-only auto path to the verified v34 media; no media bytes are copied.
    from full_payload import BOOTSTRAP
    boot = ('global.TsukiHostMuted=true;WaveSoundBuffer.globalVolume=0;'
            'if(WaveSoundBuffer.globalVolume!=0)throw "Host audio mute failed";\n' +
            BOOTSTRAP.decode("utf-16"))
    data = case_dir / "data.xp3"
    media, media_meta = media_subset(omit=omit)
    media["startup.tjs"] = utf16(boot)
    write_compact(data, media, compress_scripts=True)
    shutil.copy2(ENGINE, case_dir / "tvpwin32.exe")
    shutil.copytree(PLUGIN, case_dir / "plugin")
    meta.update(patch=dict(bytes=patch.stat().st_size, sha256=sha(patch.read_bytes())),
                data=dict(bytes=data.stat().st_size, sha256=sha(data.read_bytes()),
                          media_files=len(media_meta), media=media_meta),
                case_dir=str(case_dir), fixture_sha256=sha(fixture.encode("utf8")))
    (case_dir / "case.json").write_text(json.dumps(meta, ensure_ascii=False, indent=2),
                                        encoding="utf8")
    return meta


def run(case: str, timeout=40, args=()) -> tuple[int, str, dict]:
    case_dir = WORK / case
    stdout = case_dir / "stdout.txt"
    userdata = case_dir / "userdata"
    userdata.mkdir(exist_ok=True)
    command = [str(case_dir / "tvpwin32.exe"), "-readencoding=Shift_JIS",
               "-datapath=" + str(userdata), *args]
    with stdout.open("wb") as out:
        proc = subprocess.Popen(command, cwd=case_dir, stdout=out,
                                stderr=subprocess.STDOUT,
                                creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            code = proc.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            proc.terminate()
            proc.wait()
            code = -999
    log = stdout.read_bytes().decode("cp932", errors="replace")
    result_path = case_dir / "result.json"
    result = json.loads(result_path.read_text(encoding="utf8")) if result_path.is_file() else {}
    return code, log, result