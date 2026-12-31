"""Read only Generated_EncounterJournal.lua from the active Reborn client cache."""
import json
import mmap
from pathlib import Path
import struct
import zlib

NAME = b'interface/sharedxml/clientdatagenerated/generated_encounterjournal.lua'
LIMIT = 32 * 1024 * 1024


def lookup(index):
    # Reborn 84. Each filename is length-prefixed and followed by its file ID.
    if index[:8] != b'CASCIDX4':
        raise ValueError('Unsupported Reborn index. Supply a local journal Lua file.')
    records, links = struct.unpack_from('<II', index, 80)
    start = 92 + records * 88
    end = start + links * 9
    entry = struct.pack('<H', len(NAME)) + NAME
    pos = index.find(entry, end)
    if pos == -1 or index.find(entry, pos + 1) != -1:
        raise ValueError('Expected one journal in active client index')
    file_id = struct.unpack_from('<I', index, pos + len(entry))[0]
    rows = {row for fid, row, _ in struct.iter_unpack('<IIB', index[start:end]) if fid == file_id}
    if len(rows) != 1 or max(rows) >= records:
        raise ValueError('Missing or ambiguous journal record')
    at = 92 + rows.pop() * 88
    raw, packed = struct.unpack_from('<II', index, at)
    return index[at + 40:at + 56], raw, packed


def unpack(data, expected):
    if data[:4] != b'BLTE':
        raise ValueError('Invalid journal data')
    offset = int.from_bytes(data[4:8], 'big')
    if not 12 <= offset <= len(data) or (offset - 12) % 24:
        raise ValueError('Unsupported journal chunk layout')
    output = bytearray()
    for pos in range(12, offset, 24):
        size, length = struct.unpack_from('>II', data, pos)
        chunk = data[offset:offset+size]
        if len(chunk) != size or length > expected - len(output):
            raise ValueError('Invalid journal chunk size')
        if chunk[:1] == b'Z':
            dec = zlib.decompressobj()
            part = dec.decompress(chunk[1:], length + 1)
            if not dec.eof or dec.unused_data:
                raise ValueError('Invalid zlib journal chunk')
        elif chunk[:1] == b'N':
            part = chunk[1:]
        else:
            raise ValueError('Unsupported journal chunk type')
        if len(part) != length:
            raise ValueError('Incomplete journal chunk')
        output.extend(part)
        offset += size
    if offset != len(data) or len(output) != expected:
        raise ValueError('Incomplete journal')
    return bytes(output)


def read(source: Path):
    if source.is_file():
        return source.name, source.read_text('utf-8-sig')
    active = json.loads((source/'active.json').read_text('utf-8-sig'))
    index = source/'generations'/active['generation']/'client.cidx'
    with index.open('rb') as f, mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ) as data:
        key, expected, packed = lookup(data)
    if not (0 < expected < LIMIT and 0 < packed < LIMIT):
        raise ValueError('Unexpected journal size')
    cache = source/'Data/casc/Data/data'
    commits = (cache/'commits.idx').read_bytes()
    for pos in range(0, len(commits) - 99, 100):
        if commits[pos:pos+16] == key:
            number, offset, size = struct.unpack_from('<IQI', commits, pos+16)
            if size != packed + 30:
                continue
            with (cache/f'data.{number:03d}').open('rb') as f:
                f.seek(offset)
                if f.read(16) != key[::-1]:
                    continue
                f.seek(offset+30)
                raw = unpack(f.read(packed), expected)
            return f"Reborn {active['sequence']} ({active['generation'][:12]})", raw.decode('utf-8-sig')
    raise FileNotFoundError('Active journal missing from local cache. Supply a local journal Lua file.')
