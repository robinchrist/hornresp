# Design recovery agent handoff — 2026-11-28

Root owns calculator integration, root documentation and any attempted commits.
The checkpoint covers both Hypex design routes and the bounded native setup
slices listed below. Other wizard routes remain open.

## Completed, frozen and independently usable

1. `hornresp_design.py`, `tests/test_design.py`, `analysis/recovery/design-tools/`:
   **9 tests / 689 original calls**, all42 receipt hashes matched. Stable receipt
   checkpoint `validation-checkpoint-f10d5aff05c4.json`; earlier 604-call and
   673-call checkpoints are preserved beside it.
   APIs: bass_reflex_alignment; design_driver_parameters; design_closed_box;
   design_bass_reflex; find_reflex_port_tuning; prepare_reflex_leakage;
   leakage_resistance_from_ql; hypex_area_at. Exact original closed/reflex
   dimensions, separate TL alignment tables, iterative port tuning and ordinary
   Ql preparation are qualified. Root has wired closed/reflex to RearChamber
   and separately checked design→leakage→driver calculations. Root-owned final
   combined gate is separate from these focused receipts.
2. `hornresp_hypex_design.py`, `tests/test_hypex_design.py`, this directory:
   **11 tests / 53 original calls** covering From Specifications and With
   Driver. Tests exercise both count stages, native record field writes, Atc
   rejection, both explicit inherited chamber models, raw/displayed F12 and
   the normal wavefront selector. With Driver also qualifies Fs/Qes/Qms/Vas,
   fixed-FH and fixed-T geometry, corner and geometry guards, and both Vrc
   field units. The builder's manifest and README list capture boundaries.
   Both APIs carry record driver fields and count settings. The calculator
   binder scales the retained record Le along with the six E-M fields and
   requires the common chamber model. Ang=0 uses infinite Hyp with raw F12.
3. A separate agent owns `hornresp_tl_design.py`, `tests/test_tl_design.py` and
   `analysis/recovery/tl-design/`. It imports the frozen design alignment API.
   Do not overwrite its work or conflate its receipt with this agent's.

Commands:

```
python analysis/recovery/design-tools/build.py
python analysis/recovery/design-tools/validate.py
python analysis/recovery/hypex-design/build.py
python analysis/recovery/hypex-design/validate.py
```

The immutable original EXE is `analysis/initial/extracted/Hornresp.exe`, SHA256
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Never open or modify the sealed `Hornresp.i64` / historical EXE IDB. Root created
private `/tmp/hornresp-resize-20261113-IbM7Aq/Hornresp.i64`; this agent attached
read-only using a lease-specific instance id. Treat that path/lease as ephemeral.
Saved `analysis/vb6-current/pass-6/*.c` exports are the primary evidence.

## Exact unfinished work and restart points

- **Hypex With Driver GUI tail** begins at `0x81F0C2` after the accepted fields
  and menus are written. The fixture supplies already numeric FL/FH/T after
  the native input-dialog call and executes the original numeric guards. The
  dialog persistence, live editor behavior and undo path remain open.
- **Hypex From Specs GUI tail** begins after accepted field and menu writes at
  `0x8254A3`. The fixture observes the section-reset call with index 8 and the
  cleared topology flags. The normal reset loop is statically traced in
  `0x87AF00`. Later virtual calls +2428→`0x8AB6E0` and +2468→`0x929B60` update
  form properties and derived displays. The isolated F12 slice in `0x929B60`
  is tested. End-to-end Windows form execution and record/undo effects are open.
  The original failed fixture extension stays preserved as historical evidence.
- **Interactive chamber model** starts when existing record value is `0`. The
  native prompt offers chamber-resonance decisions. The fixture verifies the
  direct branch for record values `1` (lumped) and `2` (distributed), whose
  shared selector is independent of the wizard's sealed rear menu.
- **Loudspeaker Wizard**: menu event `0x854590`, `frmWizard` methods
  `0x102F420–0x10AD7E0`. Large record-geometry/editor closure remains unmapped
  and unimplemented; this is not a proven independent numerical optimizer.
- **Dual Offset Driver TL Wizard**: exact menu handler `0x838E30` temporarily
  sets HIWORD(1188894)=-1, calls frmMain vtable2336 (shared `0x854590`), clears
  it. Thus it is a mode of Loudspeaker Wizard, not an unrelated algorithm.
- **Multiple Entry Horn Wizard**: menu handler `0x83D200`, `frmMultipleEntry`;
  input length guards/editor commit identified, numeric closure still open.
- **Resize Wizard** is root-owned `0x8414B0` / prompt `0x734F80`.
  `0x800E50` and `0x808A40` are Undo/Redo dispatchers, not resize arithmetic.

No general standalone optimiser UI was proven by strings/metadata. Actual
optimisation recovered here is reflex power-dip minimisation in `0x1182760` /
`0x11836F0`; Hypex's “optimum” design failure strings belong to the two Hypex
system design routines. Do not substitute an invented numerical optimizer.

## Preservation

All new files here belong to this agent; no cleanup/deletion or commits were
performed. Root reported Git index mutation blocked by the read-only `.git`
mount and informed the user. Original/historical and other-agent files remain
untouched. Native binaries/images under each private `native/` directory are
rebuildable fixture artifacts. Check the latest root gate before stating a
whole-tree test count; focused qualification is distinct from Windows/UI parity.
