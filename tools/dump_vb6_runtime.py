"""Export selected bundled-runtime instruction evidence, with import addresses."""
import json,struct,sys
from pathlib import Path
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
root=Path(__file__).resolve().parents[1]
def pe(path):
 b=path.read_bytes();p=struct.unpack_from('<I',b,60)[0];o=p+24
 count=struct.unpack_from('<H',b,p+6)[0];sh=o+struct.unpack_from('<H',b,p+20)[0]
 base,size=struct.unpack_from('<I',b,o+28)[0],struct.unpack_from('<I',b,o+56)[0]
 image=bytearray(size)
 for i in range(count):
  _,_,rva,n,raw=struct.unpack_from('<8sIIII',b,sh+40*i);image[rva:rva+n]=b[raw:raw+n]
 return b,o,base,image
def u32(b,p):return struct.unpack_from('<I',b,p)[0]
def string(b,p):return b[p:b.index(0,p)].decode('ascii')
b,o,base,image=pe(root/'analysis/initial/extracted/Msvbvm60.dll');e=u32(b,o+96)
ft,nt,ot=struct.unpack_from('<III',image,e+28);exports={};ordinal_names={}
for i in range(u32(image,e+24)):
 name=string(image,u32(image,nt+4*i));ordinal=struct.unpack_from('<H',image,ot+2*i)[0]
 exports[name]=u32(image,ft+4*ordinal)
 ordinal_names[u32(image,e+16)+ordinal]=name
x,xo,xb,xi=pe(root/'analysis/initial/extracted/Hornresp.exe');directory=u32(x,xo+104);imports={}
while any(xi[directory:directory+20]):
 original,_,_,dll,first=struct.unpack_from('<5I',xi,directory)
 if string(xi,dll).lower()=='msvbvm60.dll':
  i=0
  while (value:=u32(xi,(original or first)+4*i)):
   name=ordinal_names.get(value&0xffff) if value&0x80000000 else string(xi,value+2)
   if name is not None:imports[name]=xb+first+4*i
   i+=1
 directory+=20
md=Cs(CS_ARCH_X86,CS_MODE_32);lines=[]
for name in sys.argv[1:]:
 address=int(name,16) if name.startswith('0x') else base+exports[name]
 lines.append(f'\n{name} export={address:#x} IAT={imports.get(name,0):#x}')
 seen=set();cursor=address
 for _ in range(3):
  if cursor in seen:break
  seen.add(cursor);instructions=list(md.disasm(bytes(image[cursor-base:cursor-base+320]),cursor))
  for i in instructions:
   lines.append(f'{i.address:08x}: {i.bytes.hex():22s} {i.mnemonic} {i.op_str}')
   if i.mnemonic in ['ret','jmp']:break
  if instructions and instructions[0].mnemonic=='jmp' and instructions[0].op_str.startswith('0x'):
   cursor=int(instructions[0].op_str,16)
  else:break
print('\n'.join(lines))
(root/'analysis/initial/evidence/vb6-runtime-imports.json').write_text(json.dumps({name:dict(iat=hex(address),export=hex(base+exports[name])) for name,address in imports.items() if name in exports},indent=2)+'\n')
