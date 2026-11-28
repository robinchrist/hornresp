"""Build the original prepared-numeric Resize block in a private image."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
NATIVE = OUT / 'native'
NATIVE.mkdir(exist_ok=True)
source = ROOT / 'analysis/initial/extracted/Hornresp.exe'
data = source.read_bytes()
assert hashlib.sha256(data).hexdigest() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
pe = struct.unpack_from('<I', data, 60)[0]
optional = pe + 24
image = bytearray(struct.unpack_from('<I', data, optional + 56)[0])
headers = struct.unpack_from('<I', data, optional + 60)[0]
image[:headers] = data[:headers]
table = optional + struct.unpack_from('<H', data, pe + 20)[0]
for i in range(struct.unpack_from('<H', data, pe + 6)[0]):
    _, _, rva, size, offset = struct.unpack_from('<8sIIII', data, table + 40*i)
    image[rva:rva+size] = data[offset:offset+size]
stop = 0x84ad83
before = bytes.fromhex('66837de8000f')
assert image[stop-0x400000:stop-0x400000+6] == before
image[stop-0x400000:stop-0x400000+6] = bytes.fromhex('ff25fc124000')
display_stop=0x84febc
assert image[display_stop-0x400000:display_stop-0x400000+6] == bytes.fromhex('8d8d24fdffff')
image[display_stop-0x400000:display_stop-0x400000+6] = bytes.fromhex('ff25f8124000')
(NATIVE/'image.bin').write_bytes(image)
(NATIVE/'boundary.json').write_text(json.dumps(dict(entry='0x843f16',stop=hex(stop),before=before.hex(),after='ff25fc124000',scope='Prepared numeric fields and label getters; capture before UI error/display branches; arithmetic/guards unchanged',
    display_entry='0x84c4a3',display_stop=hex(display_stop),display_before='8d8d24fdffff',display_after='ff25f8124000',
    display_scope='Original numeric field/format selection; COM setters capture pre-format values and literal patterns; title/error dialogs/refresh excluded'),indent=2)+'\n')
(NATIVE/'layout.ld').write_bytes((ROOT/'analysis/native-oracle/layout.ld').read_bytes())
subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector','-fno-builtin','-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',str(OUT/'native_oracle.c'),'-o','helpers.elf'],cwd=NATIVE,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=NATIVE,check=True)
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x7b000000',str(ROOT/'tools/native_oracle_host.c'),'-o','oracle'],cwd=NATIVE,check=True)
print(NATIVE/'oracle')
