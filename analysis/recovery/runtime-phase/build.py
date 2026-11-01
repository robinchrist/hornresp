"""Build original chart processor with actual supplied numeric rounding runtime."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
NATIVE=OUT/'native'
NATIVE.mkdir(exist_ok=True)
# Reuse the already qualified runtime image mapping unchanged.
rounding=ROOT/'analysis/recovery/runtime-rounding/native'
assert (rounding/'runtimes.json').exists(),'Build runtime rounding fixture first'
source=ROOT/'analysis/initial/extracted/Hornresp.exe'
data=source.read_bytes()
assert hashlib.sha256(data).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
pe=struct.unpack_from('<I',data,60)[0];optional=pe+24
image=bytearray(struct.unpack_from('<I',data,optional+56)[0])
headers=struct.unpack_from('<I',data,optional+60)[0];image[:headers]=data[:headers]
table=optional+struct.unpack_from('<H',data,pe+20)[0]
for i in range(struct.unpack_from('<H',data,pe+6)[0]):
    _,v,r,n,x=struct.unpack_from('<8sIIII',data,table+40*i)
    assert r+max(v,n)<=len(image) and x+n<=len(data)
    image[r:r+n]=data[x:x+n]
patches=[]
for old,new in ((bytes.fromhex('64a100000000'),bytes.fromhex('31c090909090')),
                (bytes.fromhex('64892500000000'),b'\x90'*7),
                (bytes.fromhex('64890d00000000'),b'\x90'*7)):
    for start,end in ((0x10fa3b0,0x10fb270),(0x10b25e0,0x10b26ab)):
        cursor=start-0x400000
        while (cursor:=image.find(old,cursor,end-0x400000))!=-1:
            patches.append(dict(address=hex(cursor+0x400000),before=old.hex(),after=new.hex()))
            image[cursor:cursor+len(old)]=new;cursor+=len(old)
assert len(patches)==6,patches
(NATIVE/'seh-patches.json').write_text(json.dumps(patches,indent=2)+'\n')
(NATIVE/'image.bin').write_bytes(image)
(NATIVE/'layout.ld').write_bytes((rounding/'layout.ld').read_bytes())
subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector','-fno-builtin',
                '-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',str(OUT/'native_oracle.c'),
                '-o','helpers.elf'],cwd=NATIVE,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=NATIVE,check=True)
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x7b000000',str(OUT/'native_host.c'),
                '-o','oracle'],cwd=NATIVE,check=True)
print(NATIVE/'oracle')
