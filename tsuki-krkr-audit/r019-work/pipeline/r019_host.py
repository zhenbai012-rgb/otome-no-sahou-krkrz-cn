"""R019 host harness: real Windows KAG on the staged R019 patch + v34 media."""
from __future__ import annotations

import hashlib
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parent.parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(AUDIT / "pipeline"))
import r018_host as H  # noqa: E402
from xp3_reader import XP3Reader  # noqa: E402
from stage_integrated import write_compact  # noqa: E402

PATCH = AUDIT / "r019-work" / "out" / "patch.xp3"
WORK = AUDIT / "r019-work" / "run"
SHUTTER_KEY = "1be2e8efa5133184d067155f"
TEST_FIRST = """; R019 host-only entry: production module order, no automatic title/story.
[call storage="system/qlie_init.ks"]
[call storage="system/macros.ks"]
[call storage="system/qlie_abmp.ks"]
[call storage="system/qlie_preload.ks"]
[call storage="system/qlie_runtime_config.ks"]
[call storage="system/qlie_sysvoice.ks"]
[call storage="system/qlie_images.ks"]
[call storage="system/qlie_actors.ks"]
[call storage="system/qlie_effects.ks"]
[call storage="scenario/ui_init.ks"]
[call storage="system/sysbuttons.ks"]
[call storage="system/qlie_reader.ks"]
[call storage="system/qlie_faces.ks"]
[call storage="system/qlie_choice.ks"]
[call storage="system/qlie_scene_menu.ks"]
[call storage="system/saveload.ks"]
[call storage="system/config.ks"]
[call storage="system/qlie_transitions.ks"]
[call storage="system/qlie_cleanup.ks"]
[call storage="system/qlie_audio.ks"]
[call storage="system/qlie_title.ks"]
[call storage="system/qlie_routes.ks"]
[call storage="system/qlie_media.ks"]
[call storage="system/qlie_system.ks"]
[eval exp="global.Debug.message('R019_MODULES_READY')"]
[s]
"""


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def production_files() -> dict[str, bytes]:
    reader = XP3Reader(PATCH.read_bytes())
    return {n: reader.read(n) for n in reader.files}


def shutter_images() -> set[str]:
    files = production_files()
    wanted, queue, seen = set(), [SHUTTER_KEY], set()
    while queue:
        key = queue.pop()
        if key in seen:
            continue
        seen.add(key)
        for name in files:
            if not name.startswith(f"system/abmp-story00-{key[:8]}-"):
                continue
            text = files[name].decode("utf-16")
            for m in re.finditer(r'"storage"\s*=>\s*"([^"]+)"', text):
                wanted.add(m.group(1))
            for m in re.finditer(r'"nested"\s*=>\s*"([0-9a-f]{24})"', text):
                queue.append(m.group(1))
    return wanted


def media_for(omit=()):
    media, meta = H.media_subset(omit=omit)
    records = H._index(H.V34_DATA)
    files = production_files()
    extra = set(shutter_images())
    for name, raw in files.items():
        if name.startswith("system/abmp-logo-4133965d-"):
            for m in re.finditer(r'"(image/qabmp/movie_[^"]+)"', raw.decode("utf-16")):
                extra.add(m.group(1))
    for name in extra:
        if name in omit or name in media:
            continue
        local = H.RUNTIME_DATA / name
        if local.is_file():
            media[name] = local.read_bytes()
        elif name in records:
            media[name] = H._read(H.V34_DATA, records[name])
        else:
            raise SystemExit("shutter/logo media missing: " + name)
    return media, {n: dict(bytes=len(v), sha256=sha(v)) for n, v in media.items()}


def prepare(case: str, fixture: str, omit=()) -> dict:
    import re
    case_dir = WORK / case
    if case_dir.exists():
        shutil.rmtree(case_dir)
    case_dir.mkdir(parents=True)
    files = production_files()
    H.desktop_startup(files, fixture)
    files["scenario/first.ks"] = H.utf16(TEST_FIRST)
    files["AfterInit.tjs"] = H.utf16(fixture)
    patch = case_dir / "patch.xp3"
    manifest, _ = write_compact(patch, files, compress_scripts=True)
    reader = XP3Reader(patch.read_bytes())
    if set(reader.files) != set(files):
        raise SystemExit("test patch entry set mismatch")
    for name, expected in manifest.items():
        got = reader.read(name)
        if len(got) != expected["bytes"] or sha(got) != expected["sha256"]:
            raise SystemExit("test patch entry mismatch: " + name)
    from full_payload import BOOTSTRAP
    boot = ('global.TsukiHostMuted=true;WaveSoundBuffer.globalVolume=0;'
            'if(WaveSoundBuffer.globalVolume!=0)throw "Host audio mute failed";\n' +
            BOOTSTRAP.decode("utf-16"))
    data = case_dir / "data.xp3"
    media, media_meta = media_for(omit=omit)
    media["startup.tjs"] = H.utf16(boot)
    write_compact(data, media, compress_scripts=True)
    shutil.copy2(H.ENGINE, case_dir / "tvpwin32.exe")
    shutil.copytree(H.PLUGIN, case_dir / "plugin")
    meta = dict(patch=dict(bytes=patch.stat().st_size, sha256=sha(patch.read_bytes())),
                data=dict(bytes=data.stat().st_size, sha256=sha(data.read_bytes()),
                          media_files=len(media_meta), media=media_meta),
                case_dir=str(case_dir), fixture_sha256=sha(fixture.encode("utf8")))
    (case_dir / "case.json").write_text(json.dumps(meta, ensure_ascii=False, indent=2),
                                        encoding="utf8")
    return meta


def run(case: str, timeout=60, args=()) -> tuple[int, str, dict]:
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