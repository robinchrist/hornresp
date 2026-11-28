"""Decode original binary64 table literals from saved pass-6 pseudocode."""
from pathlib import Path
import json
import re
import struct

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
ENTRIES={'BB4':0x117adc0,'QB3':0x117ca80,'C4':0x117e720,
         'TL_BB4':0x1175850,'TL_QB3':0x1177510,'TL_C4':0x11791b0}
result={}
for name,address in ENTRIES.items():
    source=ROOT/f'analysis/vb6-current/pass-6/{address:08x}.c'
    text=source.read_text()
    tables={key:{0:0.0} for key in ('v45','v49','v56')}
    pattern=r'v35 = (-?\d+);\n  (?:v36 = (-?\d+);\n  )?source\[0\] = ([25]);\n  __vbaVarMove\(\(void \*\)\((v\d+) \+ (\d+)\), source\);'
    for lo,hi,kind,table,offset in re.findall(pattern,text):
        value=struct.unpack('<d',struct.pack('<II',int(lo)&0xffffffff,int(hi)))[0] if kind=='5' else int(lo)
        tables[table][int(offset)//16]=value
    rows=tuple(zip(*(tuple(values[i] for i in range(1,len(values))) for values in tables.values())))
    assert len(rows) in (46,47,51)
    result[name]={'address':hex(address),'rows':rows}
(HERE/'alignment-tables.json').write_text(json.dumps(result,indent=2)+'\n')
