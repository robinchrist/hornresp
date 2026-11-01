"""Build an isolated original-runtime rounding fixture; no source image patches."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
NATIVE=OUT/'native'
NATIVE.mkdir(exist_ok=True)


def mapped(path):
    data=path.read_bytes()
    pe=struct.unpack_from('<I',data,60)[0]
    assert data[pe:pe+4]==b'PE\0\0' and struct.unpack_from('<H',data,pe+4)[0]==0x14c
    optional=pe+24
    base=struct.unpack_from('<I',data,optional+28)[0]
    size=struct.unpack_from('<I',data,optional+56)[0]
    image=bytearray(size)
    headers=struct.unpack_from('<I',data,optional+60)[0]
    image[:headers]=data[:headers]
    count=struct.unpack_from('<H',data,pe+6)[0]
    table=optional+struct.unpack_from('<H',data,pe+20)[0]
    for i in range(count):
        _,vsize,rva,rawsize,offset=struct.unpack_from('<8sIIII',data,table+40*i)
        assert rva+max(vsize,rawsize)<=size and offset+rawsize<=len(data)
        image[rva:rva+rawsize]=data[offset:offset+rawsize]
    directory=struct.unpack_from('<I',data,optional+96)[0]
    _,_,_,_,_,ordinal,nfunc,nnames,functions,names,ordinals=struct.unpack_from('<IIHHIIIIIII',image,directory)
    exports={}
    for i in range(nnames):
        start=struct.unpack_from('<I',image,names+4*i)[0]
        name=image[start:image.index(0,start)].decode('ascii')
        index=struct.unpack_from('<H',image,ordinals+2*i)[0]
        exports[name]=base+struct.unpack_from('<I',image,functions+4*index)[0]
    return bytes(image),base,exports


vb=ROOT/'analysis/initial/extracted/Msvbvm60.dll'
assert hashlib.sha256(vb.read_bytes()).hexdigest()=='1b7f3f75584e1a2322981cf9e49c255fae244b2292fdb776ba0ead4f3d4a619e'
image,base,exports=mapped(vb)
assert base==0x73420000 and exports['rtcRound']==0x73502ffd
(NATIVE/'vb-image.bin').write_bytes(image)
manifest=json.loads((ROOT/'analysis/runtime/kb924053/manifest.json').read_text())
# The preservation manifest retains the original extraction inventory.
members=manifest['selected_members']
if not members:
    raise ValueError('Missing preserved member inventory')
runtimes=[]
for item in members:
    if item['member'] not in ('oa2k.dll','oant4.dll','oant4ts.dll','oas03rtm.dll','oas03sp1.dll','oaxpsp2.dll'):
        continue
    source=ROOT/'analysis/runtime/kb924053/members'/item['member']
    assert hashlib.sha256(source.read_bytes()).hexdigest()==item['sha256']
    image,base,entries=mapped(source)
    target=NATIVE/(source.name+'.image.bin')
    target.write_bytes(image)
    runtimes.append(dict(member=source.name,source=str(source.relative_to(ROOT)),
        sha256=item['sha256'],version=item['file_version'],base=hex(base),image=target.name,
        r8=hex(entries['VarR8Round']),variant=hex(entries['VarRound']),vb=hex(exports['rtcRound'])))
(NATIVE/'runtimes.json').write_text(json.dumps(runtimes,indent=2)+'\n')
(NATIVE/'layout.ld').write_text('''ENTRY(_start)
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
                '-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',str(OUT/'native_oracle.c'),
                '-o','helpers.elf'],cwd=NATIVE,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=NATIVE,check=True)
# Keep randomized brk above all six preferred DLL bases, avoiding startup mmap collisions.
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x7b000000',str(OUT/'native_host.c'),
                '-o','oracle'],cwd=NATIVE,check=True)
print(NATIVE/'oracle')
