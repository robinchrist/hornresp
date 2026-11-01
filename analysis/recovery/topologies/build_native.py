"""Build a Linux i386 harness with the supplied PE image, without modifying it."""

import hashlib
import json
from pathlib import Path
import struct
import subprocess

root = Path(__file__).resolve().parents[3]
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
out = root / 'analysis/recovery/topologies/native'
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
                   (0x1121850, 0x1121f01), (0x1121f10, 0x1124680), (0x1124680, 0x11262b0),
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
                   (0x111b4a0, 0x111b8e5), (0x111b8f0, 0x111c01a),
                   (0x1134280, 0x1134990), (0x1134990, 0x1135b80),
                   (0x10bffc0, 0x10c0550), (0x10d70c0, 0x10d78c0),
                   (0x10fb270, 0x10fccf0), (0x10c70c0, 0x10c7eb0),
                   (0x10c0d20, 0x10c6a50), (0x10e4180, 0x10e8f76),
                   (0x1166650, 0x1166a00), (0x112e990, 0x11308b0), (0x1167630, 0x1168ecb), (0x10d8070, 0x10de729),
                   (0x1140b20, 0x11448ab), (0x1148ff0, 0x1149590),
                   (0x1149590, 0x114d333), (0x1151c20, 0x115633c), (0x115ac70, 0x115fa76),
                   (0x10f7290, 0x10f7570)]:
    for old, new in [(bytes.fromhex('64a100000000'), bytes.fromhex('31c090909090')),
                     (bytes.fromhex('64892500000000'), b'\x90' * 7),
                     (bytes.fromhex('64890d00000000'), b'\x90' * 7)]:
        cursor = start - 0x400000
        while (cursor := image.find(old, cursor, end - 0x400000)) != -1:
            patches.append({'address': hex(cursor + 0x400000), 'before': old.hex(), 'after': new.hex()})
            image[cursor:cursor + len(old)] = new
            cursor += len(old)
assert len(patches) >= 179, patches
(out / 'seh-patches.json').write_text(json.dumps(patches, indent=2) + '\n')
# Stop after propagation arrays are written, before any COM/UI call executes.
stop = 0xaefa66 - 0x400000
before, after = bytes.fromhex('8b4508508b10'), bytes.fromhex('ff25f8124000')
assert image[stop:stop + len(before)] == before
image[stop:stop + len(before)] = after
(out / 'prefix-stop.json').write_text(json.dumps({'address': '0xaefa66', 'before': before.hex(), 'after': after.hex()}, indent=2) + '\n')
# OD3 capture stops before driver-source outputs are consumed. This unrelated
# source-preparation call is stubbed only in the private image.
source_start = 0x1134990 - 0x400000
source_before = bytes(image[source_start:source_start+3])
image[source_start:source_start+3] = bytes.fromhex('c23400')
(out / 'od3-source-bypass.json').write_text(json.dumps({
    'address': '0x1134990', 'before': source_before.hex(), 'after': 'c23400',
    'scope': 'OD3 acoustic-load capture before driver source is consumed'}, indent=2)+'\n')
(out / 'od3-source-restore.json').write_text(json.dumps({
    'operation': 210, 'address': '0x1134990', 'before': 'c23400', 'after': source_before.hex(),
    'scope': 'runtime restoration of original prologue for original OD3 source-to-mouth execution; operations140/141 retain earlier acoustic-only bypass',
    'filter_boundary': 'prepared magnitude/phase supplied after native entry resets filter globals; no source/load/driver/flow substitution'}, indent=2)+'\n')
# Return after the original numeric setup guard, before the next UI input read.
setup_stop=0x79e33d-0x400000
setup_before=bytes.fromhex('c745fc940000');setup_after=bytes.fromhex('ff25fc124000')
assert image[setup_stop:setup_stop+6]==setup_before
image[setup_stop:setup_stop+6]=setup_after
(out/'th-expansion-setup-stop.json').write_text(json.dumps({
    'entry':'0x79db10','stop':'0x79e33d','before':setup_before.hex(),'after':setup_after.hex(),
    'scope':'original six-field/caption/profile numeric setup guard only; return to C fixture before original TH entry'},indent=2)+'\n')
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
                '-Wl,-T,layout.ld', str(root / 'analysis/recovery/topologies/native_oracle.c'),
                '-o', 'helpers.elf'], cwd=out, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'helpers.elf', 'helpers.bin'], cwd=out, check=True)
subprocess.run(['gcc', '-O1', '-no-pie', '-Wl,-Ttext-segment=0x50000000',
                str(root / 'analysis/recovery/topologies/native_oracle_host.c'), '-o', 'oracle'], cwd=out, check=True)
print(out / 'oracle')
