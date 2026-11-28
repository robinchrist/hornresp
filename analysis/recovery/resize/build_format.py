"""Private extension of the qualified runtime fixture for Resize's decimals."""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'analysis/recovery/runtime-formatting'
OUT = Path(__file__).resolve().parent / 'native-format'
OUT.mkdir(exist_ok=True)
source = (BASE / 'native_oracle.c').read_text()
source = source.replace('"native/profile_support.inc"', f'"{BASE}/native/profile_support.inc"')
source = source.replace('"native/imports.inc"', f'"{BASE}/native/imports.inc"')
old = 'static const u16 integer_pattern[]={\'0\',0};'
assert old in source
source = source.replace(old, old + "\n    static const u16 fixed1[]={'0','.','0',0},fixed2[]={'0','.','0','0',0};")
old = 'request->operation==2?integer_pattern:pattern'
assert old in source
source = source.replace(old, 'request->operation==3?fixed1:request->operation==4?fixed2:' + old)
source = source.replace('request->operation==0 || request->operation==2',
                        'request->operation==0 || request->operation>=2')
source = source.replace('request->operation!=2 && request->input[0] <= 0',
                        'request->operation<2 && request->input[0] <= 0')
source = source.replace('request->operation!=2 && request->operation!=10',
                        'request->operation!=2 && request->operation!=3 && request->operation!=4 && request->operation!=10')
(OUT / 'fixture.c').write_text(source)
for name in ('layout.ld', 'vb-image.bin', 'oa2k.image.bin', 'horn-image.bin'):
    (OUT / name).write_bytes((BASE / 'native' / name).read_bytes())
subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector',
    '-fno-builtin','-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',
    'fixture.c','-o','helpers.elf'],cwd=OUT,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=OUT,check=True)
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x7b000000',
    str(BASE / 'native_host.c'),'-o','oracle'],cwd=OUT,check=True)
