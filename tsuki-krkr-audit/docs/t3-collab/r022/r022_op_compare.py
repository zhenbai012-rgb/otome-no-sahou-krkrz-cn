import struct, pathlib, sys

base = pathlib.Path(r'D:/Projects/tsuki-otome/.local/r022-oracle')
cap = base / 'cap'
gpu = base / 'gpu'
W, H = 200, 160

def load_bmp(path):
    b = path.read_bytes()
    off = struct.unpack_from('<I', b, 10)[0]
    w, h = struct.unpack_from('<ii', b, 18)
    bpp = struct.unpack_from('<H', b, 28)[0]
    assert bpp == 32 and w == W and abs(h) == H, (path, w, h, bpp)
    topdown = h < 0
    stride = w * 4
    rows = []
    for y in range(H):
        src = off + (y if topdown else (H - 1 - y)) * stride
        rows.append(b[src:src + stride])
    return b''.join(rows)  # BGRA top-down

names = ['c1_copy', 'c2_alpha255', 'c3_alpha128', 'c4_affine', 'c5_add', 'c6_mul', 'c7_screen']
for name in names:
    cpu = load_bmp(cap / (name + '.bmp'))
    gp = (gpu / (name + '.rgba')).read_bytes()
    assert len(gp) == W * H * 4, (name, len(gp))
    diffs = 0
    maxd = 0
    first = None
    bbox = [W, H, -1, -1]
    for i in range(W * H):
        cb, cg_, cr = cpu[i*4], cpu[i*4+1], cpu[i*4+2]
        gb, gg, gr = gp[i*4], gp[i*4+1], gp[i*4+2]  # surface stores TVP BGRA in GL RGBA lanes
        # CPU is BGRA, GPU raw is RGBA; compare in RGB space
        cd = max(abs(cb - gb), abs(cg_ - gg), abs(cr - gr))
        if cd:
            diffs += 1
            if cd > maxd:
                maxd = cd
            x, y = i % W, i // W
            if first is None:
                first = (x, y, [cr, cg_, cb], [gr, gg, gb])
            bbox[0] = min(bbox[0], x); bbox[1] = min(bbox[1], y)
            bbox[2] = max(bbox[2], x); bbox[3] = max(bbox[3], y)
    print(f'{name}: diff_pixels={diffs} max={maxd} first={first} bbox={bbox if diffs else None}')
