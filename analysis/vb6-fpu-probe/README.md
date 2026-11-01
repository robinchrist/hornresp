# Focused runtime and Windows API probes

This directory is an isolated copy of the saved pass-3 checkpoint. The SHA-256
and source path are in `checkpoint.json`. It is not the current application-wide
database and does not replace the complete repair gate.

The retained scripts, logs and result receipts show these successive checks:

- x87 argument/return locations and preserved CPU registers fix `0x10b0bb0`;
  both hardware and software-helper branches now decompile without undefined
  variables. Its arithmetic was already checked by the isolated native oracle.
- The original DLL/name descriptor identifies thunk `0x450484` as GDI `BitBlt`.
  Correcting its nine-argument stdcall ABI removes the SP warning at `0xff4568`.
- Correcting `__vbaCopyBytes`, `__vbaAryLock`, `__vbaAryUnlock`, and the variadic
  `__vbaRedimPreserve` ABI removes the SP warnings in `0xff4660`.
- Typing that routine's three consecutive double inputs removes its overlapping
  parameter warnings. The former opaque EAX return type is retained without
  claiming a meaning for it.

`vb6-api-thunks.json` contains all 13 lazy DLL bindings. This agrees with the
metadata's three declarations in frmMain and ten in Horn_00. Per-API Microsoft
reference URLs, descriptor bytes and exact thunk bytes are preserved there.
These are static ABI checks, not execution of GDI, shell or network APIs.

`fdiv-helper-flow.asm` follows all 113 reachable instructions of the bundled
software-division helper and its direct callees, with no unresolved flow. Only
EAX/AX, ESP, flags and x87 state are written; the outer helper restores EAX on
its three return paths. `vb-additional-helpers.asm` and `vb-array-helpers.asm`
record the remaining runtime signature evidence.
