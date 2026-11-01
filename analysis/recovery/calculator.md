# Integrated calculator

`hornresp.calculate_horn` connects recovered horn loads, an optional rear
chamber and the electromechanical driver core. It calculates one frequency;
`calculate_sweep` also exposes the native grid and qualified phase/delay outputs. Input lengths/areas use cm/cm²,
Mmd uses grams, Cms m/N, Re ohm, Bl N/A, Rms N*s/m and Le mH.
Mmd excludes air loading. Defaults are c=34400 cm/s and rho=0.001205 g/cm³.

```python
from hornresp import DriverParameters, NativeHornSegment, RearChamber, calculate_horn

driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
horn = [NativeHornSegment("Con", 100, 250, 30),
        NativeHornSegment("Exp", 250, 500, 45),
        NativeHornSegment("Hyp", 500, 1200, 70, .5)]
responses = [calculate_horn(f, horn, driver, RearChamber(30))
             for f in (20, 30, 40, 60, 80, 100, 200, 400, 800)]
for r in responses:
    print(r.frequency_hz, r.driver.spl, r.driver.electrical_impedance,
          abs(r.driver.displacement) * 1000)
```

The columns are Hz, power-derived reference dB SPL, complex electrical ohms
and RMS displacement in mm. `r.spl` selects the requested front/rear/combined
output; `r.driver.spl` always reports the front output. Rear/combined selection
is available for CH, OD3 and normal horns with a vented or passive-radiator `RearChamber`. Other rear-port/direct-radiator sums,
directivity and room gain are not integrated. `mouth_pressure`
is the complex local mouth-plane pressure in Pa, a different quantity from
far-field pressure. Mouth volume velocity is complex m³/s RMS.

| Selection | Integrated path |
|---|---|
| `topology="normal"` | Serial finite horn, or analytic infinite continuation with `infinite=True` |
| `topology="OD"/"OD1"/"OD2"` | Driver at S2/S3/S4; parallel downstream and reversed closed upstream paths |
| `topology="OD3"` | Four conical/cylindrical paths; front, rear or combined radiation |
| `topology="TH"` | Three/four segments, driver coupled between S2 and S3/S4; optional distributed front/rear chambers and front/rear ducts |
| `topology="TH1"` | Four segments, driver coupled between S2 and S3; optional distributed front/rear chambers and front/rear ducts |
| `topology="SH1"` through `"SH4"` | Closed stub at the selected junction; supply `stub=NativeHornSegment(...)` and optional `stub_neck` |
| `topology="CH"` through `"CH3"` | Front and rear horns; select `radiation="front"`, `"rear"` or `"combined"` |
| `topology="PH1"` through `"PH4"` | Four main segments and three `loop_segments`; finite or infinite continuation |
| `ProfileHorn(...)` as the segments argument | Normal finite Bes/Exp/Hyp/Obl/Rad/Sph/Tra/Lec acoustic sampling |
| `fillings=[HornFilling(10000,-40), None, ...]` | One entry per finite normal analytic segment; Con/Exp/Par filling and unchanged air segments |
| `FrontChamber(500,100)` | 500-cm³ distributed front chamber with 100-cm² area; `lumped=True` is also available outside TH/TH1 |
| `front_duct=FrontDuct(75,12)` | TH/TH1 75-cm² front duct, 12-cm entered length, after an active distributed front chamber |
| `rear_chamber=DistributedRearChamber(3,20)` | TH/TH1 3-litre distributed rear cylinder, 20-cm depth, 150-cm² area |
| `RearChamber(30)` | 30-litre lumped sealed rear chamber |
| `RearChamber(30,50,10)` | 30-litre chamber, 50-cm² cylindrical port, 10-cm length; normal horns expose rear/combined output |

Offset/tapped paths currently accept Con/Exp/Par/Cyl segments. Serial analytic
paths also support Hyp and Bes. `ProfileHorn` uses the actual acoustic sampler's
distinct reverse/forward arrays. Its parameter and cutoff arguments retain
the native profile meanings. Le Cleac'h length must be the prepared length
from its geometry construction; arbitrary lengths are not substituted.
Other topologies and unsupported options are rejected explicitly.
`space_factor` is the native numeric argument,
**not steradians**. Port end correction is supplied explicitly; UI defaults
are not silently guessed.

`HornFilling(airflow_resistivity_mks, tal_percent=100)` uses mks rayls/m and
the entered integer Tal percentage. Positive Tal fills from the mouth;
negative Tal fills from the throat. Zero Tal or resistivity bypasses filling;
either signed 100 fills the whole segment. These placements follow the actual
entry/caller code, which differs from the supplied help text. Filling is not
enabled for sampled profiles, infinite horns or other topologies.

With filling, the native main-driver reference power used for `driver.spl`
and front output includes absorption: it is based on the real throat load.
The recovered main block writes this power before forward mouth propagation.
Transmitted mouth power is separately available as
`(r.mouth_pressure * r.mouth_volume_velocity.conjugate()).real`.
The calculator preserves this reference-output convention rather than calling
it loss-corrected far-field SPL. The filled acoustic caller and main driver are
qualified as an injected-load composition, not an uninterrupted application run.

PH loop segments run from native area field28 to the driver, then field29,
then field30, with lengths31/32/33. Supply the first two pieces with the correct
interpolated driver area. PH has no extra chamber support yet. Its output power
uses the reported mouth flow and radiation resistance; infinite PH reports the
input of the final main segment. OD3 front is its second mouth and rear its
already signed first mouth. Its combined output uses the sum/correlation of signed mouth flows,
whereas CH uses the ordinary opposite-face flow convention. `spacing_cm` applies
to combined output only. CH accepts front/rear chambers and a front neck; OD3 rejects additional chambers.

For a normal vented rear chamber, `rear_mouth_volume_velocity` and
`rear_mouth_pressure` report outward complex RMS flow and pressure at the port
mouth, including leakage and the supplied added port length. The combined
pressure helper applies the opposite-face phase convention; the mouth fields
do not receive a second sign inversion. `main_driver.rear_acoustic_power`
excludes leakage dissipation and equals the lossless port's mouth power.

TH/TH1 rear cylinders use the explicit `DistributedRearChamber` type through
the existing `rear_chamber` argument; `RearChamber` is rejected for TH/TH1. Distributed rear volume or
depth zero bypasses that path. `FrontDuct` is accepted only for TH/TH1 and
uses the entered length without radiation or added end correction. Either
duct area or length zero bypasses the duct; front volume or area zero, or an
absent front chamber, bypasses the entire front chamber/duct path. Geometry
must be finite and nonnegative. For example:

```python
from hornresp import DistributedRearChamber, FrontChamber, FrontDuct

# tapped_segments contains three/four TH segments, or four TH1 segments.
r = calculate_horn(100, tapped_segments, driver,
                   DistributedRearChamber(3, 20), topology="TH",
                   front_chamber=FrontChamber(800, 160),
                   front_duct=FrontDuct(75, 12))
```

TH rear ducts use `rear_duct=HornDuct(area_cm2,length_cm)`; their order is duct
then rear chamber, unlike the front chamber-then-duct path. Zero rear volume or
depth bypasses that entire rear path. TH leakage and lumped TH chambers remain excluded; the recovered front
expansion option is described below.

SH accepts `stub_neck=NativeHornSegment(...)`. CH accepts `front_neck`,
`front_chamber`, and either a `DistributedRearChamber` or a `RearChamber`.
CH1/CH2/CH3 require cylindrical necks; CH also permits Con/Exp/Par. An active
front chamber is required for the neck to participate. Both active CH chambers
share one lumped/distributed selector; mixed selectors are rejected. CH does
not accept a separate rear port, lining or leakage. Both path-flow factors
are included in the returned mouth states.

For normal horns, `RearChamber(..., depth_cm=47)` selects a distributed cylinder;
zero depth retains lumped behavior. Load and port-output propagation use the
same depth. Sealed chambers reject leakage: the original sealed branch skips
that calculation. Lining is a separate sealed selector, for example
`RearChamber(40, depth_cm=47, lining_thickness_cm=2,
lining_flow_resistivity_native=10000)`. The driver area supplies its radiation
transition. Lining cannot be combined with a port or leakage.

The calculator uses `main_driver_network` (original `0x10d8070` arithmetic).
`DriverParameters` supports complex compliance, advanced coil losses and the
empirical inductance/Bl adjustment. Without thermal preparation, Re and advanced
R0 are supplied as prepared parameters. With `temperature_c`, the calculator
applies the recovered thermal product and actual VB-compatible two-decimal
rounding described below.
`filter_response` supplies an active/EQ complex voltage transfer. Additional
counts use `series_count` and `parallel_count`, on already-prepared effective
driver parameters. `scale_driver_parameters` exposes the separate effective
parameter preparation. Additional counts affect total power; reference SPL
and mouth states retain the native effective-radiator convention.

`drive_mode="voltage"`, `"velocity"` or `"acceleration"` selects the recovered
main branch. The `voltage` argument carries V RMS, m/s RMS or m/s² RMS respectively.
`drive_limits=DriveLimits(...)` takes precedence and selects the minimum branch
current constraint. Passive networks use either four `passive_branches` tuples
(connection S/P, resistance ohm, capacitance µF, inductance mH), or twelve
`le_cleach_components` in the recovered component API order. Active and passive
filters are mutually exclusive. Returned electrical impedance is the native
network input impedance; current/power retain the native load-side display
conventions and are not relabelled as full filter-input power.

PH finite/infinite and OD3 unit-count voltage sources are qualified through
original source-to-mouth continuations, including loss compliance, advanced
coil, empirical Le loss and a prepared active filter. PH and OD3 now also accept additional counts, forced motion, maximum-output
limits and passive filters. PH mouth states follow final driver Q. OD3 stores
mouth states earlier: unit-count voltage drive with the same entered level,
source resistance, driver losses and prepared active transfer. Its later driver
motion/current/powers use the requested counts/forced/limits/passive settings.
Consequently OD3 mouth P/Q need not imply the returned final driver power.
Selected output uses final face powers and early signed-mouth-flow phases.
This reproduces the original ordering, rather than enforcing physical consistency
between two values the original program calculates at different stages.

## Composition and evidence

Native acoustic impedance Z in g/(cm⁴*s) becomes SI impedance with `Z*1e5`.
The driver sees reflected mechanical impedance `Sd_m²**2*(Zfront+Zrear)*1e5`.
Its complex SI volume velocity is multiplied by the horn's normalized flow
and pressure states. Pressure conversion therefore multiplies the native
pressure-per-volume-velocity state by SI driver volume velocity and `1e5`.
Offset and tapped mouth states additionally use the mouth-path flow fraction.

For tapped horns the two face loads are **coupled**. Their sum enters driver
mechanics; neither individual real part is interpreted as independent
radiated power. Both faces can exchange power with the network. Conical
tapped integration cases independently verify mouth-plane power against
the power from the total load. Distributed chambers and the front duct are
already included in that sum. Consequently `r.rear_impedance` is zero for
TH/TH1: the driver receives the coupled total once. The mouth-flow fraction
comes from inter-entry pressure divided by the downstream load; subtracting
one from inter-entry flow is invalid with an active distributed rear path.

`tests/test_calculator.py` executes original radiation/load routines followed
by the original driver core with the resulting acoustic load injected:

- 28 mixed Con/Exp/Par/Hyp serial cases with absent, sealed or vented rear chambers.
- 15 offset cases, using the complete original load dispatcher.
- 10 TH/TH1 cases, using the original tapped solver's entry-through-coupling prefix.
- SH and CH compositions, including CH combined pressure.
- Actual main-driver compositions with coil/compliance losses and active filtering.
- All eight sampled profile families through the native sampler, propagation and main driver.
- OD3 front/rear/combined selection through original load, signed mouth and pressure blocks.
- PH1–PH4 finite/infinite load and mouth composition; mouth-power conservation.
- TH/TH1 distributed front chambers through the original coupled-load prefix and main driver.
- Normal vented output through original main-driver, chamber/port continuation
  and combined-pressure blocks (`tests/test_calculator_vented.py`), including
  leakage, zero port length, prepared added length and spacing.
- Normal Con/Exp/Par signed, empty and full filling through the actual Tal/load/
  forward caller followed by the main-driver numeric boundary
  (`tests/test_calculator_filling.py`).
- TH3/TH4/TH1 distributed rear chambers and front ducts: 27 bounded native
  prefix/main-driver compositions with nominal, individual zero bypass and
  front+rear cases, plus geometry/topology rejection checks. Operations133–135
  and126–128 run original0x10e4180 through0x10e8f76; each composed load then
  enters actual main-driver operation140. The focused calculator command
  `PYTHONPATH=tests:. python -m unittest discover -s tests -p "test_calculator*.py"` runs the current calculator gate.

The older injection fixture skips original acoustic preparation between 0xa200e9
and 0xa20868. The rest of the native driver arithmetic executes unchanged.
Thus these are **native arithmetic compositions**, not whole-application
input-to-chart runs. Rear chamber inputs in this integration test use the
separately checked Python chamber functions; the driver fixture's own suite
also runs its complete original driver/chamber/port routine.

Power/voltage scaling tests distinguish an inherited approximation from a
translation error: the native parabolic matrix's approximate Bessel functions
give determinant errors up to about 1e-8 on the mixed test grid. The test checks
the measured power change against the matrix determinant product; no matrix
normalization or broader native-comparison tolerance conceals it.

The newer main-driver fixtures similarly inject the separately obtained loads
at the actual main solver boundary. These tests establish the composed numerical
paths, not uninterrupted execution of the whole application. Newer PH/OD3
source-entry fixtures also execute their original specialised source and driver
branches through selected mouth and phase outputs. Windows startup, original UI coercion, chart export
precision and unsupported options remain outside this qualification.


## Native sweep and directivity boundary

`calculate_sweep(segments, driver, rear_chamber=None, frequency_scale=10, **options)`
returns `HornSweep`. It samples the original 545-frequency grid, including guards
(native indices -10..534). `phase_degrees`, `reference_phase_radians`,
`group_delay_ms` and `reference_group_delay_ms` have the same indexing as
`responses`. Only the first delay stream receives the original column-6 cleanup.
`unwrapped_phase_degrees` spans native -8..533 (542 values); this is the fixed360
loop. `phase_processing="ordinary"` or `"alternate"` additionally enables the
qualified extrapolated series and amplitude-window time correction. The returned
`extrapolated_phase_radians` spans -10..533; `excess_phase.phase_radians` spans
-8..533. `excess_phase` also reports delay_ms, band indices and both native phase
sums. Missing/degenerate bands that require native out-of-array reads are rejected.

Sweep phase accepts the supported voltage, forced, limited and passive drive modes.
Front and ordinary combined phase are bound to physical mouth flow and the
unfiltered drive reference; combined uses front minus outward rear flow.
Rear-only phase uses negative outward rear flow for supported ordinary paths,
but positive already-signed first-mouth flow for OD3. OD3 combined phase uses
the sum of its signed mouth flows. `main_driver.drive_reference` preserves the
original source convention: unfiltered entered voltage for voltage/passive drive,
and `(system Zi + Rg) * system_current` for forced/limited drive. In the forced
branch this current is the branch current; maximum-output code includes the
parallel count. `main_driver.filter_response` retains the actual loaded transfer,
including passive networks, for the combined exact-zero phase fallback.
The native reference-delay stream deliberately retains its fixed .2-Hz divisor
when frequency_scale differs from10.

`piston_output` is available explicitly from `hornresp`; it binds the recovered
direct-radiator driver-area/rear-port-area rules and angular grid. It is not
a generic horn-mouth pattern and is not automatically applied to horn results.
Complete direct-radiator mode selection remains outside this integration batch.


## Passive radiator and numeric driver conversion

`RearChamber(30, passive_radiator=PassiveRadiator(500,80,.0003,2))` selects a
passive radiator instead of a port. The passive-radiator fields describe one
unit: area cm², moving mass g, compliance m/N, mechanical resistance N*s/m,
optional added mass g and integer count. The count scaling is applied once.
It supports normal lumped/distributed chambers, optional leakage, and
front/rear/combined outputs. Port and lining selectors are mutually exclusive
with a passive radiator.

For PR output, `rear_mouth_pressure` is the original total diaphragm-face
pressure, including mechanical loading. Consequently `Re(P*conj(Q))` includes
mechanical dissipation. `main_driver.rear_acoustic_power` applies the original
pure-radiation/total-resistance fraction and reports the radiation component.
For sealed lined chambers, the native rear-load power includes absorption and
the high-frequency piston blend; it does not establish emitted rear radiation.
Those sealed chambers do not support rear/combined radiation selection.

The public module exports `thiele_small_to_electromechanical_numeric` and
`electromechanical_to_thiele_small_numeric`. Forward conversion requires
`prepared_cms_m_per_n` explicitly, because the original scientific formatter
changes Cms before subsequent arithmetic. Outputs remain before decimal
rounding. Inverse conversion returns Fs, Vas and Qes/Qms before rounding; it
does not silently calculate Qts from the unrounded quality factors. See
[conversion evidence](profiles/DRIVER-CONVERSION.md).


## Rounded thermal and port preparation

`temperature_c=120` enables thermal loading for normal
voltage-driven horns with filters and maximum-output limits disabled. The ordinary
coil uses rounded heated Re; the advanced coil uses rounded heated R0. Input
driver parameters are immutable. Fractional numeric temperatures first pass
through the recovered literal0 formatting and numeric coercion. This formatter
uses15-significant-digit canonicalization and halfway-up decimal formatting:
20.5 becomes21, and the immediately lower binary neighbor also becomes21.
This differs from rtcRound's scaled-even ties. Arbitrary textual UI inputs and
locales remain outside the numeric API. Component preparation, actual VB rounding and original
main arithmetic are tested as a composition, not a full Windows UI run.

`RearChamber(30,50,10,port_extra_correction=True)` computes the original optional
extra length and rounds it to two decimals. It cannot be combined with explicit
`port_added_length_cm`. The radiation length is not added again. Both load and
output propagation use the same prepared extra length.

`round_r8` is also publicly available. Its qualified numeric behavior comes from
six supplied KB924053 OLEAUT32 variants and actual supplied VB rtcRound, with
nearest/53-bit floating-point setup. It preserves scaled-binary64 tie handling;
Python decimal rounding and the linked Wine VarRound implementation are not
substitutes. See [runtime evidence](runtime-rounding/HANDOFF.md).


## Complete rounded driver conversions

`thiele_small_to_electromechanical(Sd, Re, Fs, Vas, Qes, Qms)` applies the original
scientific Cms preparation and decimal output rounds. Its result includes
`sd_cm2`, `re_ohm`, `bl_tm`, `cms_m_per_n`, `rms_ns_per_m`, `mmd_grams` and
`cms_scientific`. The text uses a decimal point; prepared English/German numeric
locale tests yield the same numeric Cms. For example:

```python
from hornresp import thiele_small_to_electromechanical, DriverParameters
p = thiele_small_to_electromechanical(500, 6, 40, 100, .4, 5)
driver = DriverParameters(p.sd_cm2, p.mmd_grams, p.cms_m_per_n,
                          p.re_ohm, p.bl_tm, p.rms_ns_per_m, .5)
```

`electromechanical_to_thiele_small(Sd, Re, Bl, Cms, Rms, Mmd)` returns rounded
Sd/Re/Fs/Vas/Qes/Qms/Qts. Qts is computed after rounding Qes and Qms, as in the
original. Its final `mms_grams` array field is recomputed from rounded Fs and
input Cms, and is itself unrounded. Both methods retain the native field bounds.
The earlier `_numeric` APIs remain available at their explicitly prepared
boundaries. Actual original methods, VB formatter, OLEAUT routines and numeric
string coercion run in the isolated runtime-formatting fixture; this is still
not a full UI or arbitrary-locale qualification.

## TH front expansion

`front_expansion=NativeHornSegment("Con",75,275,20)` follows an active TH/TH1
front chamber and duct: chamber * duct * expansion. It accepts Con/Exp/Par/Cyl;
noncylindrical throat area must match the duct area. Cyl uses its own Ap2 area.
This original setup mode disables the separate rear path, so nonzero rear
chamber/duct options are rejected. Zero-valued objects contribute identity and
are accepted. The original setup's all-positive fields and caption/profile guards
are independently checked. Its Par matrix retains the native approximate
Bessel determinant; native mouth propagation is checked without imposing exact
power conservation. See [expansion evidence](topologies/th-front-expansion.md).


## Final integration gate — 2026-11-01

`python tools/validate_native.py` passed 221 tests, including all 45 calculator
tests, and recorded 20,749 original-x86 calls with zero failures/errors/skips.
All 136 receipt hashes match the completed numerical sources and fixtures.
The immutable-named receipt is
`../native-oracle/validation-checkpoint-c36e14186872.json`; its report is
`../native-oracle/test-report-checkpoint-c80f95c95e39.txt`. These are isolated
native and composed numerical checks, not Windows application/UI parity.
