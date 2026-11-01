# VB6 signature and stack-analysis repair

Use `Hornresp.i64` in this directory for subsequent work. The live MCP session
is `hornresp_repaired`. The earlier database is retained as a baseline.

The first attempt changed only eight IAT types and invalidated decompiler
caches. That did not rebuild the stored stack analysis. Full reanalysis cleared
nine of ten focused functions. The tenth exposed an additional bad helper type:
at call site **0x0111101d**, `__vbaFreeVar` incorrectly changed SP from **-372 to
0**. The bundled DLL takes its argument in ECX and returns with plain `ret`;
the correct net change is zero.

Seventeen shared IAT types are now specified by `tools/repair_vb6_analysis.py`.
They distinguish register arguments, stdcall argument cleanup, cdecl varargs,
and floating-point returns. Runtime evidence is in the two
`analysis/initial/evidence/vb-runtime-helpers*.asm` files.

After correction and reanalysis, **all ten focused functions decompiled with no
SP warning**. `receipts-first-pass.json` captures the defective delta;
`receipts.json` captures **-372 to -372** at the same call. Every repairs list
is empty: no manual stack-point override was necessary. The script retains a
guarded, logged fallback for discrepancies against known runtime stack effects.

The affected function also had a stale `__usercall` prototype treating saved
EBX/EDI/ESI as input arguments. Its prologue/epilogue and `ret 0x2c` support
eleven stack arguments. It now has a `void __stdcall` prototype with eleven
pointer parameters. `01110ea0-final.json` is the final address-annotated output;
the `.c` snapshot predates this final prototype refinement.

Reproduction: run the repair script with IDA `-a -A -S` against an isolated copy
of the preanalyzed database. IDA needs a writable IDAUSR directory; a temporary
copy of the existing local IDA registry was used for these batch runs. The
script waits for analysis, records each tested call's SP state, writes raw
pseudocode and receipts, saves the database, and exits nonzero on a focused
decompilation failure or SP warning.

This fixes the observed signature/SP failures. It does not prove that every
runtime import or every function in the application has correct types, and
warning-free pseudocode still needs instruction-level semantic checks.

The earlier broad raw export was interrupted after 358 results to prioritize
this repair. It contains failures and warnings and is not a completed or
validated formula corpus. No export process remains running.
