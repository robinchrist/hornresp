"""Read standard VB6 interface ABI facts from a captured OLE/COM Viewer IDL dump.

The dump is a reference for standard controls, not Hornresp's private formulas.
Only method signatures actually identified by a non-null IID in Hornresp are kept.
"""
import hashlib,json,re,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'analysis/vb6-class-flow'
source=Path(sys.argv[1]);raw=source.read_bytes();text=raw.decode()
source_url='https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a'
# Remove descriptive strings before annotations so their punctuation cannot be parsed as IDL.
s=re.sub(r'"(?:\\.|[^"\\])*"','""',text)
s=re.sub(r'//[^\n]*','',s)
requested={(r['iid'],r['slot']) for r in json.loads((OUT/'interface-calls.json').read_text())}
for r in json.loads((OUT/'class-calls.json').read_text()):
    if isinstance(r['object'],str) and r['object'].startswith('iid:'):requested.add((r['object'][4:],r['slot']))
    if isinstance(r['object'],int) and r['slot']<0x2f8:requested.add(('33ad4f39-6699-11cf-b70c-00aa0060d393',r['slot']))
native_baseline=ROOT/'analysis/vb6-current/pass-2/interface-method-cleanups.json'
known={(r['iid'],r['slot']):r['expected_cleanup'] for r in json.loads(native_baseline.read_text())}
sizes={'VARIANT':16,'DECIMAL':16,'double':8,'CURRENCY':8,'DATE':8,'BSTR':4,'VARIANT_BOOL':4,'short':4,'long':4,'int':4,'single':4,'float':4,'boolean':4,'unsigned long':4,'unsigned short':4,'OLE_COLOR':4}
def parameter_size(parameter):
    parameter=' '.join(parameter.split())
    if '*' in parameter:return 4
    for kind in sorted(sizes,key=len,reverse=True):
        if parameter==kind or parameter.startswith(kind+' '):return sizes[kind]
    raise ValueError(parameter)
assert parameter_size('VARIANT value')==16 and parameter_size('VARIANT* value')==4
assert parameter_size('short value')==4 and parameter_size('double value')==8
facts=[];unresolved=[];crosschecked=0
for match in re.finditer(r'interface\s+(\w+)\s*:\s*(\w+)\s*\{(.*?)\};',s,re.S):
    name,base,body=match.groups();guids=re.findall(r'uuid\(([0-9A-Fa-f-]{36})\)',s[:match.start()])
    assert guids,name
    iid=guids[-1].lower()
    if not any(k[0]==iid for k in requested):continue
    assert base in ('IUnknown','IDispatch'),(name,base)
    index=3 if base=='IUnknown' else 7
    body=re.sub(r'\[[^\]]*\]','',body,flags=re.S)
    for statement in body.split(';'):
        statement=statement.strip()
        if not statement:continue
        method=re.fullmatch(r'(HRESULT|void)\s+(?:_stdcall\s+)?(\w+)\s*\((.*?)\)',statement,re.S)
        assert method,(name,statement)
        returns,member,args=method.groups();slot=index*4;index+=1
        if member.startswith('Missing'):
            assert int(member[7:])==slot//4,(name,slot,member)
            continue
        if (iid,slot) not in requested:continue
        parameters=[' '.join(p.split()) for p in args.split(',')] if args.strip() not in ('','void') else []
        try:widths=[parameter_size(p) for p in parameters]
        except ValueError as e:unresolved.append(dict(iid=iid,slot=slot,method=member,reason=str(e)));continue
        cleanup=4+sum(widths)
        if (iid,slot) in known:
            assert known[(iid,slot)]==cleanup,(name,member,hex(slot),cleanup,known[(iid,slot)])
            crosschecked+=1
        facts.append(dict(iid=iid,interface=name,slot=slot,method=member,return_type=returns,parameters=parameters,parameter_stack_bytes=widths,expected_cleanup=cleanup,proof='standard_interface_idl'))
assert any(r['iid']=='33ad4ed1-6699-11cf-b70c-00aa0060d393' and r['slot']==0x9c and r['method']=='Visible' and r['expected_cleanup']==8 for r in facts)
form_slots={r['slot']:r for r in facts if r['interface']=='_Form'}
form_checks=0
for r in json.loads((ROOT/'analysis/vb6-current/pass-2/class-method-cleanups.json').read_text()):
    if not isinstance(r['object'],int) or r['slot'] not in form_slots:continue
    assert r['expected_cleanup']==form_slots[r['slot']]['expected_cleanup'],(r,form_slots[r['slot']])
    form_checks+=1
receipt=dict(source_url=source_url,captured_reference_sha256=hashlib.sha256(raw).hexdigest(),native_baseline_sha256=hashlib.sha256(native_baseline.read_bytes()).hexdigest(),scope='Standard VB6 control interface ABI; not private Hornresp equations',crosschecked_native_signatures=crosschecked,unresolved=unresolved,methods=facts)
receipt['crosschecked_native_form_signatures']=form_checks
(ROOT/'analysis/initial/evidence/vb6-standard-interface-abis.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(dict(methods=len(facts),crosschecked=crosschecked,unresolved=unresolved))
