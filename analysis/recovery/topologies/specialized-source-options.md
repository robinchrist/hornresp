# PH/OD3 source options and phase continuation — 2026-11-01

This extends existing PH/OD3 original-entry execution only. No new enclosure,
mode dispatcher, array radiation model, UI or Windows execution was introduced.
The earlier `validation-options-source.json` is preserved unchanged. Its OD3
capture1169aff is an EARLY source/mouth plane, before later source-option and
electrical/count display arithmetic. Its unchanged-count Q observation must
not be generalized to final driver motion. The new later capture closes this.

## Existing APIs and the two OD3 planes

The existing `main_driver_network` reproduces final PH1–PH4 and OD3 source/driver
arithmetic for the newly qualified branches: forced velocity and acceleration,
five maximum-output constraints, both loaded passive filter networks and
additional series/parallel counts. No duplicate solver was added.

PH mouth propagation follows final driver Q. OD3's initial1134990 Thevenin
source and mouth states run BEFORE the later source options. Native source
lines2250–2400 replace driver Q/current/power for counts, forced drive, limits
and passive filters but leave the eight earlier mouth P/Q fields unchanged.
Consequently expose both conventions explicitly:

```
final = main_driver_network(requested counts/mode/limits/passive options)
early = main_driver_network(voltage drive, counts1/1, no limits or passive,
                            same entered level, Rg, driver losses, active transfer)
OD3 mouth states = early.volume_velocity * ripole_horn_load mouth ratios
OD3 driver motion/current/powers = final
```

A final passive network has active transfer1 at the early source boundary.
Its unchanged Rg still participates in that early source. Do not multiply OD3
mouth states by final Q, or infer output power from their local P/Q in these
source-option cases. Native selected output pressure uses FINAL acoustic face
powers with EARLY signed mouth-flow phases. This intentionally preserves the
original program's differing numerical planes.

## Fixture packets and flags

Existing operations190–193 select PH1–PH4;210 remains the earlier OD3 prefix.
New211 executes original1167630 through return-PC116bfd6, the1187cf8 terminal
voltage store AFTER source options, before unrelated display-array/chart work.
Both210/211 restore1134990's original prologue in the private image. Input:

`[f,MmdGrams,Cms,preparedRe,Bl,Rms,LeMillihenries,level,Rg,flags,Hmag,Hphase]`.

The fixed geometry/driver-area/loss-model parameters are those in
`options-source-boundary.md`. Flags:

| Value | Meaning |
| --- | --- |
| 1 | empirical Lossy Le |
| 2 | complex compliance |
| 4 | advanced coil |
| 8 | additional series2/parallel3 |
| 16 | PH infinite continuation |
| 32 | forced velocity, native11872a8=2 |
| 64 | forced acceleration, native11872a8=3 |
| 128 | maximum output; five constraints enabled |
| winner<<16 | set one constraint threshold to .001; winner1..5 |
| 1024 | ordinary four-branch series passive network, native11889f0=3 |
| 2048 | Le Cleac'h passive network, native11889f0=4 |
| 4096 | OD3 late driver diagnostics packet |
| 8192 | continue through original final phase conversion |
| 512 | rear selector for OD3 final phase |
| 16384 | combined selector for OD3 final phase |

Flags select deliberately narrow fixtures; combinations are not arbitrary UI
state emulation. Prepared active transfer is supplied after native entry
initialization; original passive filtering then transforms it normally. Original
rounding remains restricted to unchanged quarter-ohm prepared values.

Maximum-output fixture supplies original six-entry Variant workspace and enable
flags, with thresholds inputW100/terminalV50/sourceA10/driverW80/excursionMm5.
Each winner case changes only that threshold to .001. Five selectors execute
original comparison order. Both earlier driver-scaling counts are1; additional
array counts are independently2/3 when enabled. Disabled/tie behavior remains
covered by the existing main-driver qualification, not newly exhaustively retested.

Passive fixtures use original global component/connections arrays. Ordinary
branches are S(2,47,1.5), S(8,100,.8), S(1,22,2.2), S(12,68,.3) in native R/C/L
units; Le Cleac'h components are(2,47,22,1.5,8,100,1,22,2.2,12,68,.3). All network
and source arithmetic remains original; Windows exception bookkeeping is the
only newly neutralized code in1121f10..1124680 and1124680..11262b0.

Normal211 output:
`[PfirstRe,Im,QfirstRe,Im,PsecondRe,Im,QsecondRe,Im,finalDriverQcgsRe,Im]`.
The first eight fields retain their early cgs mouth plane; final driver Q is
converted from SI to cm³/s only in the capture helper for direct comparison.

With4096 output is
`[systemZRe,Im,currentSlotRe,Im,finalDriverQsiRe,Im,frontW,rearW,winner,terminalV]`.
Ordinary voltage slots are branch current after dividing by parallel count;
maximum-output code multiplies them back to system current. Tests preserve this
native distinction and compare the corresponding MainDriverResponse fields.

PH outputs retain `[QmouthcgsRe,Im,PmouthcgsRe,Im,driverQcgsRe,Im]`; fields6–9
now carry winner plus the first three original maximum-current candidates.

## OD3 combined correction: flows, not pressures

The prior radiation helper's input labels were wrong. Native original2796–2804
reads first mouth Q from frame slots6e0/1f0 and second Q from3a0/680. Existing
141/210 captures identify pressure slots324/610 and5a0/100 separately. The
combined pressure phase correlation therefore uses SIGNED CYLINDER MOUTH FLOWS.

`ripole_radiation_pressure` now names its inputs first_mouth_flow and
second_mouth_flow; positional arithmetic is unchanged. Root must pass the signed
rear/front mouth flow fields, not their local pressures. It still uses final
face powers, spacing's sin(k*d)/(k*d) factor, and no opposite-phasor cancellation
sentinel. Actual original-entry combined-pressure results now qualify this
binding; older synthetic142 arithmetic tests could not distinguish a mislabeled
physical input. The original full-path tests assert all three selected pressure
outputs against original118744c, including the corrected combined flow binding.

## Original final phase

Flag8192 continues actual PH/OD3 execution through the final phase conversion.
It supplies three unused display-array workspaces at1188784/118873c/1188720
and SI air constants344m/s/1.205kg/m³, then stops after118745c(reference radians)
and1187740(display degrees) are stored. No flow, driver/source reference or
phase value is injected at that boundary.

OD3 output:
`[degrees,referenceRadians,driveReferenceRe,Im,QsecondcgsRe,Im,QfirstcgsRe,Im,selectedPa,frontW]`.
PH only fields0/1 and8 are reported by this capture. Source tests cover actual
voltage, counts, forced/limited and passive paths as appropriate. With an
ordinary unfiltered real source reference V:

- PH: phase_outputs(finalQ*mouthRatio,V).
- OD3 front: phase_outputs(earlyQ*secondMouthRatio,V).
- OD3 rear: phase_outputs(earlyQ*firstMouthRatio,V), already signed.
- OD3 combined: phase_outputs(earlyQ*(first+second mouth ratios),V), exact-zero
  reference fallback uses current prepared filter phase.

Forced/max modes instead reference their reconstructed required source voltage;
root sweep may keep its existing voltage/active-filter-only guard. Loaded passive
source response and phase execution are qualified here, but frequency-dependent
passive sweep orchestration is not automatically enabled by this receipt.

## General-main rear-only phase and the closed-first-caption flag

New operation220 executes original10e2009 through the same final phase stores,
with synthetic original frame slots for rear Q and unfiltered voltage, plus
word1187662. Packet is`[outwardRearQRe,Im,voltageRe,Im,closedCaptionFlag]`.
Native frame rear flow slots are130/350; source-reference slots310/520.
Ten cases cover both flag branches, axes, zero flow and signed/complex source.

Flag0 computes phase_outputs(-outwardRearQ,V); flag1 computes
phase_outputs(outwardRearQ,V). The flag is not a vent or passive-radiator flag:
007ce7a0.c6935 sets it alongside writing first horn caption3='Clo',6969 clears
it on removal, and009b74b0.c890 restores it when saved caption3=='Clo'. Those
bindings are static reconstructed-source evidence, not UI execution.

Current open-main normal vented/PR/CH APIs have no'Clo'first-horn dispatcher,
so their rear phase uses flag0 and NEGATIVE outward rear Q. OD3's separate
signed rear flow uses the positive convention above. This establishes existing
rear-only phase without adding the excluded closed-front enclosure dispatcher.

## Focused verification

New five-test source-option group executes108 original calls: PH forced/max29,
PH passive10, OD3 late driver diagnostics28, specialized full phase/pressure31,
and general-main rear phase10. Two retained prior source tests add35 calls.
Final focused receipt`validation-specialized-source-options.json` records
7 tests/143 native calls, all passing, and source/input/output/artifact hashes.
The source list includes the closed-caption flag binding exports.

This is bounded original-entry arithmetic and numeric workspace qualification.
No Windows startup, chart/export/UI runtime, giant grids, arbitrary option
matrix, new topology or physical hardware validation is claimed. Root owns
calculator integration and the later combined whole-tree gate.


Count-limit source-phase clarification: later TH front-expansion focused gate
adds PH all four modes and OD3 all three selectors with additional counts2/3
and maximum output. Their required source reference uses system_current after
native multiplication by parallel count. Forced branches retain branch/current
reference. See th-front-expansion.md for that discriminator and named receipt;
the earlier7/143 receipt remains unchanged.
