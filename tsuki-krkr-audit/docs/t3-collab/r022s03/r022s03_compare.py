"""R022-S03 final four-channel comparison of the two small canvases.

Inputs are produced by r022s03_composite_harness.cpp (GPU) and
r022s03_cpu_kernel_oracle.cpp (real production CPU kernel).  This script only
compares raw BGRA bytes; it does not implement or adjust a blend formula.
"""
import hashlib
import json
from pathlib import Path

OUT = Path(r'D:/Projects/tsuki-otome/.local/r022s03')
W, H = 120, 80

CASES = [
    ('case1_opaque', OUT / 'cpu1_kernel.rgba', OUT / 'case1_opaque.rgba'),
    ('case2_alpha_clip', OUT / 'cpu2_kernel.rgba', OUT / 'case2_alpha_clip.rgba'),
]


def sha(path: Path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def info(path: Path):
    return dict(path=str(path), bytes=path.stat().st_size, sha256=sha(path))


def compare(name: str, cpu_path: Path, gpu_path: Path):
    cpu = cpu_path.read_bytes()
    gpu = gpu_path.read_bytes()
    assert len(cpu) == len(gpu) == W * H * 4, (name, len(cpu), len(gpu))
    diffs = [i for i in range(len(cpu)) if cpu[i] != gpu[i]]
    alphas = list(cpu[3::4])
    hist = {i: alphas.count(i) for i in range(256) if alphas.count(i)}
    transparent_rgb = sum(1 for i in range(0, len(cpu), 4)
                          if cpu[i + 3] == 0 and (cpu[i] or cpu[i + 1] or cpu[i + 2]))
    out = dict(
        name=name, size=[W, H], bytes=len(cpu),
        cpu=info(cpu_path), gpu=info(gpu_path),
        diff_bytes=len(diffs), max_channel_difference=0, bbox=None,
        alpha=dict(distinct=len(hist), min=min(alphas), max=max(alphas),
                   zero=hist.get(0, 0), opaque255=hist.get(255, 0),
                   transparent_nonzero_rgb=transparent_rgb),
        alpha_histogram=hist,
    )
    if diffs:
        i = diffs[0]
        px = i // 4
        out['max_channel_difference'] = max(abs(cpu[j] - gpu[j]) for j in diffs)
        out['bbox'] = [None, None, None, None]
        out['first'] = dict(byte=i, pixel=[px % W, px // W],
                            cpu=list(cpu[px * 4:px * 4 + 4]),
                            gpu=list(gpu[px * 4:px * 4 + 4]))
    return out


def main():
    results = {name: compare(name, cpu, gpu) for name, cpu, gpu in CASES}
    (OUT / 'composite-compare.json').write_text(
        json.dumps(results, ensure_ascii=False, indent=1), encoding='utf-8')
    print(json.dumps(results, ensure_ascii=False, indent=1))


if __name__ == '__main__':
    main()