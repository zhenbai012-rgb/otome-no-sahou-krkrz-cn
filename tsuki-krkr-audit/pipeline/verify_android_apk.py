"""Verify the real signed APK, resources, ABI, manifest and 16 KB compatibility."""
import hashlib
import json
import os
from pathlib import Path
import re
import struct
import subprocess
import zipfile

ENV = Path(r"D:\Dev\TsukiAndroid")
PROJECT = ENV / "probe"
BUILD_TOOLS = ENV / "sdk/build-tools/36.0.0"


def run(command):
    env = os.environ.copy()
    env["JAVA_HOME"] = str(ENV / "jdk/jdk-21.0.13+9")
    env["PATH"] = env["JAVA_HOME"] + "/bin;" + env["PATH"]
    if str(command[0]).lower().endswith((".bat", ".cmd")):
        command = ["cmd.exe", "/d", "/c"] + command
    p = subprocess.run(command, capture_output=True, env=env)
    return {"ok": p.returncode == 0, "code": p.returncode,
            "output": (p.stdout + p.stderr).decode("utf-8", errors="replace")}


def elf_info(data):
    if data[:6] != b"\x7fELF\x02\x01":
        raise RuntimeError("Expected a little-endian ELF64 library")
    header = struct.unpack_from("<16sHHIQQQIHHHHHH", data)
    machine, phoff, entry_size, count = header[2], header[5], header[9], header[10]
    loads = []
    for i in range(count):
        p = struct.unpack_from("<IIQQQQQQ", data, phoff + i * entry_size)
        if p[0] == 1:
            loads.append({"offset": p[2], "virtual_address": p[3], "alignment": p[7],
                          "aligned_16k": p[7] >= 16384 and (p[2] - p[3]) % 16384 == 0})
    return {"machine": machine, "load_segments": loads,
            "ok": machine == 183 and bool(loads) and all(p["aligned_16k"] for p in loads)}


def main():
    apk_dir = PROJECT / "build/android/app/outputs/apk/debug"
    metadata = json.loads((apk_dir / "output-metadata.json").read_text(encoding="utf-8"))
    elements = metadata["elements"]
    if len(elements) != 1:
        raise RuntimeError("Expected one universal ARM64 output in Gradle metadata")
    apk = apk_dir / elements[0]["outputFile"]
    signature = run([str(BUILD_TOOLS / "apksigner.bat"), "verify", "--verbose", "--print-certs", str(apk)])
    alignment = run([str(BUILD_TOOLS / "zipalign.exe"), "-c", "-P", "16", "4", str(apk)])
    manifest = run([str(BUILD_TOOLS / "aapt2.exe"), "dump", "badging", str(apk)])
    config = json.loads((PROJECT / "app-config.json").read_text(encoding="utf-8"))
    required_badges = ["package: name='local.tsukiotome.probe'", "targetSdkVersion:'36'",
                       "launchable-activity: name='jp.wamsoft.krkrz.TsukiLauncherActivity'",
                       f"versionCode='{config['versionCode']}'", f"versionName='{config['versionName']}'"]
    manifest["required_fields_ok"] = all(s in manifest["output"] for s in required_badges)
    libraries = {}
    with zipfile.ZipFile(apk) as z:
        crc_ok = z.testzip() is None
        names = z.namelist()
        compressed_payload = sum(i.compress_size for i in z.infolist())
        abis = sorted({n.split("/")[1] for n in names if n.startswith("lib/") and n.endswith(".so")})
        for n in names:
            if n.startswith("lib/") and n.endswith(".so"):
                libraries[n] = elf_info(z.read(n))
        embedded = hashlib.sha256(z.read("assets/data.xp3")).hexdigest()
    with (PROJECT / "archive/data.xp3").open("rb") as f:
        expected = hashlib.file_digest(f, "sha256").hexdigest()
    with apk.open("rb") as f:
        apk_hash = hashlib.file_digest(f, "sha256").hexdigest()
    expected_libs = {"lib/arm64-v8a/libSDL3.so", "lib/arm64-v8a/libkrkrz.so", "lib/arm64-v8a/libc++_shared.so"}
    inputs=json.loads((PROJECT/'build-inputs.json').read_text(encoding='utf-8'))
    stale_inputs=[p for p,h in inputs['source_inputs'].items() if not Path(p).is_file() or hashlib.sha256(Path(p).read_bytes()).hexdigest()!=h]
    optimized=json.loads((PROJECT/'native-optimization-validation.json').read_text(encoding='utf-8'))
    bmp=json.loads((PROJECT/'bmp-storage-validation.json').read_text(encoding='utf-8'))
    bmp_source=ENV/'krkrz_dev/src/core/common/visual/GraphicsLoaderIntf.cpp'
    checks = {"signature": signature["ok"], "zip_alignment_16k": alignment["ok"],
              "manifest": manifest["ok"] and manifest["required_fields_ok"],
              "zip_crc": crc_ok, "arm64_only": abis == ["arm64-v8a"],
              "required_libraries": expected_libs.issubset(libraries),
              "elf_alignment_16k": bool(libraries) and all(p["ok"] for p in libraries.values()),
              "embedded_resource_hash": embedded == expected,
              "no_large_incremental_archive_gaps": apk.stat().st_size-compressed_payload < 8*1024*1024,
              "build_inputs_current": not stale_inputs,
              "native_optimization_contract":optimized.get('ok') is True and len(optimized.get('hot_files',{}))==4,
              "android_bmp_storage_contract":bmp.get('ok') is True and bmp.get('source_sha256')==hashlib.sha256(bmp_source.read_bytes()).hexdigest()}
    scope=json.loads((Path(__file__).resolve().parents[1]/'android/probe/content-scope.json').read_text(encoding='utf8'))
    if scope.get('kind')=='full-content':
        from verify_full_package import verify_resources
        payload=verify_resources()
        previous=Path('D:/Game/TsukiOtome_Android_Probe/0.1.29-probe/TsukiOtome-Android-Probe-0.1.29-probe-debug.apk')
        previous_signature=run([str(BUILD_TOOLS/'apksigner.bat'),'verify','--print-certs',str(previous)])
        def certificate(result):return re.findall(r'certificate SHA-256 digest: (\w+)',result['output'])
        checks['same_signer_as_previous_phone_apk']=previous_signature['ok'] and bool(certificate(signature)) and certificate(signature)==certificate(previous_signature)
    else:
        from verify_packaged_runtime import verify_apk
        payload=verify_apk(apk)
    checks.update(payload['checks'])
    from verify_bmp_storage import verify_apk_writer
    native_bmp=verify_apk_writer(apk);checks['actual_apk_bmp_native_writer']=native_bmp['ok']
    report = {"ok": all(checks.values()), "apk": str(apk), "bytes": apk.stat().st_size,
              "sha256": apk_hash, "checks": checks, "libraries": libraries,
              "resource_sha256": embedded, "signature": signature, "alignment": alignment,
              "manifest": manifest, "android_device_verified": False,
              "pc_chinese_1to1_verified": False,"stale_build_inputs":stale_inputs,"packaged_runtime":payload,"native_bmp":native_bmp}
    (PROJECT / "apk-validation.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({k: report[k] for k in ("ok", "apk", "bytes", "sha256", "checks", "android_device_verified")},
                     ensure_ascii=False, indent=2))
    if not report["ok"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
