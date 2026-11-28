"""Build the original Hypex and normal setup slices with supplied VB/OLEAUT."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
OUT=HERE/'native'
OUT.mkdir(exist_ok=True)
data=(ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(data).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
pe=struct.unpack_from('<I',data,60)[0]
optional=pe+24
base=struct.unpack_from('<I',data,optional+28)[0]
image=bytearray(struct.unpack_from('<I',data,optional+56)[0])
headers=struct.unpack_from('<I',data,optional+60)[0]
image[:headers]=data[:headers]
table=optional+struct.unpack_from('<H',data,pe+20)[0]
for i in range(struct.unpack_from('<H',data,pe+6)[0]):
    _,_,rva,size,offset=struct.unpack_from('<8sIIII',data,table+i*40)
    image[rva:rva+size]=data[offset:offset+size]
patches=[]
for start,end in ((0x10d78c0,0x10d8070),(0x10b0fa0,0x10b25e0)):
    for old,new in ((bytes.fromhex('64a100000000'),bytes.fromhex('31c090909090')),
                    (bytes.fromhex('64892500000000'),b'\x90'*7),
                    (bytes.fromhex('64890d00000000'),b'\x90'*7)):
        cursor=start-base
        while (cursor:=image.find(old,cursor,end-base))!=-1:
            patches.append({'address':hex(cursor+base),'before':old.hex(),'after':new.hex()})
            image[cursor:cursor+len(old)]=new
            cursor+=len(old)
(OUT/'image.bin').write_bytes(image)
formatting=ROOT/'analysis/recovery/runtime-formatting'
for name in ('profile_support.inc','fixture.inc','imports.inc','vb-image.bin','oa2k.image.bin'):
    (OUT/name).write_bytes((formatting/'native'/name).read_bytes())
support=(formatting/'native_oracle.c').read_text().split('void run(void) {',1)[0]
support=support.replace('"native/','"')
(OUT/'format_support.inc').write_text(support)
original=(formatting/'native_oracle.c').read_text()
setup=original.split('    for (u32 i = 0; i < sizeof(imports)',1)[1].split('    if(request->operation>=10)',1)[0]
(OUT/'oleaut_setup.inc').write_text('    for (u32 i = 0; i < sizeof(imports)'+setup)
(OUT/'layout.ld').write_bytes((formatting/'native/layout.ld').read_bytes())
subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector','-fno-builtin',
    '-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',str(HERE/'native_oracle.c'),'-o','helpers.elf'],cwd=OUT,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=OUT,check=True)
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x7b000000',
    str(formatting/'native_host.c'),'-o','oracle'],cwd=OUT,check=True)
(OUT/'manifest.json').write_text(json.dumps({'seh_patches':patches,
    'design_start':'0x8216d8','raw_capture':'0x82230b',
    'accepted_commit_capture':'0x8254a3','atc_rejection_capture':'0x8238ea',
    'specifications_input_start':'0x8204a7','specifications_scaled_capture':'0x8209a5',
    'with_driver_input_start':'0x818fc1','with_driver_prepared_capture':'0x819d62',
    'with_driver_numeric_guards_start':'0x81a4fa','with_driver_raw_capture':'0x81c12f',
    'with_driver_accepted_commit_capture':'0x81f0c2',
    'chamber_model_start':'0x7abd88','chamber_model_capture':'0x7ac8b5',
    'cutoff_start':'0x92c2c0','cutoff_capture':'0x92c554',
    'wavefront_start':'0x7aa093','wavefront_capture':'0x7aa7d9',
    'source_sha256':hashlib.sha256((ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()).hexdigest(),
    'runtime_scope':'Actual VB rtcVarFromFormatVar + OLEAUT2.40.4531.0, prepared enUS numeric locale, bounded heap/TLS'},indent=2)+'\n')
