# Current VB6 analysis repair

Target: Hornresp 60.60, SHA-256
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Only analysis metadata changes; the original executable is unchanged.

The current repaired database is `pass-6/Hornresp.i64`. Its `solver-progress.json`
records completed repair/reanalysis. Fresh decompilation completed in three isolated
copies under `pass-6/fresh-check-*/worker-*`; each has `progress.json` and an
append-only `results.jsonl`. All 3,006 procedures passed without SP warnings or
decompiler errors. The independent `pass-6/validation.json` also passes, checking
588,777 retained call facts without conflicts or metadata mismatches.

## Evidence and repair scope

The map has 2,994 byte-verified SEH-framed procedures plus 12 verified native
procedures with other frame patterns. Earlier inventories omitted 1,096 real
SEH procedure starts. The map includes 2,297 AddRef prologues, their matching
Release epilogues, and 58 allocation-size-verified stack probes.

Native RET instructions determine procedure stack cleanup. Generic parameters
remain opaque slots until instruction evidence establishes their types. Four
geometry procedures now have explicit double/pointer prototypes, including the
x87 return from `0x10b0bb0` and three by-value coordinates at `0xff4660`.

Pass 6 applies 123,557 unique virtual-call cleanup facts and 91 runtime-helper
signatures. Evidence includes native argument-stack constraints, 2,862 method
links, 1,178 control accessors, explicit non-null interface IDs, standard control
ABIs, and 45 default-form globals identified at 3,667 native construction calls.
Call operand types and persisted SP points are repaired together. Reanalysis
clears both the stack-ready and prologue-ready flags.

The repair includes all 13 lazy Windows API thunks, x87 register arguments and
returns, direct runtime jump-thunk aliases, and shared HRESULT error paths.
Private method constraints use verified frame windows; repeated calls to the
same method share one cleanup size. Focused probes under
`analysis/vb6-fpu-probe/` demonstrate the x87 and BitBlt repairs; they are not the
application-wide gate.

The original failure at `0xff4568` follows `BitBlt`, whose lazy thunk had been
assigned 29 parameters instead of nine. The corrected thunk removes that SP
warning in the probe. Runtime evidence also establishes that `__vbaCopyBytes`
takes three arguments, not the four shown by the earlier inferred signature.
The Windows API names come from supplied DLL/name descriptors; ABI references
are retained per entry in `initial/evidence/vb6-api-thunks.json`.

## Validation and retained checkpoints

`tools/check_vb6_repair.py` checks all 3,006 known bodies, boundaries, native
prototypes, runtime/API types and retained call effects, then requires complete
decompilation coverage without SP warnings or errors. A full inventory gate
still does not prove every formula or all pseudocode semantics.

The top-level database, `pass-1/`, `pass-2/`, `pass-3/`, and earlier `vb6-*` directories are
preserved historical checkpoints. Passes 1 and 2 were superseded before their
largest remaining routines and contain unresolved warnings. Their journals and
checkpoint hashes document partial work; they must not be reported as passing.
Pass 3 was copied from pass 2's saved database with SHA-256
`7a5e8fc354064d9dbaaa7b858fa718c1d7bdaf3b6155cbae1ed294b480b52ca9`.
Pass 4 starts from pass 3's saved post-reanalysis checkpoint; its input and
evidence hashes are in `pass-4/checkpoint.json`. Its saved repaired database has
SHA-256 `b8d98693963ae693f8cc8a4e1f3995b464f8567cc1a24ca59d45c6fe39ee1a64`.
The fresh check does not save worker inference into that database.

The separate Python arithmetic gate passes 51 tests and 1,906 native comparisons.
Full formula recovery, Windows application exports, UI conversion and complete
runtime/exception behavior remain unfinished.

## Residual checks and combined repair

Pass 4 retested 127 previously failing procedures: 99 clean and 28 failing.
Pass 5 retested the same set: 123 clean and four failing. Both check folders
retain the complete results; neither is a whole-database certificate.

The 91 runtime signatures include seven more x87 memory-division helpers,
`__vbaRedim`, and 17 other helpers with verified normal RET paths. The solver
recognizes direct import jump thunks and preserves proven vtable identities
across x87 helpers that preserve general registers. AX-returning `__vbaFpI2`
is excluded from that preservation rule.

The last four failures spilled control-array pointers/vtables into private
frame words. The solver tracks fixed four-byte spills below all address-taken
locals, rejects frame-address escape and invalidates overlapping writes.
Its positive and negative self-checks cover these restrictions.
`analysis/vb6-spill-probe/results.json` shows fresh clean decompilation of all
four: `0x52e660`, `0x67c320`, `0xae8180`, and `0xb10e80`.

Pass 6 combines these fixes with the complete solver run. It retains every
pass-5 call fact without cleanup conflicts and adds 374 facts, including the
19 from the focused spill probe. The final repair changes 355 additional calls
in 78 procedures relative to that probe. Repair/reanalysis completed and the
database was saved with SHA-256
`66ca4ec4af21ae1b6f7397af2babccd0ad040c04f868fed408e4e242e3517bb4`.
All 3,006 procedures passed fresh decompilation in isolated copies; all three
workers exited successfully. `pass-6/fresh-decompilation.json` records the gate.

The combined pass-6 known-failure retest has finished: **127/127 clean**, with
no SP warnings or decompilation errors. Its source database hash matches the
full sweep. See `pass-6/known-failure-check/summary.json`.

The metadata-only preflight also passes: all 3,006 bodies, 91 shared runtime
prototypes and 588,777 retained call effects, with no conflicts or mismatches.
The first 28 helper declarations now share a data inventory with the verifier
in `initial/evidence/vb6-base-types.json`; this preserves their existing types.
IDA rewrites its packed database container on exit even without an explicit
save. The preflight's resulting container is preserved separately, and the
authoritative input was restored from its identical worker checkpoint.
`pass-6/metadata-container-change.json` records both hashes. Run subsequent
verification and interactive work in copies. The final checker ran in
`pass-6/final-check/` and verified the authoritative hash remained unchanged.
This certifies stack analysis for the known procedure inventory, not complete
argument semantics or all 189 runtime imports; 91 helper signatures are proven.

The active IDA MCP session is `hornresp_current`, opened on
`pass-6/interactive/Hornresp.i64`. This is a separate copy of the validated
checkpoint; `pass-6/interactive/checkpoint.json` records its initial hash.
`pass-6/export-SHA256.json` seals all 3,006 pseudocode exports and worker journals.
