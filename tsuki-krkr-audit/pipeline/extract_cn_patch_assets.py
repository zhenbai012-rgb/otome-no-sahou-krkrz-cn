"""Extract the selected PC Chinese EXE's complete verified overlay, read-only.

Uses the already audited local MoleBox decoder (the same one used to export
Chinese scenarios); unlike that text-only export, preserves image/ABMP data too.
"""
import hashlib
import importlib.util
import json
from pathlib import Path, PureWindowsPath
import struct
import zlib

ROOT = Path(__file__).resolve().parents[1]
SOURCE = Path(r"D:\Game\近月少女的礼仪\近月少女的礼仪\近月少女的礼仪_v1.0.exe")
EXPECTED_SHA256 = "13da1ecfa8dc5deec4e7407f92c5d7de3857e2b69021f284830acfa173261393"
DEST = ROOT / "extracted_cn"
DECODER = ROOT.parent / "dialogue_extract/molebox_static.py"


def extract():
    spec = importlib.util.spec_from_file_location("molebox_decoder", DECODER)
    decoder = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(decoder)
    raw = SOURCE.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    if digest != EXPECTED_SHA256:
        raise ValueError("PC Chinese executable changed; verify the new baseline first")
    assert raw[-4:] == bytes.fromhex("bebafeca")
    total, start, names_length, count = struct.unpack_from("<IIII", raw, len(raw) - 40)
    assert start + total == len(raw) - 56 and names_length + count * 16 <= total
    loader, info = decoder.decode_loader(raw)
    key = loader[0x52:0x61]
    index = decoder.newdes(raw[start:start + total], key)
    assert hashlib.md5(index).digest() == raw[-20:-4]
    records = []
    for i in range(count):
        name_offset, offset, size, flags = struct.unpack_from("<IIII", index, names_length + i * 16)
        end = index.find(b"\0", name_offset, names_length)
        assert 0 <= name_offset < end < names_length
        name = index[name_offset:end].decode("cp932", errors="strict")
        rel = PureWindowsPath(name)
        assert not rel.is_absolute() and not rel.drive and ".." not in rel.parts
        assert 0 <= offset <= start and size <= 50_000_000
        records.append(dict(entry=rel.as_posix(), offset=offset, bytes=size, flags=flags))
    offsets = sorted({r["offset"] for r in records} | {start})
    limits = dict(zip(offsets[:-1], offsets[1:]))
    DEST.mkdir(exist_ok=True)
    seen = set()
    for record in records:
        assert record["entry"].lower() not in seen
        seen.add(record["entry"].lower())
        size = record["bytes"]
        data = b""
        if size:
            offset = record["offset"]
            blocks = (size + 65535) // 65536
            assert offset >= 4 * blocks and offset in limits
            lengths = struct.unpack_from("<" + "I" * blocks, raw, offset - 4 * blocks)
            cursor, remaining, parts = offset, size, []
            for value in lengths:
                length = value & 0x7fffffff
                assert 0 < length <= limits[offset] - cursor
                block = raw[cursor:cursor + length]
                cursor += length
                encryption = record["flags"] & 0x30
                if encryption == 0x30:
                    block = decoder.newdes(block, key)
                elif encryption:
                    raise ValueError("Unsupported encryption flags")
                expected = min(remaining, 65536)
                if value & 0x80000000:
                    block = block[:expected]
                else:
                    inflater = zlib.decompressobj()
                    block = inflater.decompress(block, expected + 1)
                    assert inflater.eof and len(block) == expected
                assert len(block) == expected
                parts.append(block)
                remaining -= expected
            data = b"".join(parts)
            assert len(data) == size
        target = DEST / record["entry"]
        assert target.resolve().is_relative_to(DEST.resolve())
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
        record["sha256"] = hashlib.sha256(data).hexdigest()
    report = dict(source=str(SOURCE), source_sha256=digest,
                  decoder=str(DECODER), decoder_sha256=hashlib.sha256(DECODER.read_bytes()).hexdigest(),
                  index_md5_verified=True, block_lengths_and_zlib_verified=True,
                  entries=len(records), files=records)
    (ROOT / "build/cn-patch-assets.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8", newline="\n")
    print(json.dumps({k: v for k, v in report.items() if k != "files"}, ensure_ascii=False))


if __name__ == "__main__":
    extract()
