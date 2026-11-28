"""Private original-x86 design helper fixture; original EXE/IDB stay untouched."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
OUT = HERE / 'native'
OUT.mkdir(exist_ok=True)
source = ROOT / 'analysis/initial/extracted/Hornresp.exe'
data = source.read_bytes()
assert hashlib.sha256(data).hexdigest() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
pe = struct.unpack_from('<I', data, 60)[0]
optional = pe + 24
size = struct.unpack_from('<I', data, optional + 56)[0]
image = bytearray(size)
headers = struct.unpack_from('<I', data, optional + 60)[0]
image[:headers] = data[:headers]
table = optional + struct.unpack_from('<H', data, pe + 20)[0]
for i in range(struct.unpack_from('<H', data, pe + 6)[0]):
    _, virtual_size, rva, raw_size, offset = struct.unpack_from('<8sIIII', data, table + i * 40)
    image[rva:rva + raw_size] = data[offset:offset + raw_size]
patches = []
for start, end in ((0x1175850,0x11846f0),(0x729fe0,0x72a6e0),
                   (0x10d78c0,0x10d8070),(0x10b0fa0,0x10b25e0),
                   (0x10c01f0,0x10c0550),(0x10ca1e0,0x10ca3b0)):
    for old, new in ((bytes.fromhex('64a100000000'), bytes.fromhex('31c090909090')),
                     (bytes.fromhex('64892500000000'),b'\x90'*7),
                     (bytes.fromhex('64890d00000000'),b'\x90'*7)):
        cursor = start-0x400000
        while (cursor := image.find(old,cursor,end-0x400000)) != -1:
            patches.append({'address':hex(cursor+0x400000),'before':old.hex(),'after':new.hex()})
            image[cursor:cursor+len(old)] = new
            cursor += len(old)
stop=0xa01fbf-0x400000
before=bytes.fromhex('a1788f180148')
assert image[stop:stop+6] == before
image[stop:stop+6]=bytes.fromhex('ff25f8124000')
patches.append({'address':'0xa01fbf','before':before.hex(),'after':'ff25f8124000',
                'purpose':'capture after prepared driver T/S, before UI dispatch'})
stop=0xa1fad1-0x400000
before=bytes.fromhex('8b45088b088d')
assert image[stop:stop+6] == before
image[stop:stop+6]=bytes.fromhex('ff25f8124000')
patches.append({'address':'0xa1fad1','before':before.hex(),'after':'ff25f8124000',
                'purpose':'capture prepared leakage before later response scan'})
(OUT/'image.bin').write_bytes(image)
# Reuse the existing isolated numeric helper ABI, without its dispatcher or fixture.
support = (ROOT/'analysis/recovery/profiles/native_oracle.c').read_text().split('#include "fixture.inc"',1)[0]
(OUT/'support.inc').write_text(support)
(OUT/'layout.ld').write_text('''ENTRY(_start)
PHDRS { code PT_LOAD FLAGS(5); data PT_LOAD FLAGS(6); }
SECTIONS {
 . = 0x20000000; .text : { *(.text.start) *(.text*) } :code
 .rodata : { *(.rodata*) } :code
 . = ALIGN(4096); .data : { *(.data*) } :data
 .bss : { *(.bss*) *(COMMON) } :data
 /DISCARD/ : { *(.eh_frame*) *(.comment) *(.note*) }
}
''')
subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector','-fno-builtin',
    '-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',str(HERE/'native_oracle.c'),'-o','helpers.elf'],cwd=OUT,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=OUT,check=True)
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x50000000',
    str(ROOT/'analysis/recovery/profiles/native_oracle_host.c'),'-o','oracle'],cwd=OUT,check=True)
(OUT/'manifest.json').write_text(json.dumps({'seh_patches':patches,'arithmetic_bytes_unchanged':True,
    'source_sha256':hashlib.sha256(data).hexdigest(),'entries':{'BB4':hex(0x117adc0),
    'QB3':hex(0x117ca80),'C4':hex(0x117e720),'B4':hex(0x11844e0),
    'TL_BB4':hex(0x1175850),'TL_QB3':hex(0x1177510),'TL_C4':hex(0x11791b0),
    'hypex_area':hex(0x729fe0)}},indent=2)+'\n')
