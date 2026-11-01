# Complete VB6 function-map rebuild

Historical checkpoint: the corrected-signature pass continues in
[`../vb6-current/`](../vb6-current/README.md). This sweep retained 2,930 results
and was superseded with SP failures still present; it is not a passing gate.

Target: Hornresp 60.60, SHA-256
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Only analysis metadata is repaired; the original executable is unchanged.

## Why the SP failures recurred

Helper prototypes, purged-byte metadata and call-site stack adjustments are
separate IDA facts. Fixing only a prototype left incorrect call effects behind.
The original function inventory also missed 1,096 true VB6 procedure starts and
split epilogues or interior blocks into separate functions. Automatic AddRef
inference could assign an impossible cleanup, such as 188 bytes for one pointer.
Finally, cached stack points and `FUNC_SP_READY` / `FUNC_PROLOG_OK` flags survived
some earlier repairs. A clean result for a few callers did not cover these other
procedures.

## Completed repair

`tools/map_vb6_functions.py` finds 2,994 exact VB6 SEH prologues in the original
bytes. Every span has exactly one matching frame-restoring epilogue; none is
ambiguous. `initial/evidence/vb6-function-boundaries.json` records complete-body
hashes, original boundaries, epilogue bytes and native RET cleanup counts.

`tools/restore_vb6_function_map.py` verified those hashes before changing the
database. Relative to the preceding incremental checkpoint it changed 1,110
boundaries and removed 562 automatic interior function definitions, preserving
bytes, labels and references. `map-repairs.json` records each change.

The repair applies native stack ABIs to 2,250 object methods, with opaque argument
slots where their meaning is unknown. It restores 4,500 AddRef/Release call
effects and 58 compiler stack-probe effects. Fifty shared runtime helper
signatures are supported by disassembly of the supplied Msvbvm60.dll.

## Validation status

The complete-map build and helper audit have finished. The audit checked 283,435
calls (253,200 direct and 30,235 register-loaded), corrected 257 stack effects and
recorded no remaining mismatch at those sites. The fresh stack retrace and
all-2,994-procedure decompilation gate are running. This database is not
yet certified free of SP warnings. `full-results.jsonl` will retain each completed
decompilation, including errors and warnings; `full-results.json` is written only
when the whole loop finishes. The scripts exit nonzero for incomplete results,
failed decompilations or SP-related warning IDs 12 and 38.

Earlier directories are historical snapshots, not alternate current databases.
The independent Python arithmetic gate currently covers 26 tests / 553 isolated
native calls. Neither that gate nor a clean decompilation restores all application
formulas or validates full Windows application behavior.
