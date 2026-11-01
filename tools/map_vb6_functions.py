"""Locate complete VB6 SEH-framed procedures directly in the supplied PE bytes."""
import hashlib,json,re,struct
from pathlib import Path
root=Path(__file__).resolve().parents[1]
b=(root/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(b).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
pro=[m.start()+0x400000 for m in re.finditer(b'\x55\x8b\xec\x83\xec.\x68\x86\x71\x41\x00',b,re.DOTALL)]
assert len(pro)==2994 and all(0x4aee50<=s<0x1187000 for s in pro)
inv={int(r['address'],16):int(r['end'],16) for r in json.loads((root/'analysis/ida-export/inventory.json').read_text())}
rows=[]
for j,start in enumerate(pro):
 stop=pro[j+1] if j+1<len(pro) else 0x1187000
 part=b[start-0x400000:stop-0x400000];ends=[]
 for match in re.finditer(b'\x8b\xe5\x5d(?:\xc2..|\xc3)',part,re.DOTALL):
  fs=part.rfind(bytes.fromhex('64890d00000000'),max(0,match.start()-24),match.start())
  if fs>=0:ends.append((start+match.end(),start+fs))
 assert len(ends)==1,(hex(start),ends)
 end,fs=ends[0];body=b[start-0x400000:end-0x400000]
 row=dict(function=hex(start),end=hex(end),old_end=hex(inv[start]) if start in inv else None,
          epilogue_address=hex(fs),epilogue_bytes=b[fs-0x400000:end-0x400000].hex(),
          purged=int.from_bytes(body[-2:],'little') if body[-3]==0xc2 else 0,
          prologue_bytes=body[:25].hex(),body_sha256=hashlib.sha256(body).hexdigest(),
          interior=[hex(k) for k in inv if start<k<end])
 # Alternate compiler prologues allocate their zero-filled frame through EAX.
 if body[25:26]==b'\xb8' and body[30:31]==b'\xe8':
  target=start+35+struct.unpack_from('<i',body,31)[0]
  if target==0x417180:
   row['stack_probe']=dict(call=hex(start+30),allocation=struct.unpack_from('<I',body,26)[0],bytes=body[25:35].hex())
 rows.append(row)
(root/'analysis/initial/evidence/vb6-function-boundaries.json').write_text(json.dumps(dict(functions=rows,ambiguous=[]),indent=2)+'\n')
print(f'{len(rows)} unique frame/epilogue pairs, {sum(r["old_end"] is None for r in rows)} originally undefined, {sum("stack_probe" in r for r in rows)} stack probes')
