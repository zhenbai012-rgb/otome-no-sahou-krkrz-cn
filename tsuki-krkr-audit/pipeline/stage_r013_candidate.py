"""Stage the R013 playable-candidate patch.xp3 with a targeted acceptance receipt.

This is deliberately NOT a general "refresh scripts" path. It proves:

  * the old 845-script fingerprint is unchanged except for an explicit allowlist
    (R012 production switch, R013 config loader/guard, acceptance entry);
  * every new script is listed by name and hash;
  * the receipt binds the R013 task, R012 accepted production/evidence hashes and
    this round's real production/launcher/fixture hashes.

Only patch.xp3 (scripts) is written. The accepted 4.2 GB data.xp3 is reused by
hash, never rebuilt or copied.
"""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))

import r013_accept as R  # noqa: E402
from full_payload import collect, script_fingerprint  # noqa: E402
from stage_integrated import write_compact  # noqa: E402
from full_payload import verify_archive  # noqa: E402

OLD_INPUTS = AUDIT / "build/full-content/verified-inputs.json"
OLD_PAYLOAD = AUDIT / "build/integrated-acceptance/integrated-payload.json"
R012_ARTIFACTS = AUDIT / "docs/t3-collab/R012-artifacts.json"
RECEIPT = AUDIT / "build/integrated-acceptance/R013-targeted-receipt.json"
PAYLOAD = AUDIT / "build/integrated-acceptance/r013-payload.json"
TASK = AUDIT / "docs/t3-collab/R013-task-dsh-2026-11-26.md"

ALLOWED_CHANGED = {
    "system/qlie_abmp.ks",        # R012 production candidate, default false
    "scenario/first.ks",          # config call + acceptance guard (normal path identical)
}
ALLOWED_ADDED = {
    "system/qlie_runtime_config.ks",  # new narrow config loader
    "AfterInit.tjs",              # one-shot dispatcher, inert without accept/request.tjs
    "system/tsuki_accept_config.tjs",
    "system/tsuki_accept_fixture.tjs",
}


def sha(path: Path) -> str:
    return hashlib.file_digest(path.open("rb"), "sha256").hexdigest()


def main() -> int:
    config = R.build_config()
    config_script = R.config_script(config)

    files = collect(android=True)
    scripts = {n: v for n, v in files.items() if n.endswith((".ks", ".tjs"))}
    scripts["AfterInit.tjs"] = R.unicode_script(R.DISPATCHER.read_text(encoding="utf-8"))
    scripts["system/tsuki_accept_config.tjs"] = config_script
    scripts["system/tsuki_accept_fixture.tjs"] = R.unicode_script(R.FIXTURE.read_text(encoding="utf-8"))

    new_fp = script_fingerprint(scripts)
    old = json.loads(OLD_INPUTS.read_text(encoding="utf-8"))
    old_fp = old["android_script_fingerprint"]
    if not old.get("ok") or len(old_fp) != 845:
        raise SystemExit("old verified inputs are not the accepted 845-script receipt")

    missing = sorted(set(old_fp) - set(new_fp))
    if missing:
        raise SystemExit("scripts disappeared: " + repr(missing))
    changed = sorted(n for n in old_fp if old_fp[n] != new_fp.get(n))
    added = sorted(set(new_fp) - set(old_fp))
    if set(changed) - ALLOWED_CHANGED:
        raise SystemExit("unexpected changed scripts: " + repr(sorted(set(changed) - ALLOWED_CHANGED)))
    if set(added) - ALLOWED_ADDED:
        raise SystemExit("unexpected added scripts: " + repr(sorted(set(added) - ALLOWED_ADDED)))
    if changed != sorted(ALLOWED_CHANGED):
        # qlie_runtime_config is new, so it must be in added, not changed.
        raise SystemExit("changed allowlist mismatch: " + repr(changed))
    if added != sorted(ALLOWED_ADDED):
        raise SystemExit("added allowlist mismatch: " + repr(added))

    r012 = json.loads(R012_ARTIFACTS.read_text(encoding="utf-8"))
    r012_prod = r012["production"]["sha256"]
    if r012_prod != config["production_sha256"]:
        raise SystemExit("R012 production hash no longer matches the runtime source")
    if sha(R.CONFIG_SOURCE) != sha(R.CONFIG_RUNTIME):
        raise SystemExit("runtime config loader differs from committed production source")
    if sha(R.PRODUCTION_SOURCE) != sha(R.PRODUCTION_RUNTIME):
        raise SystemExit("runtime qlie_abmp.ks differs from committed production source")

    first_runtime = (R.RUNTIME / "scenario/first.ks").read_text(encoding="utf-8")
    for needle in ('[call storage="system/qlie_runtime_config.ks"]', "TsukiAcceptanceActive"):
        if needle not in first_runtime:
            raise SystemExit("runtime first.ks missing expected anchor: " + needle)

    receipt = dict(
        schema="R013-targeted-acceptance-1",
        round="R013",
        ok=True,
        generated=R.BUILD_ID,
        task=dict(path=str(TASK), sha256=sha(TASK)),
        source_baseline="6e53a58",
        production=dict(
            file="krkr/system/qlie_abmp.ks",
            sha256=config["production_sha256"],
            runtime_sha256=config["runtime_production_sha256"],
            r012_commit="27c00dc",
            r012_default=False,
            algorithm_unchanged=r012["production"]["function_fingerprints"],
        ),
        config=dict(
            file="krkr/system/qlie_runtime_config.ks",
            sha256=sha(R.CONFIG_SOURCE),
            runtime_sha256=sha(R.CONFIG_RUNTIME),
            default=False,
            accepts=["shutter_planned=true", "shutter_planned=false"],
            rejects=["missing", "unknown key", "duplicate key", "invalid value", "non-lowercase"],
        ),
        first_ks=dict(
            sha256=new_fp["scenario/first.ks"],
            config_call=True,
            acceptance_guard='TsukiAcceptanceActive (normal launch path unchanged; [else] -> [s])',
        ),
        acceptance_entry=dict(
            dispatcher=dict(path=str(R.DISPATCHER), sha256=sha(R.DISPATCHER)),
            fixture=dict(path=str(R.FIXTURE), sha256=sha(R.FIXTURE)),
            config_script_sha256=R.sha256_bytes(config_script),
            fixed_times_sha256=config["bench"]["fixed_times_sha256"],
            fixed_drift_sha256=config["bench"]["fixed_drift_sha256"],
            fixed_times_count=len(config["bench"]["fixed_times"]),
            fixed_drift_count=len(config["bench"]["fixed_drift_times"]),
            plan=config["bench"]["plan"],
            cases=[c["case_id"] for c in config["cases"]],
            production_setter_only=True,
        ),
        embedded=dict(
            AfterInit=R.sha256_bytes(R.unicode_script(R.DISPATCHER.read_text(encoding="utf-8"))),
            accept_fixture=R.sha256_bytes(R.unicode_script(R.FIXTURE.read_text(encoding="utf-8"))),
            accept_config=R.sha256_bytes(config_script),
            runtime_config=new_fp["system/qlie_runtime_config.ks"],
            planned_switch=new_fp["system/qlie_abmp.ks"],
            first_ks=new_fp["scenario/first.ks"],
        ),
        launcher=dict(
            source="android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java",
            sha256=sha(AUDIT / "android/java/jp/wamsoft/krkrz/TsukiLauncherActivity.java"),
            result_tail_sha256=sha(AUDIT / "android/java/jp/wamsoft/krkrz/AcceptanceResultTail.java"),
            accept_engine_sha256=sha(AUDIT / "android/java/jp/wamsoft/krkrz/ShutterAcceptEngineActivity.java"),
            ui_label="合页优化（实验）",
            default=False,
        ),
        android_build=dict(
            project="D:/Dev/TsukiAndroid/r013-android",
            application_id=R.APP_ID,
            version_code=R.VERSION_CODE,
            version_name=R.VERSION_NAME,
            engine_sha256=config["engine_sha256"],
        ),
        old=dict(
            verified_inputs=str(OLD_INPUTS),
            verified_inputs_sha256=sha(OLD_INPUTS),
            scripts=len(old_fp),
            fingerprint_sha256=R.sha256_bytes(json.dumps(old_fp, sort_keys=True).encode("utf8")),
        ),
        new=dict(
            scripts=len(new_fp),
            fingerprint=new_fp,
            fingerprint_sha256=R.sha256_bytes(json.dumps(new_fp, sort_keys=True).encode("utf8")),
            changed=changed,
            added=added,
            unchanged=len(old_fp) - len(changed),
        ),
        r012_evidence=dict(
            artifacts=str(R012_ARTIFACTS),
            artifacts_sha256=sha(R012_ARTIFACTS),
            host_typical_reduction=0.1429678699648792,
            correctness_receipt=r012.get("correctness", {}).get("receipt", {}),
            benchmark_csv=r012.get("benchmark", {}).get("csv", {}),
            note="Host R012 result is quoted, not re-run this round; phone gain remains unmeasured.",
        ),
        scope_note=("Targeted acceptance for this candidate only. Not a full re-acceptance of "
                    "the 4.2 GB payload, and not an Android device PASS."),
    )
    RECEIPT.parent.mkdir(parents=True, exist_ok=True)
    RECEIPT.write_text(json.dumps(receipt, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"receipt: {RECEIPT} changed={changed} added={added} scripts={len(new_fp)}")

    stage = R.STAGE
    stage.mkdir(parents=True, exist_ok=True)
    patch = stage / "patch.xp3"
    manifest, _ = write_compact(patch, scripts, compress_scripts=True)
    verify_archive(patch, manifest)
    (stage / "patch.xp3.files.json").write_text(json.dumps(manifest, ensure_ascii=False), encoding="utf-8")

    old_payload = json.loads(OLD_PAYLOAD.read_text(encoding="utf-8"))
    data = old_payload["archives"]["data.xp3"]
    data_path = stage / "data.xp3"
    if data_path.stat().st_size != data["bytes"] or sha(data_path) != data["sha256"]:
        raise SystemExit("accepted data.xp3 identity changed")

    payload = dict(
        ok=True,
        round="R013",
        archives=dict(
            **{"data.xp3": data},
            **{"patch.xp3": dict(bytes=patch.stat().st_size, sha256=sha(patch))},
        ),
        android_script_fingerprint=new_fp,
        scripts=len(new_fp),
        targeted_receipt=str(RECEIPT),
        targeted_receipt_sha256=sha(RECEIPT),
        scenarios=280,
        reading_units=41882,
        android_device_verified=False,
    )
    payload["payload_bytes"] = sum(v["bytes"] for v in payload["archives"].values())
    PAYLOAD.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"patch: {patch} {patch.stat().st_size} bytes sha={payload['archives']['patch.xp3']['sha256']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
