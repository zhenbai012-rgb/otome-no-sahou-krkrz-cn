# -*- coding: utf-8 -*-
"""
把 QLIE 的 DPNG 差分容器转成标准 PNG。

DPNG 格式（实测自 extracted/data3/立ち絵/スタンレー/sta_s_0_0_07.png）：
  头 12 个 u32：
    [0] 'DPNG'  [1] version=1  [2] 块数  [3] 画布宽  [4] 画布高
    [5..11] 第 0 块元数据 (x, y, w, h, png_len, flag, 0)
  随后：[PNG 数据][下一块 28 字节元数据][PNG 数据] ... 共 N 块
  每块 PNG 按 (x,y) 以 alpha_composite 叠到 RGBA 画布上

KAG3 只认标准 PNG，直接喂 DPNG 会抛「Not a PNG file」并中断脚本。
本脚本把转换结果写到 dpng_fixed/<原相对路径>，并生成 dpng_map.json，
由 build_assets.py 把索引值改写到这份可加载副本（原始解包产物保持不动）。
"""
import io, json, struct, sys
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "extracted"
DST = ROOT / "dpng_fixed"
MAP = ROOT / "dpng_map.json"
MAGIC = b"DPNG"
PNG_MAGIC = b"\x89PNG\r\n\x1a\n"


def convert(data):
    """按「每个 PNG 起点前 28 字节 = 该块 (x,y,w,h,len,flag,0)」合成。"""
    if data[:4] != MAGIC:
        return None
    W, H = struct.unpack_from("<II", data, 12)
    if not (0 < W <= 8192 and 0 < H <= 8192):
        raise ValueError(f"非法尺寸 {W}x{H}")

    # header 里的 u32[2] 曾被当成块数，实测并不可靠（有的写 8 实际 7 块），
    # 以文件里真实的 PNG 起点为准。
    starts = []
    pos = 0
    while True:
        i = data.find(PNG_MAGIC, pos)
        if i < 0:
            break
        starts.append(i)
        pos = i + 8
    if not starts:
        raise ValueError("没有内嵌 PNG")

    canvas = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    for k, a in enumerate(starts):
        if a < 28:
            raise ValueError(f"块 {k} 缺元数据")
        x, y, w, h, plen = struct.unpack_from("<5I", data, a - 28)
        e = data.find(b"IEND", a)
        e = e + 8 if e >= 0 else a + plen
        blob = data[a:e]
        im = Image.open(io.BytesIO(blob)).convert("RGBA")
        w, h = im.size          # 以 PNG 实际尺寸为准
        if x < 0 or y < 0 or x + w > W or y + h > H:
            raise ValueError(f"块 {k} 越界 {(x, y, w, h)} vs {W}x{H}")
        canvas.alpha_composite(im, (x, y))
    out = io.BytesIO()
    canvas.save(out, format="PNG")
    return out.getvalue()


def main():
    DST.mkdir(parents=True, exist_ok=True)
    mapping, bad = {}, []
    files = list(SRC.rglob("*.png"))
    print(f"扫描 {len(files)} 个 PNG")
    n = 0
    for p in files:
        try:
            head = p.open("rb").read(4)
            if head != MAGIC:
                continue
            rel = p.relative_to(SRC).as_posix()
            dst = DST / rel
            if dst.exists():          # 断点续转
                mapping[rel] = "dpng_fixed/" + rel
                n += 1
                continue
            png = convert(p.read_bytes())
            if png is None:
                continue
            dst.parent.mkdir(parents=True, exist_ok=True)
            dst.write_bytes(png)
            mapping[rel] = "dpng_fixed/" + rel
            n += 1
            if n % 300 == 0:
                print(f"  已转 {n}", flush=True)
        except Exception as e:
            bad.append((p.relative_to(SRC).as_posix(), str(e)[:100]))
    # 映射以磁盘上实际存在的文件为准，超时中断也不会丢
    mapping = {"dpng_fixed/" + q.relative_to(DST).as_posix():
               "dpng_fixed/" + q.relative_to(DST).as_posix()
               for q in DST.rglob("*.png")}
    mapping = {k[len("dpng_fixed/"):]: v for k, v in mapping.items()}
    MAP.write_text(json.dumps(mapping, ensure_ascii=False), encoding="utf-8")
    print(f"转换成功 {n} 个 -> {DST}")
    print(f"失败 {len(bad)} 个 -> dpng_bad.json")
    (ROOT / "dpng_bad.json").write_text(
        json.dumps(bad, ensure_ascii=False, indent=1), encoding="utf-8")
    for r, e in bad[:5]:
        print("  ", r, e)
    return 0


if __name__ == "__main__":
    sys.exit(main())
