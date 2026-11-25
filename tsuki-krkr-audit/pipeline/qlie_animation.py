"""ABData13 / ABLayer18 reader, adapted from CrySirror's native-record reader.

SPDX-License-Identifier: MPL-2.0
This Source Code Form is subject to the terms of the Mozilla Public License,
v. 2.0. See licenses/CrySirror-MPL-2.0.txt.
Upstream: xmoezzz/CrySirror, commit 8ad2b021eb781beeae0721e7b6af035a3ae9d7f7,
crates/crysirror-qlie/src/adapter/animation.rs and animation/compact.rs.
Python adaptation for this project; unsupported record versions fail explicitly.
"""
import struct
from qlie_abdata import read_first_abdata


def compact_key(b):
    if len(b) != 162:
        raise ValueError("ABLayer18 key must be 162 bytes")
    short = lambda at: struct.unpack_from("<h", b, at)[0]
    wide = lambda at: struct.unpack_from("<i", b, at)[0]
    def native(v):
        if 32700 <= v <= 32715: return v - 32700 + 0x10000000
        if 32720 <= v <= 32735: return v - 32720 + 0x10000100
        return v
    def image(v):
        return v - 200 + 0x10000000 if 200 <= v < 216 else v
    def alpha(v):
        if 256 <= v <= 271: return v - 256 + 0x10000000
        if 276 <= v <= 291: return v - 276 + 0x10000100
        return v
    def color(v):
        if 0x1000000 <= v <= 0x100000f: return v - 0x1000000 + 0x10000000
        if 16777236 <= v <= 16777251: return v - 16777236 + 0x10000100
        return v
    v = [0] * 115
    v[0] = wide(0)
    for dst, src in [(1,4),(2,5),(3,145),(4,148),(5,146),(6,149),(7,62),(8,63),
                     (11,60),(12,61),(18,45),(19,46),(30,161),(31,48),(32,49),
                     (43,76),(44,147),(45,51),(46,59),(51,58),(52,52),(15,47),(16,50)]:
        v[dst] = b[src]
    v[9], v[10] = image(b[6]), image(b[7])
    for dst, src in [(20,8),(21,10),(22,12),(23,14),(24,64),(25,66),(26,68),(27,70),
                     (33,24),(34,26),(36,28),(37,30),(38,150),(39,72),(40,74),(41,34),
                     (42,32),(53,137),(54,139),(55,141),(56,143)]:
        v[dst] = native(short(src))
    for dst, src in [(13,16),(14,20),(35,77)]: v[dst] = native(wide(src))
    v[28], v[29] = short(133), short(135)
    v[47], v[48] = color(wide(36)), color(wide(40))
    v[49], v[50] = alpha(short(53)), alpha(short(55))
    for i in range(4):
        src = 81 + 12 * i
        for n in range(4):
            v[57 + 8*i + n] = b[src+n]
            v[61 + 8*i + n] = native(short(src+4+2*n))
        v[89+i] = short(152+2*i)
    v[94:97] = [6,62,3]
    v[103],v[105],v[106] = 50,100,255
    return v


def parse_animation(raw):
    tag, b = read_first_abdata(raw)
    if tag != "abdata13": raise ValueError("Only verified ABData13 is supported")
    at = 0
    def take(n):
        nonlocal at
        if at + n > len(b): raise ValueError("Truncated ABMP animation")
        part=b[at:at+n];at+=n;return part
    def byte():return take(1)[0]
    def word():return int.from_bytes(take(2),'little')
    def integer():return int.from_bytes(take(4),'little')
    def text():return take(word()).decode('cp932')
    def signature():return take(16).rstrip(b'\0').decode('ascii')
    name=text();version=integer()
    if version!=1: raise ValueError("Unsupported ABData revision")
    size=[integer(),integer()];depth=integer();extra=[integer(),integer()];memo=text()
    motions=[]
    for _ in range(byte()):
        if signature()!='abmotion10':raise ValueError("Unsupported motion version")
        motion=dict(name=text(),layers=[])
        for _ in range(byte()):
            layout=signature();track=dict(name=text(),enabled=bool(byte()))
            if layout!='ablayer18':raise ValueError("Unsupported layer version: "+layout)
            count=byte();track['channel']=byte();track['frames']=[]
            for _ in range(count):
                key=compact_key(take(162))
                if key[0]<0 or (track['frames'] and key[0]<track['frames'][-1][0]):raise ValueError('Invalid key times')
                # V18 migration: compact flags and nested motion selectors.
                if key[1] in (3,4,7,13,18,19):key[97],key[10]=key[10],0
                old=key[94];key[94]=(3 if old&1 else 0)|(4 if old&2 else 0)|(8 if old&4 else 0)
                if key[1] in (20,21):key[103]=50
                track['frames'].append(key)
            # Original V18->V25 migration (5B4518) carries generator fields
            # into every following key of the same track, including sentinels.
            generator=False
            for key in track['frames']:
                kind=key[1]
                if kind in (20,21) or generator:
                    for dst,src in zip(range(107,115),[20,21,22,51,24,25,26,27]):key[dst]=key[src]
                    key[104:107]=[key[18],key[19],0xf0 if key[94]&8 else (0x0f if key[94]&4 else 0)]
                    key[18:28]=[0]*10;key[51]=0;generator=generator or kind in (20,21)
                else:key[104:107]=[0,100,255]
            motion['layers'].append(track)
        motion['duration_ms']=max((t['frames'][-1][0] for t in motion['layers'] if t['frames']),default=0)
        motions.append(motion)
    if at!=len(b):raise ValueError(f'Animation trailing data: {len(b)-at}')
    return dict(name=name,size=size,depth=depth,extra=extra,memo=memo,motions=motions)
