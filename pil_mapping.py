"""Determine Pillow's exact NEAREST index mapping, then validate the binding PNGs."""
import numpy as np
from PIL import Image

n = 5
N = 13
src = Image.fromarray(np.arange(n, dtype=np.uint8).reshape(1, n) * 10, mode="L")
dst = np.array(src.resize((N, 1), Image.NEAREST)).ravel()
idx = (dst // 10).astype(int)
print("PIL NEAREST 5->13 index map:", idx)
print("floor((d+0.5)*n/N)      :", [int(np.floor((d + 0.5) * n / N)) for d in range(N)])
print("int(d*n/N + 0.5)         :", [int(d * n / N + 0.5) for d in range(N)])
print("round(d*(n-1)/(N-1))     :", [round(d * (n - 1) / (N - 1)) for d in range(N)])
print("floor(d*(n-1)/(N-1)+.5)  :", [int(np.floor(d * (n - 1) / (N - 1) + 0.5)) for d in range(N)])
