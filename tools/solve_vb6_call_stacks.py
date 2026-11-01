"""Infer only uniquely constrained COM call cleanup from native stack flow.

Track possible pending argument depths after the verified AddRef prologue.
Unknown calls may consume any supplied stack words; proven COM calls must
consume at least their this pointer. Keep only paths reaching the verified
Release epilogue with no pending arguments. Ambiguity never becomes a type.
"""
import collections
import hashlib
import json
import struct
import sys
from pathlib import Path

from capstone import Cs, CS_ARCH_X86, CS_MODE_32
from capstone.x86 import X86_OP_REG, X86_OP_IMM, X86_OP_MEM, X86_REG_ESP

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'analysis/vb6-class-flow'
OUT.mkdir(exist_ok=True)
BASE = ROOT / 'analysis/vb6-full2'
HELPERS_ONLY = sys.argv[1:] == ['--helpers-only']
assert not sys.argv[1:] or HELPERS_ONLY
LIMIT = 128  # Larger depths share an unbounded bucket and cannot prove a call's cleanup.
MASK = (1 << (LIMIT + 1)) - 1
OVERFLOW = 1 << (LIMIT + 1)
ALL_DEPTHS = MASK | OVERFLOW


def intersect(left, right):
    return {key:value for key,value in left.items() if right.get(key)==value}


assert intersect({'esi':1,'eax':2},{'esi':1,'eax':3}) == {'esi':1}
assert intersect({'esi':1},{}) == {}


def register_key(md, reg):
    name = md.reg_name(reg)
    for full, aliases in [('eax',('eax','ax','al','ah')),('ebx',('ebx','bx','bl','bh')),
                          ('ecx',('ecx','cx','cl','ch')),('edx',('edx','dx','dl','dh')),
                          ('esi',('esi','si')),('edi',('edi','di')),('ebp',('ebp','bp')),
                          ('esp',('esp','sp'))]:
        if name in aliases:
            return full
    return name


def runtime_thunk_helper(image, address, helpers):
    offset = address - 0x400000
    if offset < 0 or offset + 6 > len(image) or image[offset:offset+2] != b'\xff\x25':
        return None
    target = struct.unpack_from('<I', image, offset+2)[0]
    return target if target in helpers else None


def register_helpers(md, instructions, nodes, entry, helpers):
    """Must-analysis: retain an imported target only if every incoming path agrees."""
    states = {entry:{}}
    queue = collections.deque([entry])
    while queue:
        ea = queue.popleft()
        if ea not in instructions:
            continue
        i = instructions[ea]
        before = states[ea]
        after = dict(before)
        if i.mnemonic=='call':
            for key in ('eax','ecx','edx'):
                after.pop(key,None)
        else:
            _, written = i.regs_access()
            for reg in written:
                after.pop(register_key(md,reg),None)
            if i.mnemonic=='mov' and i.operands[0].type==X86_OP_REG and i.operands[0].size==4:
                source = i.operands[1]
                value = None
                if source.type==X86_OP_MEM and not source.mem.base and not source.mem.index and source.mem.disp in helpers:
                    value = source.mem.disp
                elif source.type==X86_OP_REG and source.size==4:
                    value = before.get(register_key(md,source.reg))
                if value is not None:
                    after[register_key(md,i.operands[0].reg)] = value
        for target in nodes[ea][0]:
            joined = intersect(states[target],after) if target in states else dict(after)
            if target not in states or joined != states[target]:
                states[target] = joined
                queue.append(target)
    resolved = {}
    for ea, state in states.items():
        i = instructions.get(ea)
        if i is None or i.mnemonic!='call':
            continue
        op = i.operands[0]
        if op.type==X86_OP_REG:
            helper = state.get(register_key(md,op.reg))
        elif op.type==X86_OP_MEM and not op.mem.base and not op.mem.index:
            helper = op.mem.disp
        else:
            helper = None
        if helper in helpers:
            resolved[ea] = helper
    return resolved


def private_frame_spills(md, instructions):
    """Track only fixed compiler spill words whose addresses never escape.

    Spill words must lie below every address-taken local, outside the regions
    that normal argument pointers can address. Copying EBP or forming an
    indexed frame address disables this evidence altogether.
    """
    candidates=set();addressed=[]
    for i in instructions.values():
        for op in i.operands:
            if op.type==X86_OP_REG and md.reg_name(op.reg)=='ebp' and op.access & 1:
                return set()
            if op.type!=X86_OP_MEM or md.reg_name(op.mem.base)!='ebp':continue
            if op.mem.index or op.mem.segment:return set()
            offset=op.mem.disp
            if i.mnemonic=='lea':addressed.append(offset)
            elif i.mnemonic=='mov' and op.size==4 and offset<0:candidates.add(offset)
    return {slot for slot in candidates if not addressed or slot+4<=min(addressed)}


def this_calls(md, instructions, nodes, entry, owner, prologue, getters=None, helpers=None, instances=None, preserved_helpers=()):
    """Follow only the verified native this argument and its vtable, across joins."""
    identity = ('this', owner)
    getters=getters or {};helpers=helpers or {};instances=instances or {}
    spills=private_frame_spills(md,instructions)
    def transfer(i, before):
        after = dict(before)
        ops = i.operands
        if i.mnemonic == 'call':
            returned=None;op=ops[0]
            if op.type==X86_OP_MEM and not op.mem.index:
                base=before.get(register_key(md,op.mem.base))
                if base and base[0]=='vtable' and (base[1],op.mem.disp) in getters:
                    returned=('control',getters[(base[1],op.mem.disp)])
            helper=helpers.get(i.address)
            if op.type==X86_OP_MEM and not op.mem.base and not op.mem.index:helper=op.mem.disp
            if helper in (0x4010e4,0x4010ec):
                value=before.get('stack_second')
                if value and value[0]=='control':returned=value
            if helper not in preserved_helpers:
                for key in ('eax', 'ecx', 'edx'):
                    after.pop(key, None)
            after.pop('stack_top',None);after.pop('stack_second',None)
            if returned is not None:after['eax']=returned
            return after
        for reg in i.regs_access()[1]:
            after.pop(register_key(md, reg), None)
            if (i.address >= entry and register_key(md, reg) == 'ebp'
                    and not (i.address == entry + 1 and bytes(i.bytes) == b'\x8b\xec')):
                after.pop('argument_this', None)
        for op in ops:
            if op.type==X86_OP_MEM and md.reg_name(op.mem.base)=='ebp' and op.access & 2:
                for slot in spills:
                    if op.mem.disp<slot+4 and slot<op.mem.disp+op.size:
                        after.pop(('frame',slot),None)
        if i.mnemonic == 'mov' and len(ops) == 2:
            dst, src = ops
            value = None
            if src.type == X86_OP_REG and src.size == 4:
                value = before.get(register_key(md, src.reg))
            elif src.type == X86_OP_MEM and not src.mem.index and not src.mem.segment:
                base = register_key(md, src.mem.base)
                if base == 'ebp' and src.mem.disp == 8:
                    value = before.get('argument_this')
                elif base == 'ebp' and src.size==4 and src.mem.disp in spills:
                    value = before.get(('frame',src.mem.disp))
                elif not src.mem.base and src.mem.disp in instances:
                    value = ('this',instances[src.mem.disp])
                elif src.mem.disp == 0 and before.get(base,())[0:1] == ('this',):
                    value = ('vtable',before[base][1])
                elif src.mem.disp == 0 and before.get(base,())[0:1] == ('control',):
                    value = ('control_vtable',before[base][1])
            if dst.type == X86_OP_REG and dst.size == 4 and value is not None:
                after[register_key(md, dst.reg)] = value
            elif dst.type==X86_OP_MEM and md.reg_name(dst.mem.base)=='ebp' and dst.size==4 and dst.mem.disp in spills and value is not None:
                after[('frame',dst.mem.disp)]=value
            elif dst.type == X86_OP_MEM and md.reg_name(dst.mem.base) == 'ebp' and not dst.mem.index and dst.mem.disp == 8:
                after.pop('argument_this', None)
                if value is not None:
                    after['argument_this'] = value
        elif i.mnemonic == 'and' and ops[0].type == X86_OP_REG and ops[1].type == X86_OP_IMM:
            key = register_key(md, ops[0].reg)
            if before.get(key,())[0:1] == ('this',) and ops[1].imm & ((1 << (8*ops[0].size))-1) == (1 << (8*ops[0].size))-2:
                after[key] = before[key]
        if i.mnemonic=='push':
            value=before.get('stack_top');after.pop('stack_second',None)
            if value is not None:after['stack_second']=value
            value=before.get(register_key(md,ops[0].reg)) if ops[0].type==X86_OP_REG else None
            after.pop('stack_top',None)
            if value is not None:after['stack_top']=value
        elif i.mnemonic=='pop' or (ops and ops[0].type==X86_OP_REG and ops[0].reg==X86_REG_ESP and i.mnemonic not in ('cmp','test')):
            after.pop('stack_top',None);after.pop('stack_second',None)
        return after
    initial = {'argument_this': identity} if owner is not None else {}
    for i in prologue:
        initial = transfer(i, initial)
    states = {entry: initial}
    queue = collections.deque([entry])
    while queue:
        ea = queue.popleft()
        if ea not in instructions:
            continue
        after = transfer(instructions[ea], states[ea])
        for target in nodes[ea][0]:
            joined = intersect(states[target], after) if target in states else dict(after)
            if target not in states or joined != states[target]:
                states[target] = joined
                queue.append(target)
    result = {}
    for ea, state in states.items():
        i = instructions.get(ea)
        if i is None or i.mnemonic != 'call':
            continue
        op = i.operands[0]
        if op.type == X86_OP_MEM and not op.mem.index and op.mem.disp >= 12 and op.mem.disp % 4 == 0:
            base=state.get(register_key(md,op.mem.base))
            if base and base[0]=='vtable':result[ea]=(base[1],op.mem.disp)
            if base and base[0]=='control_vtable':
                result[ea]=('vb6_control_array' if base[1].startswith('array:') else base[1],op.mem.disp)
    return result


def private_stack_window(md, row, image):
    """Bracket a private VB6 body's argument stack outside its fixed frame."""
    if 'prologue_bytes' not in row:return None
    start,fs=int(row['function'],16),int(row['epilogue_address'],16)
    head=list(md.disasm(image[start-0x400000:start+80-0x400000],start))
    entries=[i.address+i.size for j,i in enumerate(head)
             if bytes(i.bytes)==b'\x89\x65\xf8' and j>=3
             and [bytes(p.bytes) for p in head[j-3:j]]==[b'\x53',b'\x56',b'\x57']]
    if len(entries)!=1:return None
    tail=image[fs-64-0x400000:fs-0x400000];stops=[]
    for offset in range(len(tail)-1):
        if tail[offset:offset+2]!=b'\x5f\x5e':continue
        address=fs-64+offset
        suffix=list(md.disasm(tail[offset+2:],address+2))
        if not suffix or suffix[-1].address+suffix[-1].size!=fs:continue
        if any(i.mnemonic.startswith(('j','call','ret','push','pop')) or
               X86_REG_ESP in i.regs_access()[1] for i in suffix):continue
        stops.append(address)
    if len(stops)!=1:return None
    return dict(entry=hex(entries[0]),stop=hex(stops[0]),
                frame_bytes=image[start-0x400000:entries[0]-0x400000].hex(),
                tail_bytes=image[stops[0]-0x400000:fs+7-0x400000].hex())


def switch_successors(md, instructions, image):
    """Recognize range-checked native jump tables, including byte-index tables."""
    addresses = {i.address for i in instructions}
    incoming = collections.defaultdict(set)
    for i in instructions:
        if (i.mnemonic.startswith('j') or i.mnemonic == 'push') and i.operands[0].type == X86_OP_IMM:
            incoming[i.operands[0].imm].add(i.address)
    found = {}
    for pos, jump in enumerate(instructions):
        op = jump.operands[0] if jump.operands else None
        if jump.mnemonic != 'jmp' or op.type != X86_OP_MEM or op.mem.base or op.mem.segment or not op.mem.index or op.mem.scale != 4:
            continue
        for n in range(max(0,pos-32),pos-1):
            cmp = instructions[n]
            if cmp.mnemonic != 'cmp' or cmp.operands[0].type not in (X86_OP_REG,X86_OP_MEM) or cmp.operands[0].size != 4 or cmp.operands[1].type != X86_OP_IMM:
                continue
            limit = cmp.operands[1].imm
            if not 0 <= limit <= 4095:
                continue
            tail = instructions[n+1:pos]
            while cmp.operands[0].type == X86_OP_REG and tail and tail[0].mnemonic == 'mov' and tail[0].operands[0].type == X86_OP_MEM:
                tail = tail[1:]
            if not tail or tail[0].mnemonic != 'ja':
                continue
            guard = tail[0]
            if guard.operands[0].imm not in addresses or cmp.address < guard.operands[0].imm <= jump.address:
                continue
            # No alternate entry may bypass the range check or the index setup.
            if any(incoming[i.address] for i in instructions[n+1:pos+1]):
                continue
            rest = tail[1:]
            index = register_key(md,op.mem.index)
            if cmp.operands[0].type == X86_OP_MEM:
                memory = cmp.operands[0].mem
                if not rest or md.reg_name(memory.base) != 'ebp' or memory.index or memory.segment:
                    continue
                load = rest[0]
                if load.mnemonic != 'mov' or load.operands[0].type != X86_OP_REG or load.operands[0].size != 4 or load.operands[1].type != X86_OP_MEM:
                    continue
                source = load.operands[1].mem
                if (source.base,source.index,source.disp,source.segment) != (memory.base,0,memory.disp,0):
                    continue
                checked = register_key(md,load.operands[0].reg)
                rest = rest[1:]
            else:
                checked = register_key(md,cmp.operands[0].reg)
            indices = list(range(limit+1))
            byte_table = None
            if rest:
                if len(rest) != 2:
                    continue
                zero, load = rest
                if zero.mnemonic != 'xor' or any(o.type != X86_OP_REG or register_key(md,o.reg) != index or o.size != 4 for o in zero.operands):
                    continue
                if load.mnemonic != 'mov' or load.operands[0].type != X86_OP_REG or load.operands[0].size != 1 or md.reg_name(load.operands[0].reg) not in ('al','bl','cl','dl') or register_key(md,load.operands[0].reg) != index:
                    continue
                src = load.operands[1]
                if src.type != X86_OP_MEM or src.mem.index or src.mem.segment or index == checked or register_key(md,src.mem.base) != checked:
                    continue
                byte_table = src.mem.disp
                offset = byte_table-0x400000
                if not 0 <= offset <= len(image)-limit-1:
                    continue
                indices = list(image[offset:offset+limit+1])
            elif index != checked:
                continue
            table = op.mem.disp
            offsets = [table+4*k-0x400000 for k in indices]
            if any(a < 0 or a+4 > len(image) for a in offsets):
                continue
            targets = sorted({struct.unpack_from('<I',image,a)[0] for a in offsets})
            if not targets or any(t not in addresses for t in targets):
                continue
            found[jump.address] = dict(targets=targets,guard=hex(guard.address),limit=limit,table=hex(table),byte_table=hex(byte_table) if byte_table else None)
            break
    return found


def forward(bits, delta, minimum):
    if minimum is not None:
        if bits & OVERFLOW:
            return ALL_DEPTHS
        maximum = bits.bit_length() - 1 - minimum
        return (1 << (maximum + 1)) - 1 if maximum >= 0 else 0
    finite = bits & MASK
    if delta >= 0:
        shifted = finite << delta
        return (shifted & MASK) | (OVERFLOW if shifted & ~MASK or bits & OVERFLOW else 0)
    result = finite >> -delta
    if bits & OVERFLOW:
        smallest = max(0,LIMIT+1+delta)
        result |= ALL_DEPTHS ^ ((1 << smallest)-1)
    return result


def backward(bits, delta, minimum):
    if minimum is not None:
        if not bits:
            return 0
        smallest = min(LIMIT+1,(bits & -bits).bit_length()-1+minimum)
        return ALL_DEPTHS ^ ((1 << smallest) - 1)
    return forward(bits,-delta,None)


def solve(nodes, start, stop):
    """nodes[ea] = (successors, fixed_delta_in_words, unknown_minimum)."""
    reached = {start: 1}
    queue = collections.deque([start])
    predecessors = collections.defaultdict(list)
    for ea, (successors, _, _) in nodes.items():
        for target in successors:
            predecessors[target].append(ea)
    overflow = False
    while queue:
        ea = queue.popleft()
        if ea == stop:
            continue
        successors, delta, minimum = nodes[ea]
        bits = reached[ea]
        output = forward(bits, delta, minimum)
        overflow |= bool(output & OVERFLOW)
        for target in successors:
            previous = reached.get(target, 0)
            if output | previous != previous:
                reached[target] = output | previous
                queue.append(target)
    if not reached.get(stop, 0) & 1:
        return {}, 'no_balanced_path'
    live = {stop: 1}
    queue = collections.deque([stop])
    while queue:
        target = queue.popleft()
        for ea in predecessors[target]:
            _, delta, minimum = nodes[ea]
            bits = backward(live[target], delta, minimum) & reached.get(ea, 0)
            previous = live.get(ea, 0)
            if bits | previous != previous:
                live[ea] = bits | previous
                queue.append(ea)
    unique = {}
    for ea, (successors, _, minimum) in nodes.items():
        if minimum is None or not live.get(ea, 0) or live[ea] & OVERFLOW:
            continue
        outputs = 0
        for target in successors:
            outputs |= live.get(target, 0)
        possibilities = set()
        for depth in range(LIMIT + 1):
            if not live[ea] >> depth & 1:
                continue
            valid = outputs & ((1 << (depth - minimum + 1)) - 1) if depth >= minimum else 0
            while valid:
                bit = valid & -valid
                possibilities.add(depth - (bit.bit_length() - 1))
                valid ^= bit
        if len(possibilities) == 1:
            unique[ea] = possibilities.pop() * 4
    return unique, 'solved_with_unbounded_paths' if overflow else 'solved'


def repeated_method_cleanup(nodes, unknowns, start, stop):
    """Solve one shared ABI only when its maximum possible stack depth is finite."""
    reached={start:1};queue=collections.deque([start]);maximum=0
    while queue:
        ea=queue.popleft()
        if ea==stop:continue
        successors,delta,minimum=nodes[ea]
        bits=reached[ea]
        maximum=max(maximum,bits.bit_length()-1)
        output=forward(bits,0 if minimum is not None else delta,None)
        if output&OVERFLOW:return None
        for target in successors:
            previous=reached.get(target,0)
            if output|previous!=previous:
                reached[target]=output|previous;queue.append(target)
    possible=[]
    for words in range(1,maximum+1):
        trial=dict(nodes)
        for ea in unknowns:trial[ea]=(nodes[ea][0],-words,None)
        _,status=solve(trial,start,stop)
        if status!='no_balanced_path':possible.append(words)
        if len(possible)>1:return None
    return possible[0]*4 if len(possible)==1 else None


assert repeated_method_cleanup({0:([1],18,None),1:([2],None,1),2:([3],None,1),3:([],0,None)},[1,2],0,3)==36
assert repeated_method_cleanup({0:([0,1],1,None),1:([2],None,1),2:([3],None,1),3:([],0,None)},[1,2],0,3) is None
assert repeated_method_cleanup({0:([1,2],4,None),1:([2],None,1),2:([3],None,1),3:([],0,None)},[1,2],0,3) is None


def compact(nodes, start, stop):
    """Discard straight-line instructions that cannot change argument depth."""
    keep={ea for ea,(targets,delta,minimum) in nodes.items() if len(targets)!=1 or delta or minimum is not None}|{start,stop}
    result={}
    for ea in keep:
        targets,delta,minimum=nodes[ea];short=[]
        for target in targets:
            seen=set()
            while target not in keep and target not in seen:
                seen.add(target);target=nodes[target][0][0]
            if target in seen:
                # Preserve a non-terminating zero-effect loop as a self-loop node.
                result[target]=([target],0,None)
            short.append(target)
        result[ea]=(short,delta,minimum)
    return result


# Unique one/two-word cleanup; nested known helper arguments; ambiguous calls.
assert solve({0:([1],1,None),1:([2],0,1),2:([],0,None)},0,2)[0] == {1:4}
assert solve({0:([1],2,None),1:([2],0,1),2:([],0,None)},0,2)[0] == {1:8}
assert solve({0:([1],2,None),1:([2],-1,None),2:([3],0,1),3:([],0,None)},0,3)[0] == {2:4}
assert solve({0:([1],3,None),1:([2],0,1),2:([3],0,1),3:([],0,None)},0,3)[0] == {}
assert solve({0:([1],3,None),1:([2],0,1),2:([3],-2,None),3:([],0,None)},0,3)[0] == {1:4}
assert solve({0:([1,2],1,None),1:([3],0,1),2:([3],-1,None),3:([],0,None)},0,3)[0] == {1:4}
assert solve({0:([1],1,None),1:([2],0,1),2:([3],2,None),3:([4],0,0),
              4:([2,5],0,None),5:([],0,None)},0,5)[0] == {1:4}
assert forward(OVERFLOW,-1,None) == OVERFLOW | (1 << LIMIT)
assert backward(1,0,0) == ALL_DEPTHS
assert solve(compact({0:([1],1,None),1:([2],0,None),2:([3],0,1),3:([],0,None)},0,3),0,3)[0]=={2:4}

binary = (ROOT/'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(binary).hexdigest() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
rows = json.loads((ROOT/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
bounds = {int(r['function'],16):r for r in rows}
extra_bounds = json.loads((ROOT/'analysis/initial/evidence/vb6-extra-procedures.json').read_text())
assert all(not r['unsupported'] and r['purged'] is not None for r in extra_bounds)
bounds.update({int(r['function'],16):r for r in extra_bounds})
rows.extend(dict(r,epilogue_address=r['end']) for r in extra_bounds)
objects = {int(r['function'],16):r for r in json.loads((ROOT/'analysis/initial/evidence/vb6-all-object-prologues.json').read_text())}
known = {int(r['call'],16):r['expected_cleanup'] for r in json.loads((BASE/'helper-call-audit.json').read_text())}
known.update({int(r['call'],16):r['expected_cleanup'] for r in json.loads((BASE/'map-repairs.json').read_text())['calls']})
owners = {int(f['function'],16):o['index'] for o in json.loads((ROOT/'analysis/initial/evidence/vb6-objects.json').read_text())['objects'] for f in o.get('functions',[])}
api_cleanup={int(r['function'],16):r['expected_cleanup'] for r in json.loads((ROOT/'analysis/initial/evidence/vb6-api-thunks.json').read_text())}
class_facts = OUT/'class-method-cleanups.json'
prior_facts = json.loads(class_facts.read_text()) if class_facts.exists() else []
getter_records=json.loads((ROOT/'analysis/initial/evidence/vb6-control-getters.json').read_text())['getters']
for r in getter_records:
    old=next((x for x in prior_facts if (x['object'],x['slot'])==(r['object'],r['slot'])),None)
    assert old is None or old['expected_cleanup']==4
    if old is None:prior_facts.append(dict(object=r['object'],slot=r['slot'],expected_cleanup=4,proofs=[dict(expected_cleanup=4,control_descriptor=r['descriptor'],proof=r['proof'])]))
method_cleanup = {(r['object'],r['slot']):r['expected_cleanup'] for r in prior_facts}
control_types={}
instance_path=ROOT/'analysis/initial/evidence/vb6-default-instances.json'
instances={int(r['address'],16):r['object'] for r in json.loads(instance_path.read_text())} if instance_path.exists() else {}
standard_path=ROOT/'analysis/initial/evidence/vb6-standard-interface-abis.json'
if standard_path.exists():
    standard=json.loads(standard_path.read_text())['methods']
    standard_iids={r['iid'] for r in standard}
    for r in standard:method_cleanup[('iid:'+r['iid'],r['slot'])]=r['expected_cleanup']
    for form in json.loads((ROOT/'analysis/initial/evidence/vb6-objects.json').read_text())['objects']:
        if form.get('form_control',{}).get('event_iid')!='33ad4f3a-6699-11cf-b70c-00aa0060d393':continue
        for r in standard:
            if r['interface']!='_Form':continue
            key=(form['index'],r['slot'])
            assert key not in method_cleanup or method_cleanup[key]==r['expected_cleanup']
            method_cleanup[key]=r['expected_cleanup']
    for r in getter_records:
        event=r.get('event_iid','');parts=event.split('-',1)
        if len(parts)!=2:continue
        for delta,prefix in [(1,'iid:'),(2,'array:')]:
            iid=f'{int(parts[0],16)-delta:08x}-'+parts[1]
            if iid in standard_iids:control_types[(r['object'],r['slot'])]=prefix+iid
known.update({int(r['call'],16):4 for r in json.loads((ROOT/'analysis/vb6-validated/com-repairs.json').read_text())})
interface_path = OUT/'interface-proven-calls.json'
interface_calls = json.loads(interface_path.read_text()) if interface_path.exists() else []
for r in interface_calls:
    ea = int(r['call'],16)
    assert ea not in known or known[ea] == r['expected_cleanup']
    known[ea] = r['expected_cleanup']
helper_cleanup = {int(k,16):v for k,v in json.loads((ROOT/'analysis/initial/evidence/vb6-stack-cleanup.json').read_text()).items()}
preserved_helpers = {int(r['address'],16) for r in json.loads((ROOT/'analysis/initial/evidence/vb6-extra-types.json').read_text())
                     if '__spoils<>' in r['declaration'] and '*)@<st0>' in r['declaration']}
# Additional native RET counts are recorded in vb-recurrence-helpers.asm.
helper_cleanup.update({0x401220:8,0x4010cc:24,0x4012d8:12})
for start, obj in objects.items():
    known[int(obj['call'],16)] = 4
    known[int(bounds[start]['end'],16)-25] = 4
md = Cs(CS_ARCH_X86, CS_MODE_32)
md.detail = True
# Register-target checks cover preserved/volatile registers, partial writes and joins.
sample = list(md.disasm(bytes.fromhex('a12010400089c3ffd3ffd0ffd3'),0))
sample_nodes = {i.address:([i.address+i.size],0,None) for i in sample}
assert register_helpers(md,{i.address:i for i in sample},sample_nodes,0,{0x401020:0}) == {7:0x401020,11:0x401020}
sample = list(md.disasm(bytes.fromhex('a120104000b000ffd0'),0))
sample_nodes = {i.address:([i.address+i.size],0,None) for i in sample}
assert register_helpers(md,{i.address:i for i in sample},sample_nodes,0,{0x401020:0}) == {}
sample = list(md.disasm(bytes.fromhex('a1201040007407a118104000eb05a124104000ffd0'),0))
sample_nodes = {0:([5],0,None),5:([7,14],0,None),7:([12],0,None),12:([19],0,None),14:([19],0,None),19:([21],0,None)}
assert register_helpers(md,{i.address:i for i in sample},sample_nodes,0,{0x401020:0,0x401018:0,0x401024:0}) == {}
sample = list(md.disasm(bytes.fromhex('8b352010400074029090ffd6'),0))
sample_nodes = {0:([6],0,None),6:([8,10],0,None),8:([9],0,None),9:([10],0,None),10:([12],0,None)}
assert register_helpers(md,{i.address:i for i in sample},sample_nodes,0,{0x401020:0}) == {10:0x401020}
sample = list(md.disasm(bytes.fromhex('8b75088b06ff9010030000'),0))
sample_nodes = {i.address:([i.address+i.size],0,None) for i in sample}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[]) == {5:(7,0x310)}
sample = list(md.disasm(bytes.fromhex('8b75088b0689d0ff9010030000'),0))
sample_nodes = {i.address:([i.address+i.size],0,None) for i in sample}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[]) == {}
# Proven x87-only helpers preserve a previously loaded vtable register.
sample = list(md.disasm(bytes.fromhex('8b75088b06e80000000056ff9074000000'),0))
sample_nodes = {i.address:([i.address+i.size],0,None) for i in sample}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[],helpers={5:0x4010b0},preserved_helpers=preserved_helpers)=={11:(7,0x74)}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[],helpers={5:0x401288},preserved_helpers=preserved_helpers)=={}
# Only unaddressed spill words survive calls; partial writes and escapes kill them.
for middle,expected in [('',{17:(7,0x74)}),('c645a000',{}),('8d55a0',{}),('8d559c',{}),('8bd5',{})]:
    sample=list(md.disasm(bytes.fromhex('8b75088b068945a0e800000000'+middle+'8b4da056ff5174'),0))
    sample_nodes={i.address:([i.address+i.size],0,None) for i in sample}
    assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[])==expected
# Private procedure baseline excludes its allocation and saved registers.
window=private_stack_window(md,bounds[0xb0a030],binary)
assert window['entry']=='0xb0a052' and window['stop']=='0xb0a368'
assert private_stack_window(md,bounds[0x10b0a30],binary) is None
sample=list(md.disasm(bytes.fromhex('8b75088b0656ff9010030000508d4de851ff15e410400089c78b1757ff5240'),0))
sample_nodes={i.address:([i.address+i.size],0,None) for i in sample}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[],{(7,0x310):'array:test'})=={6:(7,0x310),28:('vb6_control_array',0x40)}
sample=list(md.disasm(bytes.fromhex('8b75088b0656ff9010030000538d4de851ff15e410400089c78b1757ff5240'),0))
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[],{(7,0x310):'array:test'})=={6:(7,0x310)}
sample=list(md.disasm(bytes.fromhex('a1b49018018b1050ff9210030000'),0))
sample_nodes={i.address:([i.address+i.size],0,None) for i in sample}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,None,[],instances={0x11890b4:20})=={8:(20,0x310)}
# A private form method establishes its EBP frame before reading the hidden this.
sample = list(md.disasm(bytes.fromhex('558bec8b75088b0656ff9010030000'),0))
sample_nodes = {i.address:([i.address+i.size],0,None) for i in sample}
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[]) == {9:(7,0x310)}
sample = list(md.disasm(bytes.fromhex('558be98b75088b0656ff9010030000'),0))
assert this_calls(md,{i.address:i for i in sample},sample_nodes,0,7,[]) == {}
# Both compiler table forms have byte-verified bounds; an alternate entry rejects them.
sample = list(md.disasm(binary[0x4ce250-0x400000:0x4ce434-0x400000],0x4ce250))
assert switch_successors(md,sample,binary)[0x4ce2f3]['limit'] == 4
sample = list(md.disasm(binary[0x4cafe0-0x400000:0x4cb180-0x400000],0x4cafe0))
assert switch_successors(md,sample,binary)[0x4cb051]['byte_table'] == '0x4cb190'
assert runtime_thunk_helper(binary,0x4171a4,helper_cleanup)==0x40104c
assert runtime_thunk_helper(binary,0x417198,helper_cleanup)==0x4010b0
assert runtime_thunk_helper(binary,0x4171a5,helper_cleanup) is None
assert runtime_thunk_helper(binary,0x4171a4,{}) is None
intruder = list(md.disasm(bytes.fromhex('e9')+struct.pack('<i',0x4cb051-0x400005),0x400000))
assert 0x4cb051 not in switch_successors(md,intruder+sample,binary)
results, calls, helper_calls, owned_calls, switches = [], [], [], [], []
private_windows=[]
calls.extend(interface_calls)
graphs=[]
for row in rows:
    start = int(row['function'],16)
    obj = objects.get(start)
    end = int(row['end'],16)
    window=private_stack_window(md,row,binary) if obj is None else None
    entry = int(obj['call'],16)+3 if obj else int(window['entry'],16) if window else start
    stop = end-22 if obj else int(window['stop'],16) if window else int(row['epilogue_address'],16)
    if window:private_windows.append(dict(function=row['function'],body_sha256=row['body_sha256'],**window))
    instructions = list(md.disasm(binary[entry-0x400000:stop-0x400000],entry))
    by_address = {i.address:i for i in instructions}
    jump_tables = switch_successors(md,instructions,binary)
    switches.extend(dict(function=hex(start),jump=hex(ea),**proof) for ea,proof in jump_tables.items())
    if not instructions or instructions[-1].address+instructions[-1].size != stop:
        results.append(dict(function=hex(start),status='incomplete_decode'))
        continue
    continuations = {i.operands[0].imm for i in instructions if i.mnemonic=='push' and i.operands[0].type==X86_OP_IMM
                     and i.operands[0].imm in by_address}
    nodes, candidates, registers = {stop:([],0,None)}, {}, {}
    last_push = None
    unsupported = False
    for i in instructions:
        ea, m, ops = i.address, i.mnemonic, i.operands
        next_ea = ea+i.size
        successors, delta, minimum = [next_ea], 0, None
        if m == 'push':
            delta = 1
            last_push = registers.get(ops[0].reg, ('reg',ops[0].reg)) if ops[0].type==X86_OP_REG else None
        elif m == 'pop':
            delta = -1
        elif m in ('add','sub') and ops[0].type==X86_OP_REG and ops[0].reg==X86_REG_ESP:
            if ops[1].type != X86_OP_IMM or ops[1].imm % 4:
                unsupported = True
                break
            delta = ops[1].imm//4 * (1 if m=='sub' else -1)
        elif m == 'call':
            if ea in known:
                delta = -known[ea]//4
                assert known[ea]%4 == 0
            elif ops[0].type==X86_OP_IMM and ops[0].imm in bounds:
                delta = -bounds[ops[0].imm]['purged']//4
            elif ops[0].type==X86_OP_IMM and ops[0].imm in api_cleanup:
                delta = -api_cleanup[ops[0].imm]//4
            else:
                minimum = 0
                op = ops[0]
                if op.type==X86_OP_MEM and op.mem.base and not op.mem.index and op.mem.disp>=0 and op.mem.disp%4==0:
                    origin = registers.get(op.mem.base)
                    if last_push is not None and origin == ('memory',last_push,0):
                        minimum = 1
                        candidates[ea] = dict(call=hex(ea),function=hex(start),instruction=i.bytes.hex(),slot=op.mem.disp)
            last_push = None
            for name in ('eax','ecx','edx'):
                for key in list(registers):
                    if md.reg_name(key)==name:
                        registers[key] = ('clobber',ea,key)
        elif m == 'ret':
            successors, delta = sorted(continuations), -1
        elif m == 'jmp':
            if ops[0].type != X86_OP_IMM:
                if ea not in jump_tables:
                    unsupported = True
                    break
                successors = jump_tables[ea]['targets']
            else:
                successors = [ops[0].imm]
        elif m.startswith('j') or m.startswith('loop'):
            if ops[0].type != X86_OP_IMM:
                unsupported = True
                break
            successors.append(ops[0].imm)
        elif any(op.type==X86_OP_REG and op.reg==X86_REG_ESP for op in ops[:1]) and m not in ('cmp','test'):
            unsupported = True
            break
        if any(target not in by_address and target!=stop for target in successors):
            unsupported = True
            break
        nodes[ea] = (successors, delta, minimum)
        if m == 'mov' and ops[0].type==X86_OP_REG:
            source = ops[1]
            if source.type==X86_OP_REG:
                value = registers.get(source.reg,('reg',source.reg))
            elif source.type==X86_OP_MEM and source.mem.base and not source.mem.index:
                value = ('memory',registers.get(source.mem.base,('reg',source.mem.base)),source.mem.disp)
            else:
                value = ('new',ea)
            registers[ops[0].reg] = value
        elif m not in ('push','call'):
            _, written = i.regs_access()
            for reg in written:
                registers[reg] = ('new',ea,reg)
        if m.startswith('j') or m=='ret' or m.startswith('loop'):
            registers, last_push = {}, None
    if unsupported:
        results.append(dict(function=hex(start),status='unsupported_flow'))
        continue
    resolved = register_helpers(md,by_address,nodes,entry,helper_cleanup)
    for i in instructions:
        if i.mnemonic=='call' and i.operands[0].type==X86_OP_IMM:
            helper=runtime_thunk_helper(binary,i.operands[0].imm,helper_cleanup)
            if helper is not None:resolved[i.address]=helper
    for ea, helper in resolved.items():
        successors, _, _ = nodes[ea]
        nodes[ea] = (successors,-helper_cleanup[helper]//4,None)
        helper_calls.append(dict(function=hex(start),call=hex(ea),helper=hex(helper),
                                 expected_cleanup=helper_cleanup[helper],instruction=by_address[ea].bytes.hex()))
    if HELPERS_ONLY:
        continue
    # Form method links retain the hidden instance argument for private methods;
    # those methods omit AddRef. Standalone module procedures have no form owner.
    owner=owners.get(start)
    class_calls = this_calls(md,by_address,nodes,entry,owner,list(md.disasm(binary[start-0x400000:entry-0x400000],start)),control_types,resolved,instances,preserved_helpers)
    for ea, key in class_calls.items():
        owned_calls.append(dict(function=hex(start),call=hex(ea),object=key[0],slot=key[1],instruction=by_address[ea].bytes.hex()))
        if key in method_cleanup:
            nodes[ea] = (nodes[ea][0],-method_cleanup[key]//4,None)
            calls.append(dict(function=hex(start),call=hex(ea),slot=key[1],object=key[0],expected_cleanup=method_cleanup[key],instruction=by_address[ea].bytes.hex(),body_sha256=row['body_sha256'],proof='same_class_slot'))
    if obj is None and window is None:
        results.append(dict(function=hex(start),status='helpers_only',resolved_helpers=len(resolved)))
        continue
    nodes=compact(nodes,entry,stop)
    graphs.append(dict(row=row,nodes=nodes,entry=entry,stop=stop,candidates=candidates))
    unique, status = solve(nodes,entry,stop)
    proven = [dict(candidates[ea],expected_cleanup=count,body_sha256=row['body_sha256'])
              for ea,count in unique.items() if ea in candidates]
    calls.extend(proven)
    results.append(dict(function=hex(start),status=status,virtual_candidates=len(candidates),unique_virtual_calls=len(proven)))
    if len(results)%100==0:
        (OUT/'stack-solver-progress.json').write_text(json.dumps(dict(completed=len(results),total=len(rows),calls=len(calls)))+'\n')
if HELPERS_ONLY:
    (OUT/'stack-solver-helper-calls.json').write_text(json.dumps(helper_calls,indent=2)+'\n')
    print(dict(helper_signatures=len(helper_cleanup),calls=len(helper_calls)))
    raise SystemExit(0)
# Propagate newly proved method ABIs until no caller gains another constraint.
keys=collections.defaultdict(list)
for r in owned_calls:keys[int(r['call'],16)].append((r['object'],r['slot']))
owned_by_call={int(r['call'],16):r for r in owned_calls}
interface_inventory=json.loads((OUT/'interface-calls.json').read_text()) if (OUT/'interface-calls.json').exists() else []
owned_by_call.update({int(r['call'],16):r for r in interface_inventory})
for r in interface_inventory:keys[int(r['call'],16)].append(('iid:'+r['iid'],r['slot']))
facts=dict(method_cleanup);proof_by_call={};rounds=[]
for r in calls:
    ea=int(r['call'],16)
    assert ea not in proof_by_call or proof_by_call[ea]['expected_cleanup']==r['expected_cleanup'],(r,proof_by_call.get(ea))
    proof_by_call[ea]=r
for iteration in range(100):
    before=len(facts)
    for ea,r in list(proof_by_call.items()):
        for key in keys[ea]:
            assert key not in facts or facts[key]==r['expected_cleanup'],(hex(ea),key,facts.get(key),r)
            facts[key]=r['expected_cleanup']
    changed=0
    for graph in graphs:
        nodes=graph['nodes'];affected=False
        for ea in nodes:
            for key in keys[ea]:
                if key in facts and nodes[ea][1:]!=(-facts[key]//4,None):
                    nodes[ea]=(nodes[ea][0],-facts[key]//4,None);affected=True
        unknowns=[ea for ea,(_,_,minimum) in nodes.items() if minimum is not None]
        if len(unknowns)>=2:
            shared=set(keys[unknowns[0]])
            for ea in unknowns[1:]:shared.intersection_update(keys[ea])
            if shared:
                count=repeated_method_cleanup(nodes,unknowns,graph['entry'],graph['stop'])
                if count is not None:
                    for key in shared:
                        assert key not in facts or facts[key]==count
                        facts[key]=count
                    for ea in unknowns:
                        nodes[ea]=(nodes[ea][0],-count//4,None)
                        source=graph['candidates'].get(ea) or owned_by_call[ea]
                        proof_by_call[ea]=dict(source,expected_cleanup=count,body_sha256=graph['row']['body_sha256'],proof='repeated_same_method_balanced_stack')
                        changed+=1
                    affected=True
        if not affected:continue
        unique,status=solve(nodes,graph['entry'],graph['stop'])
        assert status!='no_balanced_path',(graph['row']['function'],iteration)
        for ea,count in unique.items():
            if ea in graph['candidates'] and ea not in proof_by_call:
                proof_by_call[ea]=dict(graph['candidates'][ea],expected_cleanup=count,body_sha256=graph['row']['body_sha256'],proof='fixed_point_stack',round=iteration)
                changed+=1
    rounds.append(dict(round=iteration,method_facts=len(facts),new_calls=changed,new_methods=len(facts)-before))
    if not changed and len(facts)==before:break
else:raise AssertionError('method constraints did not reach a fixed point')
by_start={int(r['function'],16):r for r in rows}
for r in owned_calls+interface_inventory:
    ea=int(r['call'],16);available={facts[key] for key in keys[ea] if key in facts}
    if not available:continue
    assert len(available)==1,(r,available)
    count=available.pop()
    assert ea not in proof_by_call or proof_by_call[ea]['expected_cleanup']==count
    if ea not in proof_by_call:proof_by_call[ea]=dict(r,expected_cleanup=count,body_sha256=by_start[int(r['function'],16)]['body_sha256'],proof='fixed_point_same_method')
calls=list(proof_by_call.values())
(OUT/'fixed-point-rounds.json').write_text(json.dumps(rounds,indent=2)+'\n')
(OUT/'stack-solver-results.json').write_text(json.dumps(results,indent=2)+'\n')
(OUT/'stack-solver-calls.json').write_text(json.dumps(calls,indent=2)+'\n')
(OUT/'stack-solver-helper-calls.json').write_text(json.dumps(helper_calls,indent=2)+'\n')
(OUT/'class-calls.json').write_text(json.dumps(owned_calls,indent=2)+'\n')
(OUT/'switch-tables.json').write_text(json.dumps(switches,indent=2)+'\n')
(OUT/'private-stack-windows.json').write_text(json.dumps(private_windows,indent=2)+'\n')
call_counts = {int(r['call'],16):r['expected_cleanup'] for r in calls if r.get('proof') != 'same_class_slot'}
evidence = collections.defaultdict(list)
for r in prior_facts:
    evidence[(r['object'],r['slot'])].extend(r['proofs'])
for r in owned_calls:
    if int(r['call'],16) in call_counts:
        evidence[(r['object'],r['slot'])].append(dict(call=r['call'],expected_cleanup=call_counts[int(r['call'],16)]))
facts = []
for key, proofs in evidence.items():
    counts = {r['expected_cleanup'] for r in proofs}
    assert len(counts)==1,(key,proofs)
    facts.append(dict(object=key[0],slot=key[1],expected_cleanup=counts.pop(),proofs=proofs))
class_facts.write_text(json.dumps(facts,indent=2)+'\n')
print(dict(functions=len(results),status=dict(collections.Counter(r['status'] for r in results)),unique_calls=len(calls)))
