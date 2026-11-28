# Original design helper recovery

Current API in `hornresp_design.py`:

- `bass_reflex_alignment(qts, alignment='BB4', transmission_line=False)` returns
  native `tuning_ratio` (Fb/Fs), `compliance_ratio` (Vas/Vb), and `leakage_q`.
  B4 uses the original one-decimal Ql calculation at `0x11844E0`. BB4/QB3/C4
  use `0x117ADC0/0x117CA80/0x117E720`; transmission-line callers use different
  tables at `0x1175850/0x1177510/0x11791B0`. The surrounding callers select
  Ql=7 for reflex and Ql=15 for these TL alignments. Qts bounds are the actual
  caller guards. The empirical D alignment is included by `design_bass_reflex`, where its
  dimension-dependent rounding can be preserved.
- `hypex_area_at(S1, S2, L, x, T)` is the original `frmHypex` `0x729FE0`
  geometry core, in cm²/cm. Its exact conical sentinel is
  `99999.99` (binary64 `0x1.869ffd70a3d71p+16`). This is a geometry
  component and does not claim recovery of the optimum system design wizard.

`alignment-tables.json` preserves all original table literals. The extraction
script decodes saved pseudocode integer halves into binary64 values and writes
that JSON only. The Python module contains ordinary readable decimal literals
and needs no analysis files at runtime.

Run `python analysis/recovery/design-tools/build.py`, then
`python analysis/recovery/design-tools/validate.py`. The private Linux/i386
fixture executes original EXE arithmetic bytes, changing only selected Windows
SEH bookkeeping. Numeric Variant/array services are bounded fixture code.
B4 uses the independently qualified scaled-binary64/even numeric rounding
behavior; this fixture does not execute actual VB/OLEAUT code itself. All
original table knots and an interior per interval are checked; Hypex checks
T=0, .5, 1, 10, identical areas and the exact sentinel. The
[Approximator fixture](../hypex-approximator/README.md) covers the adjacent
binary64 values and contracting geometry.

## Closed/reflex sizing and tuning

- `design_driver_parameters(Sd, Mmd, Cms, Bl, Re, Rms, ...)` restores the design
  tools' resonance bisection and unrounded Fs/Vas/Qes/Qms/Qts. It retains the
  last midpoint and .00001-Hz stop, distinct from the conversion calculator.
- `design_closed_box(Sd, Vas, Qes, Qts, alignment='D'|'L')` returns the native
  rounded volume/depth and computed cylindrical area. Driver values are
  prepared effective T/S, with the actual D and Leach caller suitability guards.
- `find_reflex_port_tuning(Sd, Mmd, Cms, Bl, Re, Rms, Le, Vb, Ap, Lp, ...)`
  restores `0x1182760`: its fixed-point estimate, 30-iteration/quarter-wave
  guards, then **minimisation** of the `0x11836F0` front-power objective at
  2.83V using native ±0.1-Hz scans. Both lumped and distributed boxes and
  Lossy Le are qualified. The raw correction enters the first stage and its
  two-decimal value enters the scan. This always enables that correction.
- `design_bass_reflex(Sd, Mmd, Cms, Bl, Re, Rms, Le, ...)` composes the actual
  driver preparation, D/B4/BB4/QB3/C4 alignment, native rounded box dimensions,
  optional given Ap, and outer port-length bisection. It returns Vb/depth/Ap/Lp,
  ideal target Fb, Ql and the prepared driver. Source Rg is supported. The
  target is a design input; final rounding/minimum-port clamp need not attain it.

Units follow the native controls: Sd/Ap in cm², Mmd in grams, Cms in m/N,
Bl in N/A, Re/Rg in ohms, Rms in N*s/m, Le in mH, volumes in litres, lengths
in cm. Values describe an already-composed effective driver; temperature,
number/wiring and input-string preparation are outside this core.

The native comparison starts original prepared-EM code at `0xA015E1` with its
actual scratch frame/registers, captures T/S at `0xA01FBF`, and calls original
`0x1180D30` using those globals and bounded numeric controls. It executes the
actual original inner/outer tuning searches and objective. This is a numerical
composition, not an uninterrupted Windows form run. The original driver
preparation and tuning bytes remain unchanged; a capture replaces the following
non-numerical UI dispatch transition. All test packet input/output bytes and
source/artifact hashes are recorded in `validation.json`.

`validation-checkpoint-0d6a7ccd0bc1.json` preserves the initial 3-test/604-call
helper-only checkpoint. Current validation: **9 tests / 689 original calls**.
The 8-test/673-call composition checkpoint is preserved as
`validation-checkpoint-ea2074d82b01.json`.

For calculator binding, output Vb becomes rear volume; Ap/Lp become its port;
select automatic extra correction, and use returned depth only in distributed
mode. `prepare_reflex_leakage(Vb, Ap, Lp, Ql, ...)` now executes the ordinary
rear-port preparation's exact numerical behavior at `0xA1EFB0..0xA1FAD1`: the
fixed-point frequency is rounded to .1 Hz, its last prepared compliance is kept,
and `Ql/(Cac*(frequency*(pi+pi)))` yields the acoustic leakage resistance in
native g/(cm⁴*s). Ql=20.1 disables leakage. Tests execute that original slice,
including distributed compliance, enabled/disabled extra correction and the
Ang=0 to 4 substitution. It precedes that routine's later response scan.

The result includes `tuning_hz`, `compliance_native`, `leakage_resistance` and
`extra_length_cm`. Its frequency is **not** the ideal alignment target. For an
alternate caller such as `0x9D6050`, use
`leakage_resistance_from_ql(Ql, prepared_tuning_hz, prepared_compliance_native)`
with the caller's actual prepared values. That alternate caller's wider
geometry preparation is not silently represented by the ordinary rear helper.

A design-to-calculator recipe uses these returned physical dimensions and
leakage resistance; the root calculator owns construction of `RearChamber` and
source/output selection. Closed designs use no port or leakage; distributed
closed designs use the returned depth, and lumped closed designs use depth0.

## Inventory and remaining work

The full named group extends beyond these completed components:

| UI or routine | Original evidence / numerical entry | Status |
| --- | --- | --- |
| E-M/T-S conversion calculator | `0x5CFDA0`, `0x5D1130` | Existing recovered component, separate from design |
| Active filter alignment | `0x9BD180`, `0x111C790` | Existing recovered component, separate from enclosure alignment |
| Hypex segment volume | `0x721250` | Existing `hornresp_profiles.segment_volume` |
| Closed Box / Bass Reflex Design Wizard | `0x9FFA60` → `0x1180D30` | Closed D/L and reflex D/B4/BB4/QB3/C4 numeric composition qualified |
| Reflex port tuning search | `0x1182760` → `0x11836F0` | Actual iterative objective, fixed-point search and .1-Hz minimisation qualified |
| Transmission Line Design Wizard | `0xE5AFE0` → `0x116E610`; alignment selection `0xDA86D0` | Component alignment tables qualified; remaining composition owned by `hornresp_tl_design.py` agent |
| TL empirical taper tables | `0x1170B70`, `0x1171240`, `0x1172DF0`, `0x1174A60`, `0x1174F40` | Separate TL recovery agent owns these empirical helpers |
| Hypex With Driver / From Specifications | `0x817EF0`, `0x81F650` | Actual optimum-design algebra/search identified; translation open |
| Resize Wizard | `0x8414B0`, prompt `0x734F80` | Root-owned separate recovery; `0x800E50/0x808A40` are undo/redo, not sizing |
| Loudspeaker Wizard | `0x854590` / `frmWizard` methods `0x102F420–0x10AD7E0` | Record geometry/editor composition; numerical closure not yet mapped |
| Multiple Entry Horn Wizard | `0x83D200` / `frmMultipleEntry` | Input checks and geometry editor commit found; numerical closure open |
| Dual Offset Driver TL Wizard | `0x838E30` sets dual-driver flag, calls frmMain slot2336, then clears it | Shared `0x854590` Loudspeaker Wizard closure; no independent numerical optimizer |

The strings contain “optimum” Hypex design failures, not a proven separate
user-facing general-purpose optimiser. Those failures belong to the two
Hypex system design routines. The recovered reflex tuning explicitly minimizes
its actual power-dip objective. No invented optimizer is implemented or counted.
Saved full exports are primary evidence; `alignment-dispatch.asm` was exported
read-only from a private copy of the historical IDB. The sealed IDB was not opened
or modified by this task. UI/Windows/application parity remains unqualified.
