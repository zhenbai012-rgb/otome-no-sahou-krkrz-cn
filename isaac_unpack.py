"""Isaac .a archive extractor (Repentance / Afterbirth+ / Rebirth).

Supports all four compression modes used by The Binding of Isaac:
  mode 0 (Bogocrypt1)  - Rebirth-era archives (graphics.a, sfx.a, music.a ...)
  mode 1 (LZW)         - config.a / animations.a
  mode 2 (MiniZ)       - afterbirth.a / afterbirthp.a / repentance.a
  mode 5 (Bogocrypt2)  - reserved

File names are recovered by hashing every path in filelist.txt with the
two 32-bit name hashes the game uses (djb2 + FNV-ish), so entries that the
official extractor cannot name are still matched when possible.

Usage:
    python isaac_unpack.py list   <archive.a>
    python isac_unpack.py extract <archive.a> <outdir> [name-filter ...]
"""

import argparse
import os
import struct
import sys
import zlib

M32 = 0xFFFFFFFF
M64 = 0xFFFFFFFFFFFFFFFF


# --------------------------------------------------------------------------
# ISAAC (Jenkins) stream cipher, matching Gibbed.Rebirth's implementation
# --------------------------------------------------------------------------
class ISAAC:
    def __init__(self, seed_ints):
        self.state = [0] * 256
        self.results = [0] * 256
        for i, v in enumerate(seed_ints[:256]):
            self.results[i] = v & M32
        self.index = 0
        self.a = self.b = self.c = 0
        self._initialize(True)

    @staticmethod
    def _mix(v):
        a, b, c, d, e, f, g, h = v
        a = (a ^ ((b << 11) & M32)) & M32; d = (d + a) & M32
        b = (b + c) & M32;                 b = (b ^ (c >> 2)) & M32
        e = (e + b) & M32;                 c = (c + d) & M32
        c = (c ^ ((d << 8) & M32)) & M32;  f = (f + c) & M32
        d = (d + e) & M32;                 d = (d ^ (e >> 16)) & M32
        g = (g + d) & M32;                 e = (e + f) & M32
        e = (e ^ ((f << 10) & M32)) & M32; h = (h + e) & M32
        f = (f + g) & M32;                 f = (f ^ (g >> 4)) & M32
        a = (a + f) & M32;                 g = (g + h) & M32
        g = (g ^ ((h << 8) & M32)) & M32;  b = (b + g) & M32
        h = (h + a) & M32;                 h = (h ^ (a >> 9)) & M32
        c = (c + h) & M32;                 a = (a + b) & M32
        return [a, b, c, d, e, f, g, h]

    def _initialize(self, flag):
        v = [0x9E3779B9] * 8
        for _ in range(4):
            v = self._mix(v)
        for i in range(0, 256, 8):
            if flag:
                for k in range(8):
                    v[k] = (v[k] + self.results[i + k]) & M32
            v = self._mix(v)
            for k in range(8):
                self.state[i + k] = v[k]
        if flag:
            for i in range(0, 256, 8):
                for k in range(8):
                    v[k] = (v[k] + self.state[i + k]) & M32
                v = self._mix(v)
                for k in range(8):
                    self.state[i + k] = v[k]
        self._generate()

    def _generate(self):
        st, res = self.state, self.results
        a, b, c = self.a, self.b, self.c
        c = (c + 1) & M32
        b = (b + c) & M32
        for i in range(256):
            x = st[i]
            m = i & 3
            if m == 0:
                a = (a ^ ((a << 13) & M32)) & M32
            elif m == 1:
                a = (a ^ (a >> 6)) & M32
            elif m == 2:
                a = (a ^ ((a << 2) & M32)) & M32
            else:
                a = (a ^ (a >> 16)) & M32
            a = (a + st[(i + 128) & 0xFF]) & M32
            y = (st[(x >> 2) & 0xFF] + a + b) & M32
            st[i] = y
            b = (st[(y >> 10) & 0xFF] + x) & M32
            res[i] = b
        self.a, self.b, self.c = a, b, c

    def value(self):
        idx = self.index
        result = self.results[idx]
        idx += 1
        if idx >= 256:
            self._generate()
            self.index = 0
        else:
            self.index = idx
        return result


def isaac_from_seed(hash_b):
    seed = hash_b & M32
    seed = (((seed << 32) & M64) |
            ((seed ^ (((seed ^ ((seed << 15) & M64)) << 8) & M64) ^ (seed >> 9)) & M32))
    data = []
    for _ in range(256):
        part = ((seed >> 27) ^ (seed >> 45)) & M32
        shift = (seed >> 59) & 0x1F
        data.append(((part >> shift) | ((part << ((-shift) & 31)) & M32)) & M32)
        seed = (seed * 6364136223846793005 + 127) & M64
    return ISAAC(data)


# --------------------------------------------------------------------------
# Bogocrypt1 (Rebirth-era XOR/shuffle cipher)
# --------------------------------------------------------------------------
def bogocrypt1(buf, key):
    """Decrypt one block; returns (data, key_after_block)."""
    b = bytearray(buf)
    for i in range(len(b) // 4):
        o = i * 4
        b[o] ^= key & 0xFF
        b[o + 1] ^= (key >> 8) & 0xFF
        b[o + 2] ^= (key >> 16) & 0xFF
        b[o + 3] ^= (key >> 24) & 0xFF
        m = key & 15
        if m == 2:
            b[o], b[o + 3] = b[o + 3], b[o]
            b[o + 1], b[o + 2] = b[o + 2], b[o + 1]
        elif m == 9:
            b[o], b[o + 1] = b[o + 1], b[o]
            b[o + 2], b[o + 3] = b[o + 3], b[o + 2]
        elif m == 13:
            b[o], b[o + 2] = b[o + 2], b[o]
            b[o + 1], b[o + 3] = b[o + 3], b[o + 1]
        s = (key ^ ((key << 8) & M32)) & M32
        key = (key ^ (s >> 9) ^ ((key << 8) & M32) ^
               ((((s >> 9) ^ key ^ ((key << 8) & M32)) << 23) & M32)) & M32
    return bytes(b), key


# --------------------------------------------------------------------------
# LZW (config.a / animations.a)
# --------------------------------------------------------------------------
def lzw_decompress(data, expected, max_bits=15):
    out = bytearray()
    dict_size = 256
    table = [bytes([i]) for i in range(256)] + [b"", b""]
    bitpos = 0
    total_bits = len(data) * 8
    prev = None
    nbits = 9

    def read_code(n):
        nonlocal bitpos
        if bitpos + n > total_bits:
            return None
        val = 0
        for _ in range(n):
            byte = data[bitpos >> 3]
            bit = (byte >> (bitpos & 7)) & 1
            val |= bit << _
            bitpos += 1
        return val

    while len(out) < expected:
        code = read_code(nbits)
        if code is None:
            break
        if code == 256:
            table = [bytes([i]) for i in range(256)] + [b"", b""]
            dict_size = 258
            nbits = 9
            prev = None
            continue
        if code == 257:
            break
        if prev is None:
            entry = table[code]
        elif code < dict_size:
            entry = table[code]
            table.append(prev + entry[:1])
            dict_size += 1
        else:
            entry = prev + prev[:1]
            table.append(entry)
            dict_size += 1
        out += entry
        prev = entry
        if dict_size + 1 >= (1 << nbits) and nbits < max_bits:
            nbits += 1
    return bytes(out[:expected])


# --------------------------------------------------------------------------
# Archive reader
# --------------------------------------------------------------------------
class Entry:
    __slots__ = ("hash_a", "hash_b", "offset", "length", "checksum")

    def __init__(self, hash_a, hash_b, offset, length, checksum):
        self.hash_a = hash_a
        self.hash_b = hash_b
        self.offset = offset
        self.length = length
        self.checksum = checksum

    @property
    def name_hash(self):
        return self.hash_a | (self.hash_b << 32)


class Archive:
    def __init__(self, path):
        self.path = path
        with open(path, "rb") as f:
            self.data = f.read()
        if self.data[:7] != b"ARCH000":
            raise ValueError("not an ARCH000 archive: %s" % path)
        self.mode = self.data[7]
        index_offset = struct.unpack_from("<I", self.data, 8)[0]
        count = struct.unpack_from("<H", self.data, 12)[0]
        self.entries = []
        for i in range(count):
            a, b, off, ln, ck = struct.unpack_from("<IIIII", self.data, index_offset + i * 20)
            self.entries.append(Entry(a, b, off, ln, ck))

    # -- decompression ----------------------------------------------------
    def read_entry(self, entry):
        if self.mode == 0:
            return self._read_bogocrypt1(entry)
        if self.mode == 1:
            return self._read_lzw(entry)
        if self.mode == 2:
            return self._read_miniz(entry)
        if self.mode == 5:
            return self._read_bogocrypt2(entry)
        raise NotImplementedError("unknown compression mode %d" % self.mode)

    def _read_bogocrypt1(self, entry):
        key = ((entry.hash_b ^ 0xF9524287) | 1) & M32
        out = bytearray()
        pos = entry.offset
        remaining = entry.length
        block = 1024
        while remaining > 0:
            block_length = min(block, (remaining + 3) & ~3)
            actual = min(block, remaining)
            chunk = bytearray(self.data[pos:pos + block_length])
            chunk += b"\0" * (block_length - len(chunk))
            dec, key = bogocrypt1(chunk, key)
            out += dec[:actual]
            pos += block_length
            remaining -= block_length
        return bytes(out[:entry.length])

    def _read_lzw(self, entry):
        raw = self.data[entry.offset:entry.offset + entry.length]
        return lzw_decompress(raw, entry.length)

    def _read_miniz(self, entry):
        out = bytearray()
        pos = entry.offset
        is_compressed = True
        isaac = None
        while True:
            flags = struct.unpack_from("<I", self.data, pos)[0]
            block_length = flags & 0x7FFFFFFF
            is_last = (flags & 0x80000000) != 0
            block = bytearray(self.data[pos + 4:pos + 4 + block_length])
            pos += 4 + block_length

            if (not is_compressed) or ((not is_last) and block_length == 1024):
                is_compressed = False
                if isaac is None:
                    isaac = isaac_from_seed(entry.hash_b)
                seed = 0
                for o in range(block_length):
                    if (o & 3) != 0:
                        seed >>= 8
                    else:
                        seed = isaac.value()
                    block[o] ^= seed & 0xFF
                out += block
            else:
                out += zlib.decompressobj(-15).decompress(bytes(block))
            if is_last:
                break
        return bytes(out[:entry.length])

    def _read_bogocrypt2(self, entry):
        raise NotImplementedError("Bogocrypt2 archives are not used by this game version")


# --------------------------------------------------------------------------
# Name hashing (matches the game's two 32-bit hashes)
# --------------------------------------------------------------------------
def hash_a(path):
    h = 5381
    for ch in path:
        h = (h * 33 + ord(ch)) & M32
    return h


def hash_b(path):
    h = 0x5BB2220E
    for ch in path:
        h = ((h ^ ord(ch)) * 0x1000193) & M32
    return h


def normalize(path):
    return path.replace("\\", "/").lower()


def load_names(filelist):
    names = {}
    if not os.path.isfile(filelist):
        return names
    with open(filelist, "r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            p = line.strip()
            if not p:
                continue
            p = normalize(p)
            names[hash_a(p)] = p
            names[hash_b(p)] = p
    return names


def detect_extension(data):
    if data[:8] == b"\x89PNG\r\n\x1a\n":
        return ".png"
    if data[:3] == b"BMF":
        return ".bmf"
    if data[:4] == b"OggS":
        if b"theora" in data[:0x60]:
            return ".ogv"
        return ".ogg"
    if data[:4] == b"RIFF" and data[8:12] == b"WAVE":
        return ".wav"
    if data[:4] == b"PK\x03\x04":
        return ".zip"
    if data[:5] == b"<?xml" or data[:1] == b"<":
        return ".xml"
    if data[:4] == b"\x1bLua" or data[:4] == b"\x1bLua":
        return ".lua"
    return ".bin"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("command", choices=["list", "extract"])
    ap.add_argument("archive")
    ap.add_argument("outdir", nargs="?")
    ap.add_argument("filters", nargs="*")
    ap.add_argument("--filelist", default=None)
    args = ap.parse_args()

    arch = Archive(args.archive)
    names = load_names(args.filelist) if args.filelist else {}

    if args.command == "list":
        for i, e in enumerate(arch.entries):
            name = names.get(e.hash_a) or names.get(e.hash_b) or ""
            print("%4d  %08x%08x  %8d  %s" % (i, e.hash_a, e.hash_b, e.length, name))
        return

    os.makedirs(args.outdir, exist_ok=True)
    filters = [f.lower() for f in args.filters]
    written = 0
    for i, e in enumerate(arch.entries):
        name = names.get(e.hash_a) or names.get(e.hash_b)
        if filters:
            if not name or not any(f in name for f in filters):
                continue
        data = arch.read_entry(e)
        if name:
            rel = name
        else:
            rel = os.path.join("_unnamed", "%08x%08x%s" % (e.hash_a, e.hash_b, detect_extension(data)))
        rel = rel.replace("/", os.sep)
        dest = os.path.join(args.outdir, rel)
        os.makedirs(os.path.dirname(dest) or args.outdir, exist_ok=True)
        with open(dest, "wb") as f:
            f.write(data)
        written += 1
        print("wrote", rel, len(data))
    print("done, %d file(s)" % written)


if __name__ == "__main__":
    main()
