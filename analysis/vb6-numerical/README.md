# Numerical-block signature repair

Current working snapshot: `Hornresp.i64`, MCP session `hornresp_numerical`.
Earlier `vb6-repair` and `vb6-expanded` snapshots are retained as historical
evidence; their narrower claims do not describe this snapshot.

`tools/repair_vb6_analysis.py` applies 28 verified shared IAT declarations and
corrects twelve native procedure signatures whose saved EBX/ESI/EDI registers
were incorrectly inferred as arguments. Native parameter counts are checked
against stack accesses, callers and `ret` immediates, not guessed from C output.

All **23 selected numerical routines** decompile without SP warnings and without
the spurious `__usercall` register parameters. Every `repairs` list in
`receipts.json` is empty: no manual stack override was needed. The gate checks
the entire adjacent block from 0x110f950 through 0x111b495 and the four complex
arithmetic kernels at 0x1134280, 0x1134390, 0x11344a0 and 0x1134720.

The original recurring faults were shared runtime declarations and stale stack
analysis. In particular, `__vbaFreeVar` has zero stack cleanup and `__vbaR8Sgn`
has eight bytes of cleanup. Later checks also corrected the array destructor's
spurious third argument: the bundled runtime executes `ret 8`.

Runtime instruction evidence is in `../initial/evidence/vb-*.asm`; raw repaired
pseudocode and per-call SP receipts are in this directory. All 23 routines have
also been exercised by the isolated numeric harness. Its validation bounds are
separate from this decompiler gate: see `../native-oracle/README.md`.

This does not certify signatures of unexamined imports, indirect calls through
registers, or every decompilation in the application. A wider audit of direct
call sites for the corrected imports is recorded separately under `../vb6-callers/`.
