"""Fix BMP wire lengths in the pinned Android core, independent of ABI packing."""
from pathlib import Path

CORE = Path('D:/Dev/TsukiAndroid/krkrz_dev/src/core/common/visual')


def patch():
    path = CORE / 'GraphicsLoaderIntf.cpp'
    text = path.read_text(encoding='utf-8')
    if '// Tsuki BMP wire header sizes' not in text:
        start = text.index('void TVPSaveAsBMP(')
        end = text.index('void TVPLoadHeaderBMP(', start)
        part = text[start:end]
        assert part.count('sizeof(TVP_WIN_BITMAPFILEHEADER)') == 2
        assert part.count('sizeof(TVP_WIN_BITMAPINFOHEADER)') == 3
        part = part.replace('sizeof(TVP_WIN_BITMAPFILEHEADER)', '14u')
        part = part.replace('sizeof(TVP_WIN_BITMAPINFOHEADER)', '40u')
        part = part.replace('// prepare header',
                            '// Tsuki BMP wire header sizes: serialized fields are 14 + 40 bytes.\n'
                            '\t\t// sizeof(FILEHEADER) is 16 on Android because of ABI padding.\n'
                            '\t\t// prepare header')
        text = text[:start] + part + text[end:]
    if '// Tsuki legacy Android thumbnail' not in text:
        start = text.index('void TVPLoadBMP(')
        end = text.index('// BMP saving handler', start)
        part = text[start:end]
        anchor = '\t// load palette'
        assert part.count(anchor) == 1
        part = part.replace(anchor, '''// Tsuki legacy Android thumbnail: 0.1.11 wrote two phantom header bytes.
    // Accept only our exact 160x90/24-bit uncompressed sidecar signature.
    // Keep its original pixels; do not replace it with the current scene.
    if(bi.biSize == 40 && bi.biWidth == 160 && bi.biHeight == 90 &&
       bi.biPlanes == 1 && bi.biBitCount == 24 && bi.biCompression == BI_RGB &&
       bi.biClrUsed == 0 && bf.bfReserved1 == 0 && bf.bfReserved2 == 0 &&
       bf.bfOffBits == 56 && bf.bfSize == 43256 &&
       src->GetSize() - firstpos == 43254)
        bf.bfOffBits = 54;

''' + anchor)
        text = text[:start] + part + text[end:]
    path.write_text(text, encoding='utf-8', newline='\n')


if __name__ == '__main__':
    patch()
