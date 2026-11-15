"""Install verified official SDK ZIPs; uses ranges for this network's large files."""
import argparse
import json
from pathlib import Path, PurePosixPath
import subprocess
import sys
import zipfile

ENV = Path(r"D:\Dev\TsukiAndroid")
TARGETS = {
    "platforms;android-36": "platforms/android-36",
    "build-tools;36.0.0": "build-tools/36.0.0",
    "platform-tools": "platform-tools",
    "cmake;3.22.1": "cmake/3.22.1",
    "ndk;28.2.13676358": "ndk/28.2.13676358",
}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--ndk", action="store_true")
    args = parser.parse_args()
    packages = json.loads((ENV / "downloads/sdk-packages.json").read_text(encoding="utf-8-sig"))
    seen = set()
    for item in packages:
        name = item["package"]
        if name in seen or name.startswith("ndk;") != args.ndk:
            continue
        seen.add(name)
        dest = ENV / "sdk" / TARGETS[name]
        if (dest / "source.properties").is_file():
            print(f"Installed: {name}", flush=True)
            continue
        archive = ENV / "downloads" / item["url"].rsplit("/", 1)[-1]
        subprocess.run([sys.executable, str(Path(__file__).with_name("download_android_tool.py")),
                        item["url"], str(archive), str(item["size"]), item["checksum"],
                        "--algorithm", item["algorithm"]], check=True)
        with zipfile.ZipFile(archive) as z:
            roots = {PurePosixPath(e.filename).parts[0] for e in z.infolist()}
            strip_root = len(roots) == 1
            dest.mkdir(parents=True, exist_ok=True)
            for e in z.infolist():
                if e.is_dir():
                    continue
                parts = PurePosixPath(e.filename).parts
                if strip_root:
                    parts = parts[1:]
                p = dest.joinpath(*parts)
                if not p.resolve().is_relative_to(dest.resolve()):
                    raise RuntimeError(f"Unsafe ZIP path: {e.filename}")
                p.parent.mkdir(parents=True, exist_ok=True)
                with z.open(e) as src, p.open("wb") as out:
                    import shutil
                    shutil.copyfileobj(src, out)
        if not (dest / "source.properties").is_file():
            raise RuntimeError(f"Missing SDK package metadata after extraction: {name}")
        print(f"Installed verified package: {name}", flush=True)


if __name__ == "__main__":
    main()
