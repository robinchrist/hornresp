# Hypex system design

`design_hypex_from_specifications` recovers `0x81F650`. Give it FL, FH, S1,
record Sd and Re, and the physical rear volume in litres. It computes the
driver and uses the reciprocal rear-volume transformation. `HypexDesign`
carries the resulting geometry, record driver fields, original Ang and air
constants.

`design_hypex_with_driver` recovers `0x817EF0`. Give it FL and the existing
record Sd, Mmd, Cms, Bl, Re and Rms, plus exactly one of `upper_hz` and
`parameter`. Both APIs carry the four count inputs `fixed_area_series`,
`fixed_area_parallel`, `area_series`, `area_parallel` in `driver_counts`.
The calculator binder uses those counts with the original record Le and the
selected common chamber model. With Driver retains all E-M record fields.
From Specifications scales entered Sd/Re for the equations and reverses the
native area-stage scaling of generated Bl/Cms/Rms/Mmd before their record
rounding. The binder reapplies both stages to the completed record.

From Specifications formats Cms with `0.00E+00`. Both paths take a second
one-decimal pass for large S2 and Vtc and clamp Vtc/Lrc. Atc compares S1 with
unrounded effective Sd in cm². It retains S1 if greater, or uses Sd formatted
to two decimals. Either path rejects Atc above 99999.99 cm² before committing.

## With Driver equations

The effective driver preparation finds Fs using the piston air load and the
last midpoint of the native `.00001 Hz` bracket. It also computes Qes, Qms
and acoustic compliance volume Vas. For angular frequencies `wL`, `wH` and
`wS`, the design uses these intermediate values.

```
w0 = sqrt(wL*wH)
Q = w0/(wL+wH)
r = (w0/wS)^2 - 1
Qa = 1 / (1/Q - 1/(Qes*sqrt(1+r)) - 1/(Qms*sqrt(1+r)))
Vrc = Vas/r
S1 = Vas*w0*Qa / (c*(1+r))
```

A negative S1 uses effective Sd/4. The fixed-FH path derives T from
`Vas*wL/(S1*c*(1+r))`. The fixed-T path admits `.5.. .8` and bisects FH from
FL to 40000 Hz. It tests `T*w0*Qa > wL` and retains the last midpoint when
the bracket narrows below .1 Hz. If a midpoint takes `w0` below `wS`, the native
loop exits with that midpoint and uses the preceding `r` and `Qa` values.
`upper_corner_hz` exposes the entered or solved FH before record formatting.

Both branches derive S2 and L12 from the native Hyp mouth/length equations.
The front volume uses `4/(2*sqrt(2)+3) * Q^2 * (S1*c/(2*Q*w0))`. The native
lower and upper corner limits are .01 through 99999.99 Hz, with FH at least FL
for the fixed-FH path. Rear volume is rounded and clamped in the chosen field
unit before computing Lrc from the lesser of the floored equal-diameter and
piston-area depth limits. `rear_volume_in_cm3=True` uses native cm³ field
rounding, and `rear_volume_litres` always represents the physical volume.

## Record and solver binding

| Text field | From Specifications | With Driver |
| --- | --- | --- |
| 4 | retain S1 | S1 |
| 5, 6, 11 | S2, L12, T | S2, L12, T |
| 21, 22, 24, 25 | Cms, Mmd, Bl, Rms | retain Cms, Mmd, Bl, Rms |
| 28 | retain Vrc | Vrc |
| 29, 30, 31, 32, 33 | 0, Vtc, Lrc, 0, Atc | 0, Vtc, Lrc, 0, Atc |

The setter block changes caption 6 to `Hyp`, clears the topology flags at
`0x1188410/14/24` and calls `frmMain+2408` (`0x87AF00`) with start index 8.
The normal branch of that method resets the later section fields 8–19.
The accepted block then selects chamber menu 1 (sealed) and clears menus 2–5.
Both paths retain Sd, Re, Le and Ang.

The shared chamber selection comes from record pointer `0x1187990`, Variant
index 1. Main setup `0x7ABD88..0x7AC8B5` decodes string `1` as lumped
(`0x1187576=-1`) and `2` as distributed (`0x1187576=0`). This flag applies to
both active chambers. Record value `0` enters the separate interactive
resonance prompt and has no implicit calculator default. The design's sealed
menu selection is independent of the record's lumped/distributed selector.

After commit `0x929B60` computes raw F12 from the formatted S1/S2/L12/T and
writes the two-decimal version to field 7. With the native flare `m`,
`raw_cutoff_hz = c*m/(2*pi)` and `cutoff_hz` is its display value. Normal setup
formats `4*cutoff_hz*sqrt(pi*S2/Ang)/c` to two decimals. At 1.00 or above it
selects sampled reverse loading. The analytic branch is selected below 1.00.
Ang=0 remains in the design. Numerical design and normal setup arithmetic use
an effective Ang of 4, and the load dispatcher checks the raw zero first to
select the infinite Hyp analytic load using `raw_cutoff_hz`.

## Original-x86 fixture

```
python analysis/recovery/hypex-design/build.py
python analysis/recovery/hypex-design/validate.py
```

The focused gate exercises 11 tests and 53 native calls. From Specifications
and normal setup account for 30 calls, including three entered-count cases.
With Driver accounts for 23 calls covering E-M count/resonance preparation,
raw geometry for fixed FH and fixed T, eight admitted cases, and eight
rejections. The From Specifications commit capture runs from
`0x8216D8` through the ten text writes and rear-menu setters before `DoEvents`
at `0x8254A3`. Count cases first execute the original input getters and
count scaling at `0x8204A7..0x8209A5`. The fixture checks the reset call,
its topology inputs and both zero fields. Atc rejection stops at
`0x8238EA`, before the error dialog. The cutoff slice at `0x92C2C0..0x92C554`
passes its native formatted F12 into the selector at `0x7AA093..0x7AA7D9`.
Tests cover both sides of the rounded selector threshold, as well as Ang=0.

With Driver starts at `0x818FC1` with numeric text controls and captures the
original effective E-M and prepared T/S values at `0x819D62`. From there it
supplies the dialog's numeric inputs and resumes at `0x81A4FA`. The geometry
and commit boundaries are `0x81C12F` and `0x81F0C2`. The commit verifies all
eight writes, zero fields 29/32, reset call, Hyp caption, and rear menu setup.
Rejection captures before any accepted write at the first error-message call.

The fixture loads the supplied VB DLL and OLEAUT 2.40.4531.0 with prepared en-US
locale and bounded heap/TLS. Form controls record calls and supply the numeric
text. Default-property and three-character Ang reads use fixture controls at
the runtime boundary.
The section-reset callback is observed at its entry contract. Its zeroing loop
and the post-commit record/UI tail are statically traced where used here.
Selected nested Windows SEH bookkeeping and captures are adapted for Linux/i386.
`from-specifications.asm` is the preserved raw/early formatter export from a
private historical IDB copy. The earlier nine-field receipt and failed Atc
fixture extension are preserved beside the current fixture and receipt.

See [handoff](HANDOFF.md) for the remaining Windows form and record work.
