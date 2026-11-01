"""Build a Linux i386 harness with the supplied PE image, without modifying it."""

import hashlib
import json
from pathlib import Path
import struct
import subprocess

root = Path(__file__).resolve().parents[1]
source = root / 'analysis/initial/extracted/Hornresp.exe'
data = source.read_bytes()
assert hashlib.sha256(data).hexdigest() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
pe = struct.unpack_from('<I', data, 60)[0]
assert data[pe:pe + 4] == b'PE\0\0'
sections = struct.unpack_from('<H', data, pe + 6)[0]
optional = pe + 24
assert struct.unpack_from('<I', data, optional + 28)[0] == 0x400000
size = struct.unpack_from('<I', data, optional + 56)[0]
image = bytearray(size)
headers = struct.unpack_from('<I', data, optional + 60)[0]
image[:headers] = data[:headers]
table = optional + struct.unpack_from('<H', data, pe + 20)[0]
for i in range(sections):
    _, virtual_size, rva, raw_size, offset = struct.unpack_from('<8sIIII', data, table + i * 40)
    assert rva + max(virtual_size, raw_size) <= size and offset + raw_size <= len(data)
    image[rva:rva + raw_size] = data[offset:offset + raw_size]
out = root / 'analysis/native-oracle'
out.mkdir(exist_ok=True)
# The Windows exception-chain bookkeeping has no Linux TEB. Remove only those
# exact instructions in the selected routines; arithmetic bytes are unchanged.
patches = []
for start, end in [(0x1110ea0, 0x11116a0), (0x1116af0, 0x1116cb0),
                   (0x1117010, 0x11171d0), (0x111b240, 0x111b4a0),
                   (0x11116a0, 0x1112b30), (0x11171d0, 0x1117470),
                   (0x110f950, 0x1110ea0),
                   (0x11169b0, 0x1116af0), (0x1116cb0, 0x1117010),
                   (0x1117470, 0x111b240),
                   (0x1112b30, 0x1114a80),
                   (0x1114a80, 0x11169b0),
                   (0xaee890, 0xaefa66),
                   (0x10b25e0, 0x10b26ab), (0x112c490, 0x112c73b),
                   (0x112b9b0, 0x112bea1),
                   (0x112beb0, 0x112c48a),
                   (0x1121850, 0x1121f01),
                   (0x10b0c00, 0x10b0dc3), (0x10b0dd0, 0x10b0fa0),
                   (0x10b0fa0, 0x10b18ca),
                   (0x10b18d0, 0x10b25de),
                   (0x10d78c0, 0x10d806c),
                   (0x10c6a50, 0x10c6e0d), (0x10c6e10, 0x10c70b4),
                   (0x10c9c40, 0x10ca1e0), (0x10ca1e0, 0x10ca3af),
                   (0x10ca3b0, 0x10cac8c),
                   (0x10f7570, 0x10f7e23), (0x10f7e30, 0x10f8759),
                   (0x10f8760, 0x10f913d), (0x10f58d0, 0x10f5d73),
                   (0x10f67f0, 0x10f7282), (0x10bfcd0, 0x10bffb3),
                   (0x10c0550, 0x10c0833), (0x10f55e0, 0x10f58c3),
                   (0x10ee450, 0x10ee6e1),
                   (0x112af00, 0x112b9ac),
                   (0x1128100, 0x112aef8),
                   (0x112c740, 0x112d0cf),
                   (0x112d0d0, 0x112e990),
                   (0x11846f0, 0x1185202),
                   (0x111c020, 0x111c78b),
                   (0x6ed610, 0x6eda5c),
                   (0x9bd180, 0x9bebaa),
                   (0x6ad620, 0x6adeca), (0x111c790, 0x1121850),
                   (0x1121f10, 0x1124680),
                   (0x1124680, 0x11262b0),
                   (0x10ee6f0, 0x10eece0),
                   (0x10f2cb0, 0x10f2fb4),
                   (0x111b4a0, 0x111b8e5), (0x111b8f0, 0x111c01a),
                   (0x1134280, 0x1134990)]:
    for old, new in [(bytes.fromhex('64a100000000'), bytes.fromhex('31c090909090')),
                     (bytes.fromhex('64892500000000'), b'\x90' * 7),
                     (bytes.fromhex('64890d00000000'), b'\x90' * 7)]:
        cursor = start - 0x400000
        while (cursor := image.find(old, cursor, end - 0x400000)) != -1:
            patches.append({'address': hex(cursor + 0x400000), 'before': old.hex(), 'after': new.hex()})
            image[cursor:cursor + len(old)] = new
            cursor += len(old)
assert len(patches) == 197, patches
(out / 'seh-patches.json').write_text(json.dumps(patches, indent=2) + '\n')
# Stop after propagation arrays are written, before any COM/UI call executes.
stop = 0xaefa66 - 0x400000
before, after = bytes.fromhex('8b4508508b10'), bytes.fromhex('ff25f8124000')
assert image[stop:stop + len(before)] == before
image[stop:stop + len(before)] = after
(out / 'prefix-stop.json').write_text(json.dumps({'address': '0xaefa66', 'before': before.hex(), 'after': after.hex()}, indent=2) + '\n')
(out / 'image.bin').write_bytes(image)
(out / 'layout.ld').write_text('''ENTRY(_start)
PHDRS { code PT_LOAD FLAGS(5); data PT_LOAD FLAGS(6); }
SECTIONS {
 . = 0x20000000; .text : { *(.text.start) *(.text*) } :code
 .rodata : { *(.rodata*) } :code
 . = ALIGN(4096); .data : { *(.data*) } :data
 .bss : { *(.bss*) *(COMMON) } :data
 /DISCARD/ : { *(.eh_frame*) *(.comment) *(.note*) }
}
''')
subprocess.run(['gcc', '-m32', '-O1', '-fno-pie', '-no-pie', '-fno-stack-protector',
                '-fno-builtin', '-nostdlib', '-static', '-Wl,--build-id=none',
                '-Wl,-T,layout.ld', str(root / 'tools/native_oracle.c'),
                '-o', 'helpers.elf'], cwd=out, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'helpers.elf', 'helpers.bin'], cwd=out, check=True)
symbols = subprocess.run(['nm', 'helpers.elf'], cwd=out, check=True, capture_output=True, text=True).stdout
target = [int(line.split()[0], 16) for line in symbols.splitlines()
          if line.split()[-1] == 'group_delay_sample_fixture']
assert len(target) == 1
phase_calls = []
for address, original in [(0x10ee7d4, 'e8a7fd0700'), (0x10ee93d, 'e83efc0700')]:
    offset = address - 0x400000
    before = image[offset:offset + 5]
    assert before.hex() == original
    after = b'\xe8' + struct.pack('<i', target[0] - address - 5)
    image[offset:offset + 5] = after
    phase_calls.append({'address': hex(address), 'before': original, 'after': after.hex(),
                        'purpose': 'Substitute two supplied phase samples for the full system solver'})
(out / 'group-delay-calls.json').write_text(json.dumps(phase_calls, indent=2) + '\n')
target = [int(line.split()[0], 16) for line in symbols.splitlines()
          if line.split()[-1] == 'phase_slice_return']
assert len(target) == 1
slice_exits = []
for address, original, purpose in [
        (0x7b0534, 'c745fc7a03', 'Return after original frequency grid generation'),
        (0x10faaba, 'bf02000000', 'Return after original fixed-360 phase unwrap'),
        (0x10e25f1, '66833d3275', 'Return after original main phase output processing')]:
    offset = address - 0x400000
    assert image[offset:offset + 5].hex() == original
    after = b'\xe9' + struct.pack('<i', target[0] - address - 5)
    image[offset:offset + 5] = after
    slice_exits.append({'address': hex(address), 'before': original, 'after': after.hex(),
                        'purpose': purpose})
(out / 'phase-pipeline-exits.json').write_text(json.dumps(slice_exits, indent=2) + '\n')
(out / 'image.bin').write_bytes(image)
subprocess.run(['gcc', '-O1', '-no-pie', '-Wl,-Ttext-segment=0x50000000',
                str(root / 'tools/native_oracle_host.c'), '-o', 'oracle'], cwd=out, check=True)
print(out / 'oracle')
