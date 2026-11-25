"""Preserve ABMP animation data instead of treating a .b as a bag of PNGs.

1PC decompression is based on GARbro ArcFormats/Qlie/ArcQLIE.cs, MIT license:
Copyright (C) 2015-2017 by morkt.
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.

Reference: https://github.com/morkt/GARbro/blob/master/ArcFormats/Qlie/ArcQLIE.cs
ABMP index: https://github.com/morkt/GARbro/blob/master/ArcFormats/Qlie/ArcABMP.cs
Layer/keyframe field meanings are deliberately NOT guessed by this module.
"""
import struct


def decompress_1pc(data, max_bytes=64 * 1024 * 1024):
    if not data.startswith(b"1PC\xff"):
        return data
    if len(data) < 12:
        raise ValueError("Truncated 1PC header")
    expected = struct.unpack_from("<I", data, 8)[0]
    if expected > max_bytes:
        raise ValueError("1PC output exceeds limit")
    source, out = 12, bytearray()

    def take(length):
        nonlocal source
        if source + length > len(data):
            raise ValueError("Truncated 1PC stream")
        chunk = data[source:source + length]
        source += length
        return chunk

    while source < len(data):
        left, right, i = list(range(256)), [0] * 256, 0
        while i < 256:
            count = take(1)[0]
            if count > 127:
                i += count - 127
                count = 0
            if i > 255:
                break
            if i + count + 1 > 256:
                raise ValueError("Invalid 1PC dictionary")
            for _ in range(count + 1):
                left[i] = take(1)[0]
                if left[i] != i:
                    right[i] = take(1)[0]
                i += 1
        short = data[4] & 1
        count = int.from_bytes(take(2 if short else 4), "little")
        stack, steps = [], 0
        while count or stack:
            if stack:
                value = stack.pop()
            else:
                value = take(1)[0]
                count -= 1
            steps += 1
            if steps > 2 * max_bytes or len(stack) > 256:
                raise ValueError("Cyclic/oversized 1PC dictionary")
            if left[value] == value:
                out.append(value)
                if len(out) > expected:
                    raise ValueError("1PC output length mismatch")
            else:
                stack.extend((right[value], left[value]))
    if len(out) != expected:
        raise ValueError("1PC output length mismatch")
    return bytes(out)


def read_first_abdata(raw):
    """Read the metadata section before image/sound sections, retaining its tag."""
    if raw[:6] not in (b"abmp10", b"abmp11", b"abmp12"):
        raise ValueError("Unsupported ABMP header")
    if len(raw) < 36 or not raw[16:32].startswith(b"abdata"):
        raise ValueError("No leading ABMP animation-data section")
    length = struct.unpack_from("<I", raw, 32)[0]
    if 36 + length > len(raw):
        raise ValueError("Truncated ABMP animation-data section")
    tag = raw[16:32].rstrip(b"\0").decode("ascii")
    packed = raw[36:36 + length]
    return tag, decompress_1pc(packed)


def read_image_members13(raw,with_end=False):
    """Read abimage10/abimgdat13 or 14, retaining native attributes.

    Structure follows GARbro ArcABMP.cs (MIT, attribution above). Unknown
    versions fail rather than identifying image slots by a PNG byte search.
    """
    read_first_abdata(raw)
    at = 36 + struct.unpack_from('<I', raw, 32)[0]
    def take(n):
        nonlocal at
        if at+n > len(raw):raise ValueError('Truncated ABMP image index')
        out=raw[at:at+n];at+=n;return out
    def word():return int.from_bytes(take(2),'little')
    if take(16).rstrip(b'\0') != b'abimage10':raise ValueError('Expected abimage10')
    members=[]
    for slot in range(take(1)[0]):
        tag=take(16).rstrip(b'\0')
        if tag not in (b'abimgdat13',b'abimgdat14'):raise ValueError('Expected abimgdat13/14')
        name=take(word()).decode('cp932');identity=take(word()).decode('ascii')
        flags=take(12 if tag==b'abimgdat13' else 76);kind=take(1)[0];size=int.from_bytes(take(4),'little')
        members.append(dict(slot=slot,name=name,identity=identity,flags=flags.hex(),kind=kind,data=take(size)))
    return (members,at) if with_end else members


def read_sound_members10(raw):
    """Read the optional absound10 tail using its original indexed lengths."""
    _,at=read_image_members13(raw,with_end=True)
    if at==len(raw):return []
    def take(n):
        nonlocal at
        if at+n>len(raw):raise ValueError('Truncated ABMP sound index')
        b=raw[at:at+n];at+=n;return b
    def word():return int.from_bytes(take(2),'little')
    if take(16).rstrip(b'\0')!=b'absound10':raise ValueError('Unknown ABMP trailing section')
    members=[]
    for slot in range(take(1)[0]):
        tag=take(16).rstrip(b'\0')
        if tag not in (b'absnddat10',b'absnddat11'):raise ValueError('Unsupported ABMP sound record')
        name=take(word()).decode('cp932')
        if tag!=b'absnddat10':take(word())
        kind=take(1)[0];size=int.from_bytes(take(4),'little')
        members.append(dict(slot=slot,name=name,kind=kind,data=take(size)))
    if at!=len(raw):raise ValueError('Unexpected data after ABMP sound index')
    return members
