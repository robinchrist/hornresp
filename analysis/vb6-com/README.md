# Verified indirect-call and stack repairs

This snapshot extends `vb6-boundaries/Hornresp.i64`. The executable bytes are
unchanged. `tools/repair_com_calls.py` fixes the observed indirect calls, then
`tools/repair_vb6_analysis.py` repeats the numerical and caller checks.

| Call | Before: recorded callee cleanup | Correct cleanup | Evidence |
| --- | ---: | ---: | --- |
| 0x7fa320 | 188 | 4 | Exact VB6 IUnknown::AddRef prologue, one this pointer |
| 0xd5b314 | -400 | 4 | Single-this VB6 object method, no caller cleanup |
| 0xd76c2f | -96 | 4 | Single-this VB6 object method, no caller cleanup |

`call-inspection.json` preserves the original SP values. `com-repairs.json`
records the most recent idempotent application. `com-results.json` and the
three exported C files show warning-free decompilation after repair. The two
method signatures now use stdcall and one this pointer, verified by their real
RET 4 epilogues; saved EBX/EDI/ESI are not arguments.

The fresh wider check records:

- 24 numerical/prefix routines: no SP, purged-byte/type or register-argument warnings.
- 26,415 calls to the 28 repaired helpers across 2,825 analyzed functions:
  zero stack-effect mismatches (`caller-audit.json`).
- 101 of 102 checked callers decompiled without SP or purged-byte/type warnings.
- 0x79a390: explicit `too big function` failure at MAX_FUNCSIZE=64. An earlier
  attempt at 256 was interrupted after sustained decompilation; it is not a pass.

The process exits 2 because of that remaining size failure. Other warning
classes, including uninitialized locals and guessed types, are retained in the
receipts. These checks do not establish that all application types or formulas
are reconstructed.

The full-prologue audit found many additional AddRef stack facts requiring
repair; that work proceeds in `../vb6-objects/`, preserving this checkpoint.
