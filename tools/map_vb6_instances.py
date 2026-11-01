"""Map default form globals only from byte-verified __vbaNew2 construction calls."""
import hashlib,json
from pathlib import Path
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
ROOT=Path(__file__).resolve().parents[1]
b=(ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(b).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
objects={int(r['info'],16):r for r in json.loads((ROOT/'analysis/initial/evidence/vb6-objects.json').read_text())['objects']}
rows=json.loads((ROOT/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
md=Cs(CS_ARCH_X86,CS_MODE_32);found={}
for r in rows:
 s,e=int(r['function'],16),int(r['end'],16)
 code=list(md.disasm_lite(b[s-0x400000:e-0x400000],s))
 for j,(a,n,m,op) in enumerate(code):
  if j<2 or m!='call' or op!='dword ptr [0x401218]':continue
  first,second=code[j-2:j]
  if first[2]!='push' or second[2]!='push':continue
  try:instance=int(first[3],0);info=int(second[3],0)
  except ValueError:continue
  if info not in objects:continue
  assert 0x1187000<=instance<0x1190000,hex(instance)
  o=objects[info]
  if instance not in found:found[instance]=dict(address=hex(instance),object=o['index'],class_name=o['name'],object_info=hex(info),proofs=[])
  assert found[instance]['object']==o['index']
  found[instance]['proofs'].append(dict(call=hex(a),function=hex(s),bytes=b[first[0]-0x400000:a+n-0x400000].hex()))
assert found[0x11890b4]['class_name']=='frmMain'
p=ROOT/'analysis/initial/evidence/vb6-default-instances.json';p.write_text(json.dumps(list(found.values()),indent=2)+'\n')
print(dict(classes=len(found),construction_calls=sum(len(r['proofs']) for r in found.values())))
