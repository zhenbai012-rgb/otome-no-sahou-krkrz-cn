"""Fetch large official build tools in resumable ranges and verify SHA-256."""
import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import hashlib
from pathlib import Path
import shutil
import subprocess


def checksum(path, algorithm="sha256"):
    with path.open("rb") as f:
        return hashlib.file_digest(f, algorithm).hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("url")
    ap.add_argument("output", type=Path)
    ap.add_argument("size", type=int)
    ap.add_argument("sha256")
    ap.add_argument("--algorithm", choices=("sha256", "sha1"), default="sha256")
    ap.add_argument("--proxy", default="http://127.0.0.1:7890")
    ap.add_argument("--workers", type=int, default=4)
    args = ap.parse_args()
    out = args.output
    out.parent.mkdir(parents=True, exist_ok=True)
    if out.exists() and out.stat().st_size == args.size and checksum(out, args.algorithm) == args.sha256:
        print(f"Already verified: {out}")
        return
    chunk_size = 4 * 1024 * 1024
    chunks = out.parent / (out.name + ".chunks")
    chunks.mkdir(exist_ok=True)
    ranges = [(n, start, min(start + chunk_size, args.size) - 1)
              for n, start in enumerate(range(0, args.size, chunk_size))]

    def fetch(item):
        n, start, end = item
        part = chunks / f"{n:04d}.part"
        expected = end - start + 1
        if part.exists() and part.stat().st_size == expected:
            return part
        tmp = part.with_suffix(".tmp")
        subprocess.run(["curl.exe", "--proxy", args.proxy, "--http1.1", "-L",
                        "--fail", "--retry", "2", "--retry-all-errors", "--connect-timeout", "15",
                        "--max-time", "120", "--silent", "--show-error",
                        "--range", f"{start}-{end}", args.url, "-o", str(tmp)],
                       check=True)
        if tmp.stat().st_size != expected:
            raise RuntimeError(f"Range {start}-{end}: got {tmp.stat().st_size}, expected {expected}")
        tmp.replace(part)
        return part

    with ThreadPoolExecutor(max_workers=args.workers) as pool:
        for done, future in enumerate(as_completed([pool.submit(fetch, r) for r in ranges]), 1):
            future.result()
            if done == 1 or done % 8 == 0 or done == len(ranges):
                print(f"{out.name}: {done}/{len(ranges)} ranges", flush=True)
    assembled = out.with_suffix(out.suffix + ".verified-tmp")
    with assembled.open("wb") as f:
        for n, _, _ in ranges:
            with (chunks / f"{n:04d}.part").open("rb") as src:
                shutil.copyfileobj(src, f)
    actual = checksum(assembled, args.algorithm)
    if actual != args.sha256:
        raise RuntimeError(f"SHA-256 mismatch: {actual}")
    assembled.replace(out)
    print(f"Verified {out}: {actual}", flush=True)


if __name__ == "__main__":
    main()
