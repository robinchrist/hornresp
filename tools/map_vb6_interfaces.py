"""Recover call interface IDs from the compiler's HRESULT error-check sequence."""
import hashlib,json,re,uuid
from pathlib import Path
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'analysis/vb6-class-flow'
binary=(ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(binary).hexdigest()=='7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
rows=json.loads((ROOT/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
helpers={int(r['call'],16):int(r['helper'],16) for r in json.loads((OUT/'stack-solver-helper-calls.json').read_text())}
counts={int(r['call'],16):r['expected_cleanup'] for r in json.loads((OUT/'stack-solver-calls.json').read_text())}
md=Cs(CS_ARCH_X86,CS_MODE_32)
virtual=re.compile(r'dword ptr \[(e(?:ax|bx|cx|dx|si|di)) \+ (0x[0-9a-f]+)\]$')
registers={'eax','ebx','ecx','edx','esi','edi'}

def checked_call(code,j,incoming):
    if j<6:return None
    k=j-1
    while k>=max(0,j-24) and code[k][2]!='call':k-=1
    if k<0 or code[k][2]!='call':return None
    call=code[k];match=virtual.fullmatch(call[3])
    if not match:return None
    # HRESULT checks also load the helper between pushes or zero a comparison register.
    status={'eax'};guards=[];pushes=[];signed_test=False;first_push=None
    for a,n,m,op in code[k+1:j]:
        operands=op.split(', ')
        if m=='mov':
            if len(operands)!=2 or operands[0] not in registers:return None
            dst,src=operands;copied=src in status
            status.discard(dst)
            if copied:status.add(dst)
        elif m=='xor' and len(operands)==2 and operands[0]==operands[1] and operands[0] in registers:
            status.discard(operands[0]);signed_test=False
        elif m in ('cmp','test'):
            if len(operands)!=2:return None
            left,right=operands
            signed_test=(left in status and ((m=='test' and right==left) or (m=='cmp' and (right=='0' or right in registers))))
        elif m=='fnclex':pass
        elif m in ('jge','jns'):
            target=int(op,0);end=code[j][0]+code[j][1]
            if pushes or not signed_test or not end<=target<=end+16:return None
            if target not in {i[0] for i in code[j+1:j+8]}:return None
            guards.append(a)
        elif m=='push':
            if first_push is None:first_push=a
            pushes.append((op,op in status))
        else:return None
    if len(pushes)!=4 or len(guards)!=1:return None
    try:slot=int(pushes[0][0],0);iid=int(pushes[1][0],0)
    except ValueError:return None
    if slot<12 or slot%4 or int(match.group(2),0)!=slot:return None
    if pushes[2][0] not in registers or not pushes[3][1]:return None
    # A shared error block may enter at its first push; each admitted path still
    # establishes all four arguments from its own returned status.
    if any(incoming.get(i[0]) and i[0]!=first_push for i in code[k+1:j+1]):return None
    if not 0x400000<=iid<0x1187000-16:return None
    raw=binary[iid-0x400000:iid-0x400000+16]
    # A null IID does not identify an interface and must never unite unrelated calls.
    if raw==bytes(16):return None
    return dict(call=hex(call[0]),slot=slot,iid_address=hex(iid),iid=str(uuid.UUID(bytes_le=raw)),
                instruction=binary[call[0]-0x400000:call[0]-0x400000+call[1]].hex(),
                check_call=hex(code[j][0]),check_bytes=binary[call[0]-0x400000:code[j][0]+code[j][1]-0x400000].hex())

calls=[]
for row in rows:
    start,end=int(row['function'],16),int(row['end'],16)
    code=list(md.disasm_lite(binary[start-0x400000:end-0x400000],start));incoming={}
    for a,n,m,op in code:
        if m.startswith('j') and op.startswith('0x'):incoming.setdefault(int(op,16),[]).append(a)
    for j,(a,n,m,op) in enumerate(code):
        if m!='call' or not (op=='dword ptr [0x4010a0]' or helpers.get(a)==0x4010a0):continue
        proof=checked_call(code,j,incoming)
        if proof:calls.append(dict(function=hex(start),body_sha256=row['body_sha256'],**proof))
    by_address={i[0]:j for j,i in enumerate(code)}
    for k,call in enumerate(code):
        if call[2]!='call' or not virtual.fullmatch(call[3]):continue
        # Follow only the error fallthrough, allowing forward jumps into a
        # shared HRESULT block. Other calls or control transfers reject it.
        path=[call];cursor=call[0]+call[1];seen={call[0]};jumps=[]
        for _ in range(24):
            if cursor not in by_address or cursor in seen:break
            seen.add(cursor);position=by_address[cursor];i=code[position]
            if i[2]=='jmp':
                try:target=int(i[3],0)
                except ValueError:break
                if target<=cursor:break
                jumps.append(i);cursor=target;continue
            path.append(i)
            if i[2]=='call':
                if jumps and (i[3]=='dword ptr [0x4010a0]' or helpers.get(i[0])==0x4010a0):
                    proof=checked_call(path+code[position+1:position+8],len(path)-1,incoming)
                    if proof:
                        proof['check_path']=[dict(address=hex(a),bytes=binary[a-0x400000:a+n-0x400000].hex()) for a,n,_,_ in sorted(path+jumps)]
                        calls.append(dict(function=hex(start),body_sha256=row['body_sha256'],**proof))
                break
            if i[2].startswith('j') and i[2] not in ('jge','jns'):break
            cursor=i[0]+i[1]
unique={}
for r in calls:
    if r['call'] in unique:assert (r['iid'],r['slot'])==(unique[r['call']]['iid'],unique[r['call']]['slot'])
    unique[r['call']]=r
calls=list(unique.values())
facts={}
for r in calls:
    count=counts.get(int(r['call'],16))
    if count is None:continue
    key=(r['iid'],r['slot'])
    if key not in facts:facts[key]=dict(iid=key[0],slot=key[1],expected_cleanup=count,proofs=[])
    assert facts[key]['expected_cleanup']==count,(key,facts[key],r,count)
    facts[key]['proofs'].append(r['call'])
reference=ROOT/'analysis/initial/evidence/vb6-standard-interface-abis.json'
if reference.exists():
    for r in json.loads(reference.read_text())['methods']:
        key=(r['iid'],r['slot'])
        if key in facts:
            assert facts[key]['expected_cleanup']==r['expected_cleanup'],(r,facts[key])
            facts[key]['reference_method']=r['method']
        else:
            facts[key]=dict(r,proofs=[],source='vb6-standard-interface-abis.json')
propagated=[dict(r,expected_cleanup=facts[(r['iid'],r['slot'])]['expected_cleanup'],proof='same_interface_slot') for r in calls if (r['iid'],r['slot']) in facts]
# Real two-argument call, and the all-zero unknown IID, exercise both admission paths.
assert any(r['call']=='0xccf9cc' and r['iid']=='33ad4ed1-6699-11cf-b70c-00aa0060d393' for r in calls)
assert not any(r['iid']=='00000000-0000-0000-0000-000000000000' for r in calls)
assert any(r['call']=='0x658ac2' and r['slot']==0x54 for r in calls)
assert any(r['call']=='0x84131e' and r['slot']==0x2b0 for r in calls)
assert all(any(r['call']==ea and r['slot']==0x54 for r in calls) for ea in ('0x67640f','0x6764fb'))
# Reject status clobbers and alternate entry into the proof sequence.
sample=list(md.disasm_lite(binary[0x658ac2-0x400000:0x658ae4-0x400000],0x658ac2))
j=next(n for n,i in enumerate(sample) if i[0]==0x658ada)
assert checked_call(sample,j,{}) is not None
assert checked_call(sample,j,{0x658acd:[0x1234]}) is None
bad=list(sample);bad[1]=(bad[1][0],bad[1][1],'xor','eax, eax')
assert checked_call(bad,j,{}) is None
(OUT/'interface-calls.json').write_text(json.dumps(calls,indent=2)+'\n')
(OUT/'interface-method-cleanups.json').write_text(json.dumps(list(facts.values()),indent=2)+'\n')
(OUT/'interface-proven-calls.json').write_text(json.dumps(propagated,indent=2)+'\n')
print(dict(identified_calls=len(calls),method_signatures=len(facts),proven_calls=len(propagated)))
