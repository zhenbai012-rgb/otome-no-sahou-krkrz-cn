"""R022-S03 host load/save alpha check (auxiliary, not the blend oracle).

The real 2017 KAG host loads the CPU node and both backgrounds produced by the
S03 GPU harness, saves them again as BMP32, and the script compares all four
channels.  This proves the host load/save path does not overwrite alpha (the
old dfOpaque capture bug).  The final CPU blend oracle is the production core
kernel in r022s03_cpu_kernel_oracle.cpp, selected by the real Layer path
(dfAlpha destination -> bmAlphaOnAlpha -> TVPAlphaBlend_d); it is not
reimplemented here.
"""
import struct
import sys
from pathlib import Path

AUDIT = Path(r'D:/Projects/tsuki-otome/tsuki-krkr-audit')
sys.path.insert(0, str(AUDIT / 'r019-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'r018-work' / 'pipeline'))
sys.path.insert(0, str(AUDIT / 'pipeline'))
import r019_host as H19  # noqa: E402

CASE = 'r022s03-loadcheck'
OUT = Path(r'D:/Projects/tsuki-otome/.local/r022s03')

FIXTURE = r'''
kag.visible=false;
System.exceptionHandler=function(e){global.Debug.message("R022S03_FAIL "+(typeof e=="String"?e:e.message));global.System.exit();return true;};
global.AB=%[dir:global.System.exePath+"r022s03/"];
global.AB.emit=function(k,v){global.Debug.message("R022S03RESULT "+k+"="+v);};
try{
 function load(name){var l=new global.Layer(global.kag,global.kag.fore.base);l.face=global.dfAlpha;l.loadImages(global.AB.dir+name);return l;}
 var node=load("node.bmp");
 global.AB.emit("NODE",node.imageWidth+"x"+node.imageHeight);
 node.saveLayerImage(global.AB.dir+"node_loaded.bmp","bmp32");
 var b1=load("bg1.bmp");
 global.AB.emit("BG1",b1.imageWidth+"x"+b1.imageHeight);
 b1.saveLayerImage(global.AB.dir+"bg1_loaded.bmp","bmp32");
 var b2=load("bg2.bmp");
 global.AB.emit("BG2",b2.imageWidth+"x"+b2.imageHeight);
 b2.saveLayerImage(global.AB.dir+"bg2_loaded.bmp","bmp32");
 global.AB.emit("DONE",1);
}catch(e){global.AB.emit("FAIL",(typeof e=="String"?e:e.message));}
global.System.exit();
'''


def bmp_topdown(path: Path):
    d = path.read_bytes()
    if d[:2] != b'BM':
        raise SystemExit('not bmp: ' + str(path))
    off = struct.unpack_from('<I', d, 10)[0]
    w, h = struct.unpack_from('<ii', d, 18)
    bpp = struct.unpack_from('<H', d, 28)[0]
    if bpp != 32:
        raise SystemExit('not bmp32: ' + str(path))
    td = h < 0
    h = abs(h)
    stride = w * 4
    out = bytearray(stride * h)
    for y in range(h):
        src = off + (y if td else h - 1 - y) * stride
        out[y * stride:(y + 1) * stride] = d[src:src + stride]
    return w, h, bytes(out)


def diff(a: bytes, b: bytes, w: int):
    ds = [i for i in range(min(len(a), len(b))) if a[i] != b[i]]
    if not ds:
        return dict(equal=len(a) == len(b), diff_bytes=0)
    i = ds[0]
    px = i // 4
    return dict(equal=False, diff_bytes=len(ds), first_byte=i,
                first_pixel=[px % w, px // w],
                input=list(a[px * 4:px * 4 + 4]), loaded=list(b[px * 4:px * 4 + 4]))


def main():
    inputs = {}
    for name in ('node', 'bg1', 'bg2'):
        inputs[name] = OUT / f'{name}.bmp'
        if not inputs[name].is_file():
            raise SystemExit('run the GPU harness first: missing ' + str(inputs[name]))
    meta = H19.prepare(CASE, FIXTURE)
    case_dir = AUDIT / 'r019-work' / 'run' / CASE
    cap = case_dir / 'r022s03'
    if cap.exists():
        import shutil
        shutil.rmtree(cap)
    cap.mkdir(parents=True)
    for name in ('node', 'bg1', 'bg2'):
        (cap / f'{name}.bmp').write_bytes(inputs[name].read_bytes())
    code, log, result = H19.run(CASE, timeout=120)
    (OUT / 'layer-load-check.log').write_text(log, encoding='utf-8')
    lines = [l.split('R022S03RESULT ', 1)[1] for l in log.splitlines() if 'R022S03RESULT' in l]
    (OUT / 'layer-load-check-lines.txt').write_text('\n'.join(lines), encoding='utf-8')
    print('exit', code, 'case', meta['case_dir'])
    for line in lines:
        print(line)

    check = {}
    for name in ('node', 'bg1', 'bg2'):
        w0, h0, raw0 = bmp_topdown(inputs[name])
        w1, h1, raw1 = bmp_topdown(cap / f'{name}_loaded.bmp')
        check[name] = dict(input=[w0, h0], loaded=[w1, h1], **diff(raw0, raw1, w0))

    import json
    (OUT / 'layer-load-check.json').write_text(json.dumps(check, ensure_ascii=False, indent=1), encoding='utf-8')
    print(json.dumps(check, ensure_ascii=False, indent=1))


if __name__ == '__main__':
    main()