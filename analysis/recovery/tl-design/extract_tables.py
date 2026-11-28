"""Retain the literal MJK2006 bilinear tables from the saved native exports."""
from pathlib import Path
import json
import re

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
result={}
for name,address in (('length',0x1171240),('area',0x1172df0)):
    source=(ROOT/f'analysis/vb6-current/pass-6/{address:08x}.c').read_text()
    # Every table store uses v57; the final store is shared by both branches.
    pattern=r'(LODWORD\()?v57\)? = ([-\d.]+);\n(?:  }\n)?    ?(?:source\[0\] = [25];\n)?  ?__vbaVarMove\(\(void \*\)\(v85 \+ (\d+)\), source\);'
    stores=[]
    lines=source.splitlines()
    pending=None
    for line in lines:
        match=re.search(r'(?:LODWORD\()?v57\)? = ([-\d.]+);',line)
        if match: pending=float(match[1])
        match=re.search(r'__vbaVarMove\(\(void \*\)\(v85 \+ (\d+)\), source\);',line)
        if match:
            assert pending is not None,line
            stores.append((int(match[1])//16,pending)); pending=None
    # First branch has54 private stores; its final55th value is shared after else.
    assert len(stores)==109,(name,len(stores))
    expanding=dict(stores[:54]); tapering=dict(stores[54:])
    # The last expanding literal appears immediately before the closing brace,
    # while its shared store occurs only after the tapering branch.
    before=source.split('  else\n  {',1)[0]
    expanding[71]=float(re.findall(r'(?:LODWORD\()?v57\)? = ([-\d.]+);',before)[-1])
    assert len(expanding)==len(tapering)==55
    result[name]={'address':hex(address),'expanding':[[expanding[12*j+i] for i in range(1,12)] for j in range(1,6)],
                  'tapering':[[tapering[12*j+i] for i in range(1,12)] for j in range(1,6)]}
(HERE/'mjk2006-tables.json').write_text(json.dumps(result,indent=2)+'\n')
text='''"""Literal tables from original MJK2006 helpers; see tl-design extraction evidence."""\n'''
for name,table in result.items():
    for direction in ('expanding','tapering'):
        text+=f'\n_{name.upper()}_{direction.upper()} = (\n'
        text+=''.join(f'    {tuple(row)!r},\n' for row in table[direction])+')\n'
(HERE/'tables.py').write_text(text)
