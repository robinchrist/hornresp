# Native call constraints

These are inputs to the IDA repair, not a passing decompilation certificate.
The original executable is unchanged. `analysis/vb6-current/pass-6/validation.json`
records the passing independent gate for all 3,006 known procedures.

`map_vb6_objects.py` follows the supplied executable's object descriptors and
native E9 method-link thunks. All 2,862 form-method links now reach byte-verified
procedure bodies. The standard SEH map covers 2,994 bodies; native direct calls
and method links identify 12 additional procedures without that frame pattern.
The additional dispatcher tail calls preserve the incoming stack and lead to
verified procedures with matching RET cleanup.

The stack solver follows only proven `this` pointers and vtable loads through
register copies and control-flow joins. A method's cleanup can be shared only
between calls to the same slot of the same class, or calls whose compiler-emitted
HRESULT checker identifies the same non-null interface GUID and slot. Null GUIDs
are deliberately not treated as an interface identity. Conflicting cleanup
facts stop the analysis.

The original executable also contains 1,178 control descriptors. Their control
IDs select native form accessor slots at `0x2f8 + 4*ID`. The accessor takes the
form pointer and returns the control or its array wrapper; indexing an array is
a separate call. This mapping agrees with all 676 independently solved accessor
ABIs available before applying the metadata mapping. For example, Main slot
`0x474` is `mnuToolsRoomGain`; Section slot `0x310` is `picPetal`.

Format references, checked against the supplied bytes:

- [python-vb ControlInfo and ObjectInfo definitions](https://github.com/williballenthin/python-vb/blob/master/vb/__init__.py)
- [vbdec format reference](https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html)
- [Semi-VB-Decompiler native control accessor mapping](https://github.com/VBGAMER45/Semi-VB-Decompiler/blob/master/Semi%20VB%20Decompiler/frmMain.frm)

`vb6-control-getters.json` records each descriptor and its bytes;
`class-calls.json` records the proven owning class of each native call;
`interface-calls.json` preserves the HRESULT-check instruction bytes and GUID;
`class-method-cleanups.json` and `interface-method-cleanups.json` record shared
method facts. These recover stack cleanup, not every argument's meaning.

The solver admits direct and byte-indexed switch tables only after verifying the
unsigned range check, index setup, table bounds, targets, and absence of entries
that bypass the check. Unknown stack effects remain conservative. Fixed-point
propagation repeats newly established method constraints until no further call
can be uniquely solved; `fixed-point-rounds.json` records that iteration.

Default instances are identified by exact `__vbaNew2` construction sequences:
45 globals and 3,667 call-site proofs in `vb6-default-instances.json`. Control
identity also follows returned getter values and `__vbaObjSet`/`ObjSetAddref`.
A proven control-array wrapper has its own indexing ABI; an all-zero IID alone
still carries no interface identity.

The [OLE/COM Viewer VB6.OLB dump](https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a)
supplies 297 standard method ABIs, cross-checked against 21 independently
established interface signatures and 12 native form-method signatures. The parser verifies numbered placeholder slots
and argument widths. This external standard-library reference is not a source
for Hornresp's private equations or the bundled runtime's implementation.

The HRESULT recognizer accepts helper loads between argument pushes and
zero-register setup before the status comparison. It still checks the returned
status, slot match, success branch, four arguments and absence of alternate
entries. The expanded recognizer also follows forward error-path jumps into shared
HRESULT blocks. Its latest inventory contains 53,891 explicit-interface calls
and 53,200 ABI-proven calls. These facts are included in pass 6.

The form's own control descriptor carries event IID
`33ad4f3a-6699-11cf-b70c-00aa0060d393` in all 45 forms. This identifies the
standard `_Form` base interface, including its 36-byte `Show` ABI (this plus
two by-value Variants). Per-form private methods retain their hidden instance
argument even when the native entry omits AddRef. The flow analysis preserves
that identity through the initial `mov ebp,esp`, and invalidates it if EBP is
subsequently replaced.

Private SEH procedures require a separate argument-stack baseline. The solver
admits an entry only after the native saved-register sequence and saved ESP;
it ends before the matching saved-register restoration. Exact frame and tail
bytes are recorded in `private-stack-windows.json`. Unrecognized layouts stay
unresolved. Shared cleanup RET continuations remain conservatively overapproximated.

Pass 6 includes 123,557 virtual-call cleanup facts. When remaining unknown calls
all identify the same method, the solver can also test one shared cleanup size
against the complete bounded stack graph. It accepts only a unique balanced
solution, rejecting ambiguous or unbounded cases. Three assert-based checks
cover unique, ambiguous and unbounded examples.

Direct runtime jump thunks are recognized from exact `FF 25` bytes and their
known import pointer. Register identity survives only helpers whose verified
ABI preserves general registers and returns in ST0. Private four-byte frame
spills are tracked only below all address-taken locals; partial writes and
frame-address escape invalidate the proof. These rules have embedded positive
and negative checks. The four residual control-array failures and fresh results
are recorded in `analysis/vb6-spill-probe/`.
