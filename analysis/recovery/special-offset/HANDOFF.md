# Special offset checkpoint — 2026-11-27

The independent-face acoustic, source, and front/rear/combined selector are recovered. This fixture covers the `0x11876b8` PR, vented and closed routes. The coupled-front path has a separate load and fixture.

## Files and reproduction

- `hornresp_special_offset.py` contains the acoustic network, normalized source states and selected outputs.
- `tests/test_special_offset.py` compares original x86 load, source, mouth flow, pressure, power and phase.
- This directory owns a private fixture, captured source evidence and a hash receipt.

```
python analysis/recovery/special-offset/build_native.py
python analysis/recovery/special-offset/validate.py
PYTHONPATH=tests:. python -m unittest test_special_offset -v
```

The private builder copies the mapped PE, removes Windows SEH bookkeeping in selected functions and restores the original `0x1134990` prologue before every special-offset execution. The arithmetic and branches in `0x1135b80` execute as shipped. Numeric Variant and COM controls come from bounded fixtures. Decimal end corrections use `round_r8(...,2)`, qualified separately by the native runtime-rounding tests.

## Root integration contract

`SpecialOffset(segments, port, entry_index=1, mode='vented', passive_radiator=None, sealed_front_chamber=None, leakage_resistance=0)` is accepted by both `calculate_horn` and `calculate_sweep`. `segments` are existing `NativeHornSegment` values. Three entered segments select S2; four support S2 or S3. Con/Exp/Par/Cyl are admitted. This is a dual-closed line with a side termination before the last segment. The typed geometry uses already parsed fields.

`classify_special_offset_controls` covers the `0x909df0` prepared-control
classifier for OD, OD1 and CH1. The source compares the closed-mouth mask,
the L34/L45 dimensions, control 29 and control 32 (Ap/Sp1 and Lpt/Cmp/Lp),
the rear chamber pair (28 and 31), and the secondary pair (30 and 33).
The exact captions take part in multiple tests. The numeric mode may first
be assigned PR according to Cmp and then overwritten by the Ap or Lp
conditions. The OD1 alternate branch requires L45 and an absent rear
chamber. The independent side flag allows CH1 routing without a nonzero
numeric termination mode. The result reports both words, the mode name,
the sealed opposite face flag, and whether to select the coupled CH1
route. Earlier UI label parsing/topology validity checks and subsequent
form actions remain outside this prepared-control entry.

`prepare_special_offset_selection(segments, controls, ...)` connects parsed
`SpecialOffsetControls` to the calculator. It returns `(geometry, topology)`.
Vented, closed and passive-radiator OD/OD1 become `SpecialOffset`, and a
classified CH1 becomes `SpecialOffsetCoupled`. Both typed choices use
`topology='normal'` in the calculator. When neither special route is active,
the original prepared segments and dispatcher topology pass through. The
adapter creates an ordinary cylinder from the Lpt/Lp fields, or a zero-length
mount for a prepared passive radiator. Supply a prepared `SpecialOffsetPort`
when the port is tapered, end-corrected or translated from other captions.

The raw L34/L45 fields control selection. The separate segment argument is the
prepared acoustic path. This adapter does not translate a zero-length section
into an analytic profile. Entering the native OD1 solver directly with zero L34
and unequal S3/S4 produces a division by zero in its conical section helper
0x10c9ec6 in the private fixture. The source test covers the three ordinary
special terminations, two driver entry positions, the coupled CH1 branch and
the normal OD fallback.

`SpecialOffsetPort(mouth_area_cm2,length_cm,throat_area_cm2=0,profile='Con',end_correction=False)` describes the side termination. A zero/equal throat area selects a cylinder. A tapered branch uses its entered length without cylinder end correction. Closed mode uses only a cylinder and bypasses end correction. PR mode bypasses the tube, requires its length/throat/correction options zero, and uses the existing prepared `PassiveRadiator` object. The opposite driver face is piston(Sd), or a sealed cylindrical chamber from `(litres,depth_cm)` when explicitly selected for vented/PR. Positive leakage shunts the line only when that opposite sealed chamber is absent; zero/negative leakage bypasses the shunt.

`special_offset_load(selection,f,Sd,space=2,c=34400,rho=.001205)` returns:

- `first_face_impedance`: the direct/opposite driver face in cgs.
- `second_face_impedance`: the closed-line acoustic load, including the native leak shunt.
- `input_impedance`: their sum. Bind the two faces directly to existing `main_driver_network`, once.
- `side_volume_velocity_ratio`: native side output divided by diaphragm volume velocity. Multiply by the **final** main response flow; unlike OD3, this solver propagates mouth states after counts/forced/limits/filter mechanics.
- `side_pressure_per_driver_volume_velocity`: emitted air pressure/Q in cgs for vented/PR. Multiply by main SI Q and1e5 for Pa. PR air pressure uses piston radiation, not its mechanical diaphragm load.
- `side_radiation_impedance`: piston air load, or None for closed mode.
- `side_path`: states from driver junction toward the side junction, normalized to total diaphragm Q; the final state precedes the side-flow split. It does not include the side tube.
- `radiators`: existing `EnclosureRadiator` tuples, first direct front and then the rear side outlet for vented/PR. These contain native flow ratio, air-pressure ratio, area and side sign. `radiation_face_impedances=None`; no alternate early source solve.

For outward power use each radiator's `radiation_impedance.real*abs(main.Q*ratio)**2*1e5`. The main driver's rear power is power delivered into the entire line. Pass the side outlet's own radiated power to the selector.

Closed mode has no emitted side radiator. The original side display uses the closed branch-entry flow and its finite `1e99+i1e99` closure, so the typed calculator exposes front output only. A sealed opposite face keeps its acoustic chamber impedance and contributes zero emitted power.

### Output and phase

`special_offset_output(f, front_power, side_power, front_flow, side_flow, drive_reference, filter_phase, *, radiation, spacing_cm, space_factor, sound_speed_cm_s, density_g_cm3, diaphragm_flow)` returns `pressure` (Pa RMS), `spl_db`, `phase_degrees`, `reference_phase_radians` and `cancelled`. The powers are in watts. Both flows use the same units and retain their native outward propagation signs. For the independent face, front flow is the final diaphragm flow. For a distributed front path, pass the emitted front flow and supply the final diaphragm flow separately.

- Front and rear pressure are the square root of their selected power times `rho*c/(pi*space_factor)` in SI. Combined pressure uses the two power-derived amplitudes, the cosine of the phase difference between front and sign-reversed side flow, and `sin(k*d)/(k*d)` on the interference term when spacing is nonzero.
- Phase uses the front, negative side, or front-minus-side flow. The shared phase routine adds the native quadrature rotation, subtracts the source reference phase, and wraps once. For the combined branch, exactly zero computed phase uses the stored filter phase for the reference radians.
- Exactly equal diaphragm and side flow with zero spacing sets display phase to zero and SPL to -990 immediately. Native `0x118744c` and `0x118745c` retain their previous values. Pass `previous=SpecialOffsetOutput(...)` to preserve them. Omit it for the initial zero pressure and phase reference.
- Zero pressure or an SPL below -200 dB gives the -990 sentinel. The combined, zero-spacing branch also returns the sentinel for pressure below 2 pPa. With `zero_drive=True`, the typed result represents the chart state at the original efficiency division by zero. Front, rear and spaced combined outputs write SPL -990 while preserving pressure, reference and displayed phase. Unspaced combined also writes phase zero and sets the cancellation latch before the division.
- Original sweep calculation advances the latch in center, lower-delay, upper-delay order for each frequency. Capture each center result before the two delay samples advance the same state.

## Validation scope

The seven tests cover all three `0x11876b8` selectors, 3/4 segments, S2/S3 entries, Con/Exp/Par and equal-area Cyl, sealed opposite face, positive/negative leakage, tapered side branches, and enabled cylindrical end correction. The original source-to-mouth prefix covers series/parallel counts, forced velocity/acceleration, maximum-output constraints, lossy inductance factor, compliance loss, advanced coil, passive filters and Le Cleach filters. The output comparisons include nominal front/rear/combined, spaced and unspaced output, active filtering, and forced velocity/acceleration. Exact selector inputs cover cancellation, both phase wrap directions, the filter phase fallback and SPL floors. Prepared driver and PR values must remain consistent with the existing setup stages.

## Source landmarks / resume

- Dispatcher116e580 chooses1135b80 when11876b8>0 or low11871b4 is nonzero.
- Selection classification909df0 around saved lines11800–12636 sets11876b8=1 PR,2 vented,3 closed and separately writes the side and sealed opposite face flags.
-1135b80 calls actual1134990 source setup, then constructs opposite face, reverses upstream closed segments, constructs closed downstream tail, constructs side termination and parallels the branches. Saved source lines~2877–3520 form mechanics/count/forced/limit/filter source;~3523–4450 propagate side flows and emitted air pressures;~4450 onward outputs powers and selectors.
- Acoustic fixture320 stops at returnPC1139ad1 before acoustic cgs→SI conversion.321 stops at first original10^-7 power call after mouth/pressure propagation.325 captures actual front and side air pressures at the same boundary.324 and330–335 continue through actual powers and stop when1187cf8 is stored, before pressure-display pointer/UI use.
- Operations 340–345 match the prepared source packets of 330–335. Operation is `340+(entry_index-1)*3+(mode_code-1)` for PR=1, vent=2, closed=3. Add flag 512 for rear, 16384 for combined, or leave both clear for front. Add bit 20 to supply 175 cm spacing. They continue through `0x113eaf7` and capture pressure, SPL, display phase, reference phase, the two powers and both complex cgs flows.
- Operation 346 supplies exact selector inputs at `0x113ea97` after real geometry/source execution. The request is `(selector, spacing_cm, front_Q_re, front_Q_im, side_Q_re, side_Q_im, source_re, source_im, front_W, side_W, filter_phase, previous_reference)` at 100 Hz. The capture matches 340–345. A seeded previous pressure of 0.125 Pa makes the exact-cancellation latch observable.
- Operation 347 seeds the four chart globals and supplies true zero drive to the original source. It captures those globals, the two powers, the fault caller and the cancellation flag at the attempted zero division. The test covers PR, vented and closed calculations, including both combined spacing cases.
- Operation 348 executes the original prepared-control classification block `0x920112–0x922170`. The fixture supplies the COM text box and caption callbacks and captures the mode, side and sealed-opposite flags immediately. Twenty cases cover OD, both OD1 branches, CH1, caption precedence and absent, signed or paired fields.
- The numerical boundary ends at the completed selector before the optional impedance display or VB6 cleanup.
