"""Map native procedure ownership from the supplied executable's VB6 metadata.

Format references: https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html
https://github.com/williballenthin/python-vb/blob/master/vb/__init__.py
Only metadata links whose native thunk resolves to a verified body are accepted.
"""
import hashlib,json,struct,uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
b=(ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(b).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
def raw(a,n):
 assert 0x400000<=a and a+n<=0x1187000,(hex(a),n)
 return b[a-0x400000:a-0x400000+n]
def u(a):return struct.unpack('<I',raw(a,4))[0]
def h(a):return struct.unpack('<H',raw(a,2))[0]
def name(a):
 data=raw(a,256);end=data.index(0)
 text=data[:end].decode('ascii')
 assert text and all(c.isalnum() or c=='_' for c in text),text
 return text
header=b.index(b'VB5!')+0x400000
project=u(header+0x30);table=u(project+4);count=h(table+0x2a);array=u(table+0x30)
assert count==46
bounds={int(r['function'],16):r for r in json.loads((ROOT/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']}
extra=ROOT/'analysis/initial/evidence/vb6-extra-procedures.json'
if extra.exists():
 for r in json.loads(extra.read_text()):
  if not r['unsupported'] and r['purged'] is not None:bounds[int(r['function'],16)]=r
objects=[];owners={};unknown=[];getters=[]
for index in range(count):
 descriptor=array+index*0x30;info=u(descriptor)
 assert h(info+2)==index and u(info+4)==table and u(info+0x18)==descriptor
 record=dict(index=index,name=name(u(descriptor+0x18)),descriptor=hex(descriptor),info=hex(info),
             procedures=u(descriptor+0x1c),api_declares=h(info+0x20),type_flags=hex(u(descriptor+0x28)))
 if u(descriptor+0x28)&0x80:
  n=h(info+0x60);links=u(info+0x68)
  record.update(method_links=n,method_link_table=hex(links),functions=[])
  controls=u(info+0x5c)
  for j in range(u(info+0x58)):
   address=controls+j*0x28;control_id=h(address+0xc)
   assert h(address+0x24)==control_id
   if control_id==0xffff:
    assert 'form_control' not in record
    record['form_control']=dict(descriptor=hex(address),descriptor_bytes=raw(address,0x28).hex(),
                                event_iid=str(uuid.UUID(bytes_le=raw(u(address+8),16))))
    continue
   assert h(address) in (0x40,0x2e)
   # Native form accessor slots are 0x2f8 + 4*control ID, including array wrappers.
   getters.append(dict(object=index,class_name=record['name'],slot=0x2f8+4*control_id,
                       expected_cleanup=4,control_id=control_id,name=name(u(address+0x20)),
                       event_iid=str(uuid.UUID(bytes_le=raw(u(address+8),16))),
                       descriptor=hex(address),descriptor_bytes=raw(address,0x28).hex(),
                       proof='control_accessor_metadata'))
  for j in range(n):
   thunk=u(links+4*j);code=raw(thunk,5)
   if code[0]!=0xe9:
    unknown.append(dict(object=index,index=j,thunk=hex(thunk),reason='not_jump'));continue
   target=thunk+5+struct.unpack_from('<i',code,1)[0]
   if target not in bounds:
    unknown.append(dict(object=index,index=j,thunk=hex(thunk),target=hex(target),reason='not_verified_body'));continue
   assert target not in owners or owners[target]['object']==index
   method=dict(object=index,class_name=record['name'],method_index=j,thunk=hex(thunk),function=hex(target),thunk_bytes=code.hex())
   owners[target]=method;record['functions'].append(method)
 objects.append(record)
out=ROOT/'analysis/initial/evidence/vb6-objects.json'
out.write_text(json.dumps(dict(header=hex(header),project=hex(project),object_table=hex(table),objects=objects,unresolved=unknown),indent=2)+'\n')
# Layout reference: VBGAMER45/Semi-VB-Decompiler frmMain.frm (native control accessors).
facts=ROOT/'analysis/vb6-class-flow/class-method-cleanups.json'
baseline=ROOT/'analysis/vb6-current/pass-2/class-method-cleanups.json'
if baseline.exists():facts=baseline
checked=0
if facts.exists():
 native={(r['object'],r['slot']):r for r in json.loads(facts.read_text())}
 for r in getters:
  prior=native.get((r['object'],r['slot']))
  if prior:
   assert prior['expected_cleanup']==4,(r,prior)
   if not any('control_descriptor' in proof for proof in prior['proofs']):checked+=1
assert len({(r['object'],r['slot']) for r in getters})==len(getters)
(out.parent/'vb6-control-getters.json').write_text(json.dumps(dict(
 source='https://github.com/VBGAMER45/Semi-VB-Decompiler/blob/master/Semi%20VB%20Decompiler/frmMain.frm',
 crosschecked_native_signatures=checked,getters=getters),indent=2)+'\n')
print(dict(objects=len(objects),mapped_functions=len(owners),unresolved=len(unknown)))
print(unknown[:5])
