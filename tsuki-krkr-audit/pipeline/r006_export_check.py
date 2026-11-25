#!/usr/bin/env python3
"""R006 synthetic export check (no device claim, no engine).

Builds an export ZIP around the accepted host protocol raw data and the actual
diagnostic APK identity/hash. The ZIP is labelled synthetic: it proves the
parser binds identity/run-request/hashes/APK bytes, not that a phone ran.

  py -3.14 -X utf8 pipeline/r006_export_check.py \
    --identity <apk-identity.json> --benchmark-run <run> \
    --apk <apk> --out <dir>
"""
from __future__ import annotations

import argparse
import json
import sys
import zipfile
from pathlib import Path

AUDIT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(AUDIT / "pipeline"))
import verify_shutter_android as verifier  # noqa: E402


def sha256_bytes(data: bytes) -> str:
    import hashlib
    return hashlib.sha256(data).hexdigest()


def build_zip(path: Path, identity: dict, run: Path, apk_sha: str, *,
              traversal: bool = False) -> None:
    run_name = run.name
    result = (run / "result.trace.bmp").read_bytes()
    console = (run / "krkr.console.log").read_bytes()
    request = json.loads((run / "run-request.json").read_text(encoding="utf-8"))
    request["identity_build"] = identity["build_id"]
    request["app_id"] = identity["app_id"]
    request["version_code"] = identity["version_code"]
    request["data_xp3_sha256"] = identity["data_xp3_sha256"]
    request["fixture_sha256"] = identity["source"]["fixture_sha256"]
    manifest = {
        "schema": "R006-android-export-1", "synthetic": True,
        "app_id": identity["app_id"], "version_name": identity["version_name"],
        "version_code": identity["version_code"], "identity_build": identity["build_id"],
        "data_xp3_sha256": identity["data_xp3_sha256"],
        "data_xp3_bytes": identity["data_xp3_bytes"],
        "data_xp3_file_count": identity["data_xp3_file_count"],
        "fixture_sha256": identity["source"]["fixture_sha256"],
        "native": identity["native"], "identity": identity,
        "apk_sha256": apk_sha,
        "device": {"model": "SYNTHETIC-HOST", "manufacturer": "none",
                   "android": "synthetic", "sdk": 0, "abis": ["host-x86_64"]},
        "runs": [run_name],
    }
    files = {
        "manifest.json": json.dumps(manifest, indent=2).encode(),
        f"runs/{run_name}/run-request.json": json.dumps(request, indent=2).encode(),
        f"runs/{run_name}/result.trace.bmp": result,
        "console/krkr.console.log": console,
    }
    if traversal:
        files["../escape.txt"] = b"escape"
    hashes = {name: {"bytes": len(data), "sha256": sha256_bytes(data)}
              for name, data in files.items()}
    files["hashes.json"] = json.dumps(hashes, indent=2).encode()
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as archive:
        for name, data in files.items():
            archive.writestr(name, data)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--identity", required=True)
    parser.add_argument("--benchmark-run", required=True)
    parser.add_argument("--apk", required=True)
    parser.add_argument("--out", required=True)
    args = parser.parse_args()
    identity = json.loads(Path(args.identity).read_text(encoding="utf-8-sig"))
    run = Path(args.benchmark_run)
    apk = Path(args.apk)
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    apk_sha = verifier._sha256_path(apk)
    positive = out / "R006-synthetic-export.zip"
    build_zip(positive, identity, run, apk_sha)
    result = verifier.validate_export(positive, identity, synthetic=True, apk=apk)
    (out / "synthetic-export-validation.json").write_text(
        json.dumps(result, ensure_ascii=False, indent=2), encoding="utf-8")
    negative = out / "R006-synthetic-export-traversal.zip"
    build_zip(negative, identity, run, apk_sha, traversal=True)
    neg = verifier.validate_export(negative, identity, synthetic=True, apk=apk)
    summary = {
        "ok": bool(result.get("ok") and not neg.get("ok")
                   and any("unsafe" in f for f in neg.get("failures", []))),
        "positive": {k: result.get(k) for k in ("ok", "synthetic", "device_pass", "runs", "files")},
        "negative_traversal": {"ok": neg.get("ok"), "failures": neg.get("failures", [])[:5]},
        "apk_sha256": apk_sha, "engine_launches": 0,
        "note": "Synthetic ZIP only; no device PASS is claimed.",
    }
    (out / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2),
                                      encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))
    return 0 if summary["ok"] else 1


if __name__ == "__main__":
    raise SystemExit(main())