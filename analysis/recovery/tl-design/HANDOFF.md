# Transmission-line sizing — 2026-11-13

## Public API and integration

`hornresp_tl_design.design_transmission_line(Sd_cm2, Mmd_g, Cms_m_per_N,
Re_ohm, Bl_N_per_A, Rms_Ns_per_m, *, method='MJK2021A', taper_ratio=1,
expansion=False, order=1, fixed_area_series=1, fixed_area_parallel=1,
area_series=1, area_parallel=1, sound_speed_cm_s=34400,
density_g_cm3=.001205)` restores the complete native numeric sizing method.

Methods:

| Public method | Original caption and branch |
|---|---|
| `MJK2021A` | Method MJK 2021 A, QL15 BB4/SBB4 alignment |
| `MJK2021B` | Method MJK 2021 B, QL15 QB3/SQB3 alignment |
| `MJK2021C` | Method MJK 2021 C, QL15 C4/SC4 alignment |
| `MJK2006` | Method MJK 2006, its original empirical length/area/Qts tables |
| `BS2022` | Method BS 2022, user order1..5 (native6..10) |

`prepare_tl_taper_ratio` applies the original numeric entry's R8 integer round
then clamp1..10. `prepare_tl_order` applies the corresponding round then clamp1..5.
The design API applies both preparations; the dormant setting does not affect
methods that do not use it. `expansion=False` tapers area downward; True expands.
The MJK2006 direction is low1187c6c; MJK2021 direction is high1187c6c. Defaults
are source-traced at0x797930 and0x8b2f40: MJK2021A, ratio1, taper, nativeorder6.

The returned `TransmissionLineDesign` contains three areas in cm² and two
lengths in cm, all with the original success UI's final R8 two-decimal round.
`native_geometry` retains the five pre-UI values, preserving original core
rounding (areas at2decimals; first length at1decimal; interpolated driver area
and remaining length unrounded until the UI). Diagnostics `resonance_hz`,
`vas_litres`, `qts` are the original unrounded prepared driver values.

**Use `result.segments` with `topology=result.topology` (`OD`).**
Both segments are native **Par**, with driver at S2 and the upstream S1 end
closed. This follows0xa05940, which sets1188418=0xffff,1187662=0 and both Par
profiles;0xe5afe0 binds S1,S2,S3 to object1424/1432/1448 and L12/L23 to1568/1576.
Do not use normal serial or assume conical geometry. The parent owns calculator
wiring. The ordinary native rear-None branch contributes piston(Sd) air loading;
root binds this through its explicit `RearAirLoad()` selector. Do not silently
use the legacy calculator None=0 preparation for a complete native TL recipe. Earlier parameter counts must not be applied again to an already-scaled
input driver: this API exposes the same two explicit scaling stages as
`scale_driver_parameters`, with the original conversions before scaling.

`total_length_cm` sums the two returned lengths. `volume_litres` reproduces
the displayed geometry volume: each rounded Par segment's volume passes through
literal0.000 formatting, the numeric values are added, then total literal0.000
formatting is applied. This differs from applying rtcRound(3), or reporting the
nominal unrounded design target. Native0x10eece0 uses `(Sstart+Send)*L/2/1000` for
Par. Existing `segment_volume` is reused. The supplied actual VB/OLE formatter
is separately run with literal0.000, including English/German numeric locales.

`TransmissionLineDesignError.code` preserves native result guard codes:

1. MJK2006 air-loaded Fs outside20..70Hz.
2. MJK2006 Qts outside.2...7 (checked after Fs).
3. MJK2021A Qts outside.2...7.
4. MJK2021B Qts outside.1...5600000000000001.
5. MJK2021C Qts outside.25...7.
6. Free-air upper search limit>1e7Hz, early sizing limit
   `10*floor(Fs/1.125)>99999`, final S1>99999.99000000001cm² or core length>3200cm.

Input validation requires finite positive E-M and air parameters plus integer
positive configuration counts. Inductance, empirical Le loss, advanced coil,
thermal and complex-compliance switches do not participate in this original
sizing method. No additional model/tuning choice has been invented.

## Native arithmetic

The full sizing method is0x116e610, called by0xe5afe0. It reads numeric fields
20..25 as Sd,Cms,Mmd,Re,Bl,Rms, converts Sd to m² and Mmd to kg, then applies the
two original count stages. The resonance is a bisection from0 to
`1/(2*pi*sqrt(Cms*Mmd))`, retaining the last midpoint when interval<1e-5Hz.
The residual uses **one half-space piston load**, native0x10d78c0, including its
frequency-dependent reactance. Do not substitute a fixed textbook air mass or
a two-face load. Vas and Qes/Qms/Qts then use this actual Fs and native operand
ordering. Shared TL alignment factors come from
`bass_reflex_alignment(...,transmission_line=True)` in `hornresp_design`.

MJK2021 length uses original0x1170b70 taper factors, and volume/Vas alignment
sets S1/S3. MJK2006 restores both55-value bilinear tables0x1171240/0x1172df0,
including all literal decimals, strict knot interval selection, frequency-first
interpolation order and reversed taper axis.0x1174a60 supplies Qts scaling.
0x1174f40 supplies all MJK driver-position factors. BS2022 retains its volume
and tuning powers, order-dependent area/position factors, and second bisection
for mouth end correction. The area rounds occur inside this bisection; moving
them afterward changes the output.

## Validation and reproduction

Build:

```
python analysis/recovery/tl-design/build_native.py
python analysis/recovery/tl-design/build_volume_format.py
python analysis/recovery/tl-design/build_acoustics.py
```

Focused qualification:

```
python analysis/recovery/tl-design/validate.py
```

`validation.json` records **9 tests /386 original-x86 calls**, zero failures,
errors or skips, and raw100-byte input and
80-byte output packets, source hashes and binary hashes. No existing numerical
source/fixture was edited. Comparison bounds retain3e-11relative/2e-12absolute;
final rounded UI geometry is checked exactly. No tolerance widening or dropped
failure cases.

Private core operations:

-0: complete original0x116e610, including actual control reads through numeric
  COM fixtures, both count stages, piston radiation, bisections, original
  empirical table routines/alignment routines, result guards and stores.
-1/2: original MJK2006 length/area tables. Every one of220literal knots and
 12non-knot points is checked.
-3: original0x1170b70 length factor.
-4: original0x1174a60 Qts factor.
-5: original0x1174f40 driver position, both method direction flag conventions.
-6: original0xe5afe0 → full0x116e610 → all five final geometry stores, exiting
  at the first object refresh method3484. This is the actual native caller's
  rounded geometry boundary, not independent guessed output rounds.

Private acoustic operation310 additionally executes original0x10c0d20 then
0x10d8070 through0x10de729 using each generated Par/Par OD design. All5methods
match both the generated front load and the nonzero rear piston(Sd) load.

The focused suite includes25 complete method/taper/direction/order cases,5UI
success prefixes, all6guard codes and precedence, four count/air preparations,
all empirical knots/interiors, supplied original VB/OLE integer/geometry rounding
composition, and original0.000 volume formatting. Core oracle arithmetic bytes
remain original; only exact SEH instructions are suppressed. Numeric Variant,
fixed array/control services, positive real power support and scaled R8 rounding
are scoped stubs. Actual supplied VB/OLE rounding is separately executed as a
composition. Volume formatting executes supplied Msvbvm60/OLEAUT2.40.4531.0 with
prepared numeric locale/heap/TLS services. This does not prove arbitrary UI text,
Windows startup, drawing, clipboard, exports or all host locales.

`source-evidence.json` preserves original saved source text for core/table/UI
and hashes for defaults/setup sources. Original EXE is read-only and matches
7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5.
Sealed IDB was never opened. No shared fixture rebuild, deletion or commit.
