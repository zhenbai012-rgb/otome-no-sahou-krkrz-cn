"""Stage the R014 patch with a targeted receipt extending the accepted R013 one.

Only patch.xp3 (scripts) is written, into the marked D:/Dev/TsukiAndroid/r014-stage.
The accepted 4.2 GB data.xp3 is hard-linked and checked by hash, never rebuilt.
The old R013 receipt is the comparison baseline; the only allowed changes are
startup.tjs and the generated accept-config identity (version 34).

Refuses to write the formal probe/integrated patch or the R013 receipt.
"""
from __future__ import annotations

import hashlib
import json
import os
import sys
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))

import r014_accept as R14  # noqa: E402
import r013_accept as R13  # noqa: E402
from full_payload import collect, script_fingerprint, verify_archive  # noqa: E402
from stage_integrated import write_compact  # noqa: E402

R013_RECEIPT = AUDIT / "build/integrated-acceptance/R013-targeted-receipt.json"
R013_PAYLOAD = AUDIT / "build/integrated-acceptance/r013-payload.json"
R012_ARTIFACTS = AUDIT / "docs/t3-collab/R012-artifacts.json"
TASK = AUDIT / "docs/t3-collab/R014-task-dsh-2026-11-26.md"
STARTUP_CHECK = AUDIT.parent / "r014-work/R014-startup-check.json"
RECEIPT = AUDIT / "build/integrated-acceptance/R014-targeted-receipt.json"
PAYLOAD = AUDIT / "build/integrated-acceptance/r014-payload.json"
STAGE_CHECK = AUDIT / "build/integrated-acceptance/R014-startup-check.json"
DATA_SOURCE = Path("D:/Dev/TsukiAndroid/r013-stage/data.xp3")
FORBIDDEN = {
    AUDIT / "build/integrated-acceptance/R013-targeted-receipt.json",
    AUDIT / "build/integrated-acceptance/r013-payload.json",
    Path("D:/Dev/TsukiAndroid/r013-stage/patch.xp3"),
    Path("D:/Dev/TsukiAndroid/probe/full-content/patch.xp3"),
}
ALLOWED_CHANGED = {"startup.tjs", "system/tsuki_accept_config.tjs"}


def sha(path: Path) -> str:
    return hashlib.file_digest(path.open("rb"), "sha256").hexdigest()


def sha_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def diff_paths(a, b, prefix=""):
    out = []
    if type(a) is not type(b):
        return [prefix + ":" + type(a).__name__ + "->" + type(b).__name__]
    if isinstance(a, dict):
        for k in sorted(set(a) | set(b)):
            if k not in a or k not in b:
                out.append(prefix + "." + k)
            else:
                out.extend(diff_paths(a[k], b[k], prefix + "." + k))
    elif isinstance(a, list):
        if len(a) != len(b):
            out.append(prefix + ":len")
        else:
            for i, (x, y) in enumerate(zip(a, b)):
                out.extend(diff_paths(x, y, prefix + f"[{i}]"))
    elif a != b:
        out.append(prefix)
    return out


def main() -> int:
    old_receipt = json.loads(R013_RECEIPT.read_text(encoding="utf-8"))
    old_payload = json.loads(R013_PAYLOAD.read_text(encoding="utf-8"))
    old_fp = old_receipt["new"]["fingerprint"]
    if len(old_fp) != 849:
        raise SystemExit("R013 baseline is not the accepted 849-script receipt")

    old_config = R13.build_config()
    new_config = R14.build_config()
    config_diff = diff_paths(old_config, new_config)
    if set(config_diff) != {".version_name", ".version_code", ".build_id"}:
        raise SystemExit("accept-config changed beyond version identity: " + repr(config_diff))
    old_cfg = R13.config_script(old_config)
    if sha_bytes(old_cfg) != old_fp["system/tsuki_accept_config.tjs"]:
        raise SystemExit("reconstructed R013 accept config does not match its receipt")
    new_cfg = R14.config_script(new_config)

    files = collect(android=True)
    scripts = {n: v for n, v in files.items() if n.endswith((".ks", ".tjs"))}
    scripts["AfterInit.tjs"] = R13.unicode_script(R13.DISPATCHER.read_text(encoding="utf-8"))
    scripts["system/tsuki_accept_config.tjs"] = new_cfg
    scripts["system/tsuki_accept_fixture.tjs"] = R13.unicode_script(
        R13.FIXTURE.read_text(encoding="utf-8"))

    new_fp = script_fingerprint(scripts)
    missing = sorted(set(old_fp) - set(new_fp))
    if missing:
        raise SystemExit("scripts disappeared: " + repr(missing))
    changed = sorted(n for n in old_fp if old_fp[n] != new_fp.get(n))
    added = sorted(set(new_fp) - set(old_fp))
    if set(changed) != ALLOWED_CHANGED:
        raise SystemExit("unexpected changed scripts: " + repr(changed))
    if added:
        raise SystemExit("unexpected added scripts: " + repr(added))
    equal = [n for n in old_fp if old_fp[n] == new_fp[n]]
    if len(equal) != 847:
        raise SystemExit("expected 847 byte-identical scripts, got " + str(len(equal)))

    prefix = R14.startup_prefix_text()
    new_startup = scripts["startup.tjs"].decode("utf-16")
    fonts = "".join(f'Font.addFont("fonts/{n}");\n' for n in ("msyh.ttc", "simsun.ttc", "simhei.ttf"))
    if not new_startup.startswith(fonts + prefix):
        raise SystemExit("production prefix is not inlined after the three fonts")
    body = new_startup[len(fonts + prefix):]
    old_startup = (fonts + R14.OLD_PREFIX + body).encode("utf-16")
    old_startup_embedded = b"\xff\xfe" + old_startup[2:]
    if sha_bytes(old_startup_embedded) != old_fp["startup.tjs"]:
        raise SystemExit("startup body changed beyond the guarded prefix")
    if "typeof global.TsukiLogToFile" not in new_startup:
        raise SystemExit("guarded typeof read missing")
    if 'global.TsukiLogToFile = false' not in new_startup:
        raise SystemExit("default false initialization missing")

    check = json.loads(STARTUP_CHECK.read_text(encoding="utf-8"))
    if not check.get("ok") or check.get("android_device_verified") is not False:
        raise SystemExit("host startup check is not a passing host-only result")

    forbidden = {p.resolve() for p in FORBIDDEN}
    for target in (RECEIPT, PAYLOAD, STAGE_CHECK, R14.STAGE / "patch.xp3"):
        if target.resolve() in forbidden:
            raise SystemExit("refusing to overwrite a formal/R013 artifact: " + str(target))

    r012 = json.loads(R012_ARTIFACTS.read_text(encoding="utf-8"))
    if r012["production"]["sha256"] != new_config["production_sha256"]:
        raise SystemExit("R012 production hash no longer matches the runtime source")
    if sha(R13.CONFIG_SOURCE) != sha(R13.CONFIG_RUNTIME):
        raise SystemExit("runtime config loader differs from committed production source")
    if sha(R13.PRODUCTION_SOURCE) != sha(R13.PRODUCTION_RUNTIME):
        raise SystemExit("runtime qlie_abmp.ks differs from committed production source")

    receipt = dict(
        schema="R014-targeted-acceptance-1",
        round="R014",
        ok=True,
        generated=R14.BUILD_ID,
        task=dict(path=str(TASK), sha256=sha(TASK)),
        source_baseline="97cf6d3",
        previous=dict(
            round="R013",
            receipt=str(R013_RECEIPT),
            receipt_sha256=sha(R013_RECEIPT),
            scripts=len(old_fp),
            fingerprint_sha256=old_receipt["new"]["fingerprint_sha256"],
        ),
        production_startup=dict(
            file="krkr/system/tsuki_android_startup.tjs",
            sha256=sha(R14.STARTUP_PREFIX),
            inlined_verbatim=True,
            default=False,
            guard='typeof global.TsukiLogToFile === "undefined" -> global.TsukiLogToFile=false',
            explicit_true_calls="Debug.startLogToFile()",
            old_expression=R14.OLD_PREFIX.strip(),
        ),
        production=dict(
            file="krkr/system/qlie_abmp.ks",
            sha256=new_config["production_sha256"],
            runtime_sha256=new_config["runtime_production_sha256"],
            r012_commit="27c00dc",
            r012_default=False,
            algorithm_unchanged=r012["production"]["function_fingerprints"],
        ),
        config=dict(
            file="system/tsuki_accept_config.tjs",
            version_code=R14.VERSION_CODE,
            version_name=R14.VERSION_NAME,
            build_id=R14.BUILD_ID,
            only_version_identity_changed=True,
            changed_paths=config_diff,
            sha256=sha_bytes(new_cfg),
            previous_sha256=sha_bytes(old_cfg),
        ),
        first_ks=dict(
            sha256=new_fp["scenario/first.ks"],
            unchanged_from_r013=True,
            config_call=True,
            acceptance_guard="TsukiAcceptanceActive (normal launch path unchanged)",
        ),
        acceptance_entry=dict(
            dispatcher=dict(path=str(R13.DISPATCHER), sha256=sha(R13.DISPATCHER)),
            fixture=dict(path=str(R13.FIXTURE), sha256=sha(R13.FIXTURE)),
            fixed_times_sha256=new_config["bench"]["fixed_times_sha256"],
            fixed_drift_sha256=new_config["bench"]["fixed_drift_sha256"],
            fixed_times_count=len(new_config["bench"]["fixed_times"]),
            fixed_drift_count=len(new_config["bench"]["fixed_drift_times"]),
            plan=new_config["bench"]["plan"],
            cases=[c["case_id"] for c in new_config["cases"]],
            production_setter_only=True,
        ),
        startup_check=dict(
            path=str(STAGE_CHECK),
            sha256=sha(STARTUP_CHECK),
            host_only=True,
            android_device_verified=False,
            cases={k: dict(reached_first_ks=v["reached_first_ks"],
                           member_error=v["member_error"],
                           log_switch_calls=v["log_switch_calls"])
                   for k, v in check["cases"].items()},
            substitutions=check["substitutions"],
            not_substituted=check["not_substituted"],
        ),
        embedded=dict(
            startup=new_fp["startup.tjs"],
            AfterInit=new_fp["AfterInit.tjs"],
            accept_config=new_fp["system/tsuki_accept_config.tjs"],
            accept_fixture=new_fp["system/tsuki_accept_fixture.tjs"],
            runtime_config=new_fp["system/qlie_runtime_config.ks"],
            planned_switch=new_fp["system/qlie_abmp.ks"],
            first_ks=new_fp["scenario/first.ks"],
        ),
        launcher=dict(
            source="android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java",
            sha256=sha(AUDIT / "android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java"),
            result_tail_sha256=sha(AUDIT / "android/java/jp/wamsoft/krkrz/AcceptanceResultTail.java"),
            accept_engine=dict(
                path="android/java/jp/wamsoft/krkrz/ShutterAcceptEngineActivity.java",
                sha256=sha(AUDIT / "android/java/jp/wamsoft/krkrz/ShutterAcceptEngineActivity.java"),
                on_destroy_ends_dedicated_process=True,
                reason="startup failure destroys the Activity without System.exit(); the "
                       "process-presence gate would otherwise block correctness -> fixedab",
            ),
            ui_label="合页优化（实验）",
            default=False,
        ),
        android_build=dict(
            project="D:/Dev/TsukiAndroid/r013-android",
            application_id=R13.APP_ID,
            version_code=R14.VERSION_CODE,
            version_name=R14.VERSION_NAME,
            engine_sha256=new_config["engine_sha256"],
            native_libraries_unchanged=True,
        ),
        new=dict(
            scripts=len(new_fp),
            fingerprint=new_fp,
            fingerprint_sha256=R13.sha256_bytes(json.dumps(new_fp, sort_keys=True).encode("utf8")),
            changed=changed,
            added=added,
            unchanged=len(equal),
        ),
        r012_evidence=dict(
            artifacts=str(R012_ARTIFACTS),
            artifacts_sha256=sha(R012_ARTIFACTS),
            host_typical_reduction=0.1429678699648792,
            note="Host R012 result is quoted, not re-run this round; phone gain remains unmeasured.",
        ),
        scope_note=("Startup repair candidate only. Not an Android device PASS and not a "
                    "performance verdict; planned flag remains false."),
    )
    RECEIPT.parent.mkdir(parents=True, exist_ok=True)
    RECEIPT.write_text(json.dumps(receipt, ensure_ascii=False, indent=2), encoding="utf-8")
    STAGE_CHECK.write_bytes(STARTUP_CHECK.read_bytes())
    print(f"receipt: {RECEIPT} changed={changed} equal={len(equal)}")

    stage = R14.STAGE
    stage.mkdir(parents=True, exist_ok=True)
    marker = stage / ".r014-stage.json"
    marker.write_text(json.dumps(dict(schema="R014-stage-1", task="R014",
                                      created=str(Path(__file__).name)), indent=2),
                      encoding="utf-8")
    patch = stage / "patch.xp3"
    manifest, _ = write_compact(patch, scripts, compress_scripts=True)
    verify_archive(patch, manifest)
    (stage / "patch.xp3.files.json").write_text(json.dumps(manifest, ensure_ascii=False),
                                               encoding="utf-8")

    data = old_payload["archives"]["data.xp3"]
    if not DATA_SOURCE.is_file():
        raise SystemExit("accepted data.xp3 source missing: " + str(DATA_SOURCE))
    if DATA_SOURCE.stat().st_size != data["bytes"]:
        raise SystemExit("accepted data.xp3 size changed")
    dest = stage / "data.xp3"
    if dest.exists():
        dest.unlink()
    os.link(DATA_SOURCE, dest)
    if dest.stat().st_size != data["bytes"] or sha(dest) != data["sha256"]:
        raise SystemExit("hard-linked data.xp3 identity changed")
    if sha(dest) != old_payload["archives"]["data.xp3"]["sha256"]:
        raise SystemExit("data.xp3 differs from the accepted R013 payload")

    payload = dict(
        ok=True,
        round="R014",
        archives=dict(
            **{"data.xp3": data},
            **{"patch.xp3": dict(bytes=patch.stat().st_size, sha256=sha(patch))},
        ),
        android_script_fingerprint=new_fp,
        scripts=len(new_fp),
        startup=dict(
            production_prefix=str(R14.STARTUP_PREFIX),
            prefix_sha256=sha(R14.STARTUP_PREFIX),
            startup_sha256=new_fp["startup.tjs"],
            inlined_verbatim=True,
            default=False,
        ),
        targeted_receipt=str(RECEIPT),
        targeted_receipt_sha256=sha(RECEIPT),
        scenarios=280,
        reading_units=41882,
        android_device_verified=False,
    )
    payload["payload_bytes"] = sum(v["bytes"] for v in payload["archives"].values())
    PAYLOAD.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"patch: {patch} {patch.stat().st_size} bytes sha={payload['archives']['patch.xp3']['sha256']}")
    print(f"data:  {dest} hardlink={dest.stat().st_nlink} sha={data['sha256']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())