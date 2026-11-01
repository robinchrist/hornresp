"""Inventory exact VB6 AddRef prologues and split Release epilogues; no edits."""
import json
from pathlib import Path
import ida_bytes, ida_frame, ida_funcs, ida_loader, ida_pro, idautils

rows=[]
boundaries=[]
for start in idautils.Functions(0x4aee50):
 f=ida_funcs.get_func(start)
 head=ida_bytes.get_bytes(start,min(160,f.end_ea-start)) or b''
 marker=bytes.fromhex('568975088b0eff5104')
 pos=head.find(marker)
 if head.startswith(b'\x55\x8b\xec') and pos>=0:
  ea=start+pos+6
  rows.append(dict(function=hex(start),call=hex(ea),bytes=marker.hex(),
      cleanup=ida_frame.get_spd(f,ea+3)-ida_frame.get_spd(f,ea)))
 tail=ida_funcs.get_func(f.end_ea)
 if not tail or tail.start_ea!=f.end_ea or tail.end_ea-tail.start_ea!=31:continue
 raw=ida_bytes.get_bytes(tail.start_ea,31)
 if (raw.startswith(bytes.fromhex('8b4508508b')) and raw[7:9] in [bytes.fromhex('5108'),bytes.fromhex('5208')]
     and raw[9:29]==bytes.fromhex('8b45fc8b4dec5f5e64890d000000005b8be55dc2')
     and ida_funcs.get_func_name(tail.start_ea)==f'sub_{tail.start_ea:X}'):
  boundaries.append(dict(function=hex(start),old_end=hex(tail.start_ea),new_end=hex(tail.end_ea),
     purged=int.from_bytes(raw[-2:],'little'),tail_bytes=raw.hex(),
     incoming=[dict(from_ea=hex(x.frm),type=x.type) for x in idautils.XrefsTo(tail.start_ea)]))
out=Path(ida_loader.get_path(ida_loader.PATH_TYPE_IDB)).parent/'global-abi-audit.json'
out.write_text(json.dumps(dict(addref_calls=rows,split_epilogues=boundaries),indent=2)+'\n')
ida_pro.qexit(0)
