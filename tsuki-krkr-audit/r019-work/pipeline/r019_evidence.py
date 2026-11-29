"""Build R019 evidence JSON/CSV from the actual host runs and actual APK."""
from __future__ import annotations

import hashlib
import json
import re
import sys
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parent.parent
sys.path.insert(0, str(AUDIT / "pipeline"))
from xp3_reader import XP3Reader  # noqa: E402

WORK = AUDIT / "r019-work"
RUN = WORK / "run"
OUT = WORK / "evidence"
OUT.mkdir(exist_ok=True)
APK = Path("E:/tsuki-r019-20261127-1/TsukiOtome-Android-0.3.4-r019-Upgrade.apk")
R018_APK = Path("E:/tsuki-r018-20261126-1/TsukiOtome-Android-0.3.3-r018-Upgrade.apk")
PROD = AUDIT / "krkr" / "system"


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha_path(p: Path) -> str:
    return hashlib.file_digest(p.open("rb"), "sha256").hexdigest()


def utf16(text: str) -> bytes:
    return b"\xff\xfe" + text.encode("utf-16-le")


def results(case):
    path = case if isinstance(case, Path) else (RUN / case / "stdout.txt")
    log = path.read_bytes().decode("cp932", errors="replace")
    out = {}
    for line in log.splitlines():
        m = re.search(r"R019RESULT ([^=]+)=(.*)$", line)
        if m:
            out[m.group(1)] = m.group(2)
    return out


def status(case):
    path = case if isinstance(case, Path) else (RUN / case / "stdout.txt")
    log = path.read_bytes().decode("cp932", errors="replace")
    for line in log.splitlines():
        if "QPRELOAD_STATUS" in line:
            body = line.split("QPRELOAD_STATUS ", 1)[1]
            parts = body.split()
            out = {}
            for p in parts[1:]:
                if "=" in p:
                    k, v = p.split("=", 1)
                    try:
                        out[k] = int(v)
                    except ValueError:
                        out[k] = v
            return out
    return {}


def frames(mode: str) -> dict:
    r = results(f"title-{mode}")
    ticks = [int(x) for x in r["ticks"].split(",") if x]
    open_at = int(r["titleOpenAt"])
    gaps = [ticks[i] - ticks[i - 1] for i in range(1, len(ticks))]
    logo = [ticks[i] - ticks[i - 1] for i in range(1, len(ticks)) if ticks[i] < open_at]
    after = [ticks[i] - ticks[i - 1] for i in range(1, len(ticks)) if ticks[i] >= open_at]

    def st(xs):
        s = sorted(xs)
        def pct(p):
            return s[min(len(s) - 1, int(len(s) * p))]
        return dict(n=len(xs), p50_ms=pct(.5), p95_ms=pct(.95), max_ms=max(xs),
                    over_50ms=sum(1 for x in xs if x > 50),
                    over_33ms=sum(1 for x in xs if x > 33))
    idx = ticks.index(open_at)
    return dict(cold_logo=st(logo), hot_title=st(after), all=st(gaps),
                title_open_gap_ms=ticks[idx] - ticks[idx - 1],
                open_ms=r.get("openMs"), rand_calls=int(r.get("randCalls", -1)),
                status=status(f"title-{mode}"))


def main() -> int:
    on, off = frames("on"), frames("off")
    # CSV: one sequence per side; the two runs have slightly different frame
    # counts, so pad the shorter side.
    on_ticks = [int(x) for x in results("title-on")["ticks"].split(",") if x]
    off_ticks = [int(x) for x in results("title-off")["ticks"].split(",") if x]
    on_open = int(results("title-on")["titleOpenAt"])
    off_open = int(results("title-off")["titleOpenAt"])
    on_gaps = [on_ticks[i] - on_ticks[i - 1] for i in range(1, len(on_ticks))]
    off_gaps = [off_ticks[i] - off_ticks[i - 1] for i in range(1, len(off_ticks))]
    on_phase = ["title" if on_ticks[i] >= on_open else "logo" for i in range(1, len(on_ticks))]
    off_phase = ["title" if off_ticks[i] >= off_open else "logo" for i in range(1, len(off_ticks))]
    rows = ["sequence,on_phase,on_gap_ms,off_phase,off_gap_ms"]
    for i in range(max(len(on_gaps), len(off_gaps))):
        rows.append(",".join([
            str(i),
            on_phase[i] if i < len(on_phase) else "",
            str(on_gaps[i]) if i < len(on_gaps) else "",
            off_phase[i] if i < len(off_phase) else "",
            str(off_gaps[i]) if i < len(off_gaps) else "",
        ]))
    (OUT / "title_frame_gaps.csv").write_text("\n".join(rows) + "\n", encoding="utf8")

    rgba = json.loads((OUT / "title_rgba_compare.json").read_text(encoding="utf8"))
    logic = results(OUT / "logic.stdout.txt")
    logic_status = status(OUT / "logic.stdout.txt")
    cfgload = results(OUT / "cfgload.stdout.txt")
    (OUT / "preload_logic.json").write_text(
        json.dumps(dict(results=logic, status=logic_status), ensure_ascii=False, indent=2),
        encoding="utf8")

    apk = json.loads(Path("E:/tsuki-r019-20261127-1/apk-validation.json").read_text(encoding="utf8"))
    patch_receipt = json.loads((WORK / "out" / "R019-patch.json").read_text(encoding="utf8"))
    with zipfile.ZipFile(APK) as z:
        patch_raw = z.read("assets/tsuki/part00.bin")
        build = json.loads(z.read("assets/build-info.json"))
        names = set(z.namelist())
    reader = XP3Reader(patch_raw)
    entries = set(reader.files)
    v34 = {"system/qlie_abmp.ks": "cecee33df560eb736a982ddc26ae2d994531d8e4791819058c04fcabcf013e37"}
    packaged = {}
    for name in ("system/qlie_abmp.ks", "system/qlie_preload.ks", "system/qlie_title.ks",
                 "system/qlie_sysvoice.ks", "system/source_config.ks", "system/config.ks",
                 "system/saveload.ks", "scenario/first.ks"):
        raw = reader.read(name)
        packaged[name] = dict(bytes=len(raw), sha256=sha(raw))
    with zipfile.ZipFile(R018_APK) as z:
        r18 = XP3Reader(z.read("assets/tsuki/part00.bin"))
    base_identity = {}
    for name in ("system/qlie_sysvoice.ks", "system/source_config.ks", "system/config.ks",
                 "system/saveload.ks", "system/qlie_routes.ks"):
        base_identity[name] = sha(reader.read(name)) == sha(r18.read(name))
    voices = {}
    for name in entries:
        if name.startswith("data7/ボイス/"):
            voices[name] = sha(reader.read(name)) == sha(r18.read(name))
    abmp = reader.read("system/qlie_abmp.ks")
    preload_src = utf16((PROD / "qlie_preload.ks").read_text(encoding="utf-8"))
    title_src = utf16((PROD / "qlie_title.ks").read_text(encoding="utf-8"))
    first = reader.read("scenario/first.ks").decode("utf-16")
    title_txt = reader.read("system/qlie_title.ks").decode("utf-16")
    sysvoice_txt = reader.read("system/qlie_sysvoice.ks").decode("utf-16")
    checks = dict(
        patch_sha_matches_receipt=sha(patch_raw) == patch_receipt["patch"]["sha256"],
        abmp_is_v34=sha(abmp) == v34["system/qlie_abmp.ks"],
        abmp_has_no_r017_gpu=("qlieGpuAtlas" not in abmp.decode("utf-16")
                              and "gpuEnabled" not in abmp.decode("utf-16")),
        preload_source_bound=sha(reader.read("system/qlie_preload.ks")) == sha(preload_src),
        title_source_bound=sha(reader.read("system/qlie_title.ks")) == sha(title_src),
        first_calls_preload='[call storage="system/qlie_preload.ks"]' in first,
        first_calls_sysvoice='[call storage="system/qlie_sysvoice.ks"]' in first,
        title_60hz="1000.0/60" in title_txt and "1000.0/30" not in title_txt,
        sysvoice_random_all_unlocked="allUnlocked" in sysvoice_txt,
        sysvoice_random_default_zero="SystemVoiceRandomNo === void" in sysvoice_txt,
        r018_base_scripts_unchanged=all(base_identity.values()),
        r018_24_ogg_unchanged=(len(voices) == 24 and all(voices.values())),
        no_data_xp3="assets/data.xp3" not in names,
        no_extra_parts=not any(n.startswith("assets/tsuki/part") and n != "assets/tsuki/part00.bin"
                               for n in names),
        package_voice_count=len(voices),
        source_entry_count=len(entries),
    )
    evidence = dict(
        schema="R019-evidence-1",
        round="R019",
        generated_at="2026-11-27T00:55:00+08:00",
        task=dict(path="D:/Projects/tsuki-otome/tsuki-krkr-audit/docs/t3-collab/R019-task-dsh-2026-11-27.md",
                  sha256=sha_path(AUDIT / "docs/t3-collab/R019-task-dsh-2026-11-27.md"),
                  commit="f2c84f8"),
        source_baseline="bacdfb8",
        provider=dict(provider="deepseek-harness", driver="acpRegistry",
                      requested_model=["qw", "deepseek-v4.1-flash-1017"],
                      executed_model="unknown"),
        thread_id="26424315-2d0b-41e5-bb94-a2ef253127e3",
        task_id="unknown",
        host=dict(audio_muted=True, deterministic_random="Math.random fixed to 0.25 only in test fixture",
                  abmp_random_table="fixed deterministic table only in test fixture"),
        apk=apk,
        build_info=build,
        packaged=dict(entries=checks["source_entry_count"], checks=checks,
                      scripts=packaged, voices=voices,
                      abmp_baseline_commit=patch_receipt["abmp_baseline"]["commit"],
                      abmp_baseline_sha=patch_receipt["abmp_baseline"]["sha256"]),
        patch=patch_receipt["patch"],
        title_ab=dict(on=on, off=off, rgba_rgba=rgba,
                      frame_csv=str(OUT / "title_frame_gaps.csv"),
                      logs=[str(RUN / "title-on/stdout.txt"), str(RUN / "title-off/stdout.txt")],
                      bmp=[str(RUN / "title-on/px_0.bmp"), str(RUN / "title-on/px_1500.bmp"),
                           str(RUN / "title-on/px_3500.bmp"), str(RUN / "title-off/px_0.bmp"),
                           str(RUN / "title-off/px_1500.bmp"), str(RUN / "title-off/px_3500.bmp")],
                      notes="Freeze() equalizes q.started at each sample; Math.random and the ABMP random table are fixed; the 1000ms title intro transition is allowed to finish before capture."),
        shutter=dict(on=results("title-on").get("shutter"), off=results("title-off").get("shutter"),
                     on_lru=results("title-on").get("lru"), off_lru=results("title-off").get("lru")),
        lifecycle=dict(results=logic, status=logic_status, cfgload=cfgload,
                       log=str(OUT / "logic.stdout.txt"),
                       cfgload_log=str(OUT / "cfgload.stdout.txt")),
        budget=dict(limit=134217728, gpu_added_bytes=0,
                    observed_retained_peak=int(on["status"].get("peakBytes", 0)),
                    observed_cache_bytes=int(on["status"].get("cacheBytes", 0))),
        android_device_verified=False,
        untested=["install over v34 on Xiaomi14 Android16", "reuse of phone data.xp3",
                  "Android present/update timing", "touch/thermal", "audible audio"],
    )
    (OUT / "R019-evidence.json").write_text(json.dumps(evidence, ensure_ascii=False, indent=2),
                                           encoding="utf8")
    print(json.dumps(dict(on=on["cold_logo"], off=off["cold_logo"],
                          on_hot=on["hot_title"], off_hot=off["hot_title"],
                          title_open=[on["title_open_gap_ms"], off["title_open_gap_ms"]],
                          rgba_ok=all(x["diff_pixels"] == 0 and x["max_channel"] == 0 for x in rgba),
                          checks=checks, apk=apk["sha256"]), ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())