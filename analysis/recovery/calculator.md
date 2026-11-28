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
is available for CH, OD3, open baffles, and normal horns or direct radiators with a vented or passive-radiator `RearChamber`.
Optional `angle_degrees` applies supported direct-radiator angular corrections.
For room gain, select the corrected acoustical power chart on the sweep. `mouth_pressure`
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
| `DirectRadiator(...)` as the segments argument | Infinite baffle, unbaffled driver, flat baffle, H-frame or U-frame |
| `SpecialOffset(...)` | Closed-ended offset line with a vent, passive radiator or closed side termination |
| `SpecialOffsetCoupled(...)` | Four-segment CH1 side-port configuration with a separate front radiating horn |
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

Normal and stubbed horns accept a shaped `front_neck=NativeHornSegment(...)`
from the chamber exit to the horn. OD, OD1 and OD2 use the native cylindrical
adaptor. SH shares its adaptor fields with the absorber neck. The original
selection determines the display plane and angular-chart eligibility.
[Native throat adaptor validation](throat-adaptor/HANDOFF.md)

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

### Angular and time-domain workflows

Use `calculate_directivity` with the same geometry, driver, chamber and source
options as `calculate_sweep`. The outlet selector binds the horn, diaphragm
or vent for the chosen radiation output. A grouped open-baffle output uses
the cosine model. The original selector requires eligible finite geometry,
radiation space and speaker count. Multiple horn sections on the radiating
side, grouped enclosure outlets, maximum-output and thermal modes have
no single directivity chart. An individual outlet can still be eligible
when an enclosure has several. [Outlet selection and native profiles](polar/HANDOFF.md)

```python
from pathlib import Path
from hornresp import (
    ActiveFilter, Crossover, DriverParameters, EqualizerBand, NativeHornSegment,
    calculate_directivity, calculate_filter_chart, calculate_filter_impulse, calculate_sweep,
    plot_curve, plot_delay, plot_impulse, plot_pattern, plot_phase, plot_polar_map, plot_spectrogram,
)

horn = (NativeHornSegment("Con", 100, 500, 50),)
driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
settings = ActiveFilter(Crossover(1, highpass_hz=60),
                        (EqualizerBand(-11, 150, .8, 3),))
plot_curve(calculate_filter_chart(active_filter=settings).delay)
charts = calculate_directivity(horn, driver, active_filter=settings)
plot_pattern(charts.pattern(1000), decibels=True)
plot_curve(charts.directivity_index())
plot_curve(charts.angular_response(30))
plot_curve(charts.beam_widths())
plot_polar_map(charts.polar_map(normalized=True))

sweep = calculate_sweep(horn, driver, angle_degrees=30, active_filter=settings)
impulse = sweep.impulse_response()
plot_impulse(impulse)
plot_delay(sweep.delay_chart(per_period=True))
plot_phase(sweep.phase_chart("unwrapped"))
plot_phase(sweep.phase_chart("corrected", offset_delay_ms=1.2))
plot_spectrogram(sweep.spectrogram())
Path("angular-impulse.wav").write_bytes(impulse.to_wav(bits=32))

wizard = calculate_filter_impulse(horn, driver, active_filter=settings)
plot_impulse(wizard, compare=impulse)
```

The directivity curves sample 533 frequencies. The map uses 476 frequencies
and half-degree steps. Its normalized mode references the on-axis level at
each frequency. Angular SPL equals power-reference SPL plus the selected-angle
directivity index minus `10 log10(4 / Ang)`. Point and sweep use that same
rule when given `angle_degrees`. The angular result retains its original
power-reference pressure in `power_reference_pressure`. `piston_output` and `horn_directivity`
are also available for individual apertures.

An ordinary impulse uses the pressure and reference phase of the selected
radiation output. Recalculating the angular chart changes the magnitude input
to the native SPL ratio. The Filter Wizard uses that ratio for every output,
and reads the dry reference delay from the previous bin. It accepts
`active_filter`, `passive_branches` or `le_cleach_components`. The impulse has
20,001 raw samples at 48 kHz. The chart is cropped, aligned and normalized.
The WAV includes negative-time samples. Select 16-bit normalized PCM or
32-bit IEEE float with RMS or peak dB offset. `sweep.phase_chart()` restores
standard wrapped phase. Corrected mode uses an explicit delay or fits the
native default to the chart; unwrapped mode exposes the continuous phase.
`plot_phase(chart, previous=earlier_chart)` overlays a comparison trace. At integer truncation boundaries
the reconstructed synthesis can differ from x87 by one PCM count. The spectrogram
contains 339 frequency rows and 481 time samples. Chart functions return
Matplotlib axes and can save figures using `.figure.savefig(...)`. The
numerical APIs and WAV encoder use the Python standard library. Click or drag
to select a chart sample, use the arrow keys to move and Escape to release it.
F4 toggles a supplied previous impulse or phase trace. On the delay chart, L cycles
the 1/f and Claus Futtrup limits. Double-click the plot to switch between
milliseconds and cycles, or double-click the cycle scale to change its range. Double-click the Hypex
schematic title to switch the volume difference between litres and percent.
[Time and export evidence](time-domain/HANDOFF.md) · [Filter settings and natural box parameters](filter-binding/README.md)

## Direct radiators and open baffles

```python
from hornresp import DirectRadiator, calculate_horn, calculate_sweep

baffle = DirectRadiator('h_frame', area_cm2=1000,
                        front_depth_cm=20, rear_depth_cm=30)
response = calculate_horn(80, baffle, driver, radiation='combined')
sweep = calculate_sweep(baffle, driver, radiation='combined')
```

Modes are `infinite_baffle` (default), `unbaffled`, `flat_baffle`, `h_frame`
and `u_frame`. Open baffles provide front, rear and combined outputs and use
the original automatic, rounded acoustic spacing. An unbaffled driver's area
is its effective diaphragm area; a flat baffle must be larger. H-frames have
two depths above 0.1 cm, U-frames one. Short sides use the original diaphragm
radiation bypass. Driver counts and voltage/forced/limited/passive drive modes
use the shared driver calculation.

`DirectRadiator()` accepts a sealed, vented or passive-radiator rear chamber;
without a chamber, both diaphragm faces retain their native air load.
Open baffles calculate their own spacing. On a long face, supply
`front_filling=HornFilling(Fr, Tal)` or `rear_filling=HornFilling(Fr, Tal)`.
Both use outward Tal signs. The selected radiated watts come from the mouth
velocity and radiation resistance. Filling can absorb part of the power
delivered at the diaphragm. The Wizard's U-frame Auto control computes the
resistivity and thickness for the long face. [Native frame loading and radiated watts](frame-filling/HANDOFF.md)
 Lined sealed rear
chambers use the original slower direct-radiator transition, reaching the rear
half-space piston load at four times its transition start frequency.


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


## Distributed enclosure models

```python
from hornresp import EnclosureSelection, EnclosureChamber, EnclosurePort

enclosure = EnclosureSelection('BP6P',
    (EnclosureChamber(30, 40, .4), EnclosureChamber(20, 35, .6)),
    (EnclosurePort(50, 10), EnclosurePort(60, 12)))
response = calculate_horn(80, enclosure, driver, radiation='combined', spacing_cm=30)
```

Selections are BP4, BP6S/P, BP8S/P, BPA/BPB/BPC, DBR, ABC and APR. Geometry
and port numbering follow the [native model table](enclosures/README.md).
`passive_radiator` plus one-based `passive_port_index` substitutes a supported
port, including internal port 1 for BPB/BPC/DBR; APR takes `passive_radiator`
and aggregate `augmented_area_cm2`.
Single-source modes select `front`. Ordinary two-source modes select `front`,
`rear` or `combined`. ABC selects `front` (driver), `port1`, `port2` or `combined`;
its `spacing_group=1/2/3` chooses driver/port1/port2 as the isolated source,
with the other two coincident. Spacing is explicitly supplied.

`response.radiators` retains every actual source's flow, pressure, emitted watts
and native metadata, including its pressure plane. The convenience front/rear
mouth fields hold the first and second sources; ABC's third source remains in
the tuple. Individual coupled face resistances can be negative; emitted power
comes from the external radiators, not from clamping those face loads. PR emitted
power excludes mechanical dissipation. APR's returned local pressure is at the
augmented chamber face, as identified by its metadata.

The Band Pass form uses voltage drive, effective driver parameters, simple
Lossy Le, advanced coil loss and complex compliance. Its eleven solvers use
the prepared Cms and moving mass in reversed roles in both the radiation
source and the displayed impedance. A non-unity filter magnitude scales the
driver-power display once and emitted watts quadratically. The native form
resets additional series and parallel counts to one. Forced motion, maximum
output, loaded passive networks and the main thermal options belong to the
main solver. [Original Band Pass source and power stores](enclosures/README.md)

## Special-offset point and sweep calculations

```python
from hornresp import (DriverParameters, NativeHornSegment, SpecialOffset, SpecialOffsetCoupled,
                      SpecialOffsetPort, calculate_horn, calculate_sweep)

line = tuple(NativeHornSegment('Con', a, b, length) for a, b, length in
             ((100, 200, 30), (200, 400, 25), (400, 500, 50), (500, 600, 40)))
port = SpecialOffsetPort(80, 13, end_correction=True)
driver = DriverParameters(100, 80, .0003, 6, 15, 2, .5)
vented = SpecialOffset(line, port, entry_index=2)
point = calculate_horn(100, vented, driver, radiation='rear')
coupled = SpecialOffsetCoupled(line, port, front_chamber=(30, 45))
sweep = calculate_sweep(coupled, driver, radiation='combined', spacing_cm=175)
```

The independent line accepts a driver at S2 for three segments and S2 or S3 for
four. In coupled CH1 the driver enters at S2, the side port branches at S3,
and the opposite face drives the fourth segment to S5. Its optional chamber is
specified in litres and cm. The public `radiators` tuple gives emitted flow,
local pressure and radiated watts for each outlet. `main_driver` retains the
loads and power delivered to the driver faces. Closed mode exposes front output
only. A sealed opposite face has zero emitted watts.

The output selector uses final source flow after driver counts, forced motion,
limits or loaded passive filters. The sweep uses the selected phase for both
the grid samples and group-delay differences. At exact diaphragm/side-flow
cancellation with zero spacing, Hornresp sets display phase to zero and SPL to
−990, retaining the previous pressure and reference phase.
A point accepts `previous_special_offset` to reproduce the chart history.
A sweep carries it through the center, low and high samples in native order
and returns `final_special_offset`. A first point starts from empty chart
state. `classify_special_offset_controls` identifies the route and
`prepare_special_offset_selection` returns calculator geometry and topology.
[Independent selector evidence](special-offset/HANDOFF.md) · [CH1 fixture](special-offset/coupled/HANDOFF.md)

## Design and sizing

```python
from hornresp import (DirectRadiator, RearChamber, design_bass_reflex,
                      design_transmission_line, calculate_horn)

box = design_bass_reflex(530, 100, .0004, 15, 6, 3, 1, alignment='BB4')
rear = RearChamber.from_design(box)
box_driver = DriverParameters(530, 100, .0004, 6, 15, 3, 1)
response = calculate_horn(80, DirectRadiator(), box_driver, rear,
                          radiation='combined')

line = design_transmission_line(500, 80, .0003, 6, 15, 2,
                                method='MJK2021A', taper_ratio=3, expansion=True)
response = calculate_horn(80, line, driver)
```

Passing a TL design directly binds its two Par segments, OD junction and exposed
rear diaphragm air load. `calculate_sweep` accepts the same object. For explicit
geometry use `line.segments`, `topology=line.topology` and `RearAirLoad()`.
The legacy prepared-load convention `rear_chamber=None` remains zero for ordinary
horns. Native TL sizing supports MJK2006, MJK2021A/B/C and BS2022; returned areas
and lengths include original rounding, and `line.volume_litres` uses the original
displayed-volume formatting. Driver parameters passed to the calculator must
match the effective driver configuration used for sizing.

`design_driver_parameters(Sd,Mmd,Cms,Bl,Re,Rms)` prepares the design tool's T/S
values. Pass its Vas/Qes/Qts to `design_closed_box(Sd,Vas,Qes,Qts,alignment='D')`
or Leach alignment `'L'`, then use `RearChamber.from_design`.
For reflex designs, `from_design` also applies the actual port correction and
Ql-derived leakage resistance. Set `distributed=True` for the distributed model
and use the same choice during reflex sizing. Use matching sound-speed, density
and radiation-space arguments at sizing, chamber preparation and calculation.
The returned `target_tuning_hz` is a design target; rounding and the native
minimum port length can leave the realized tuning different.

`bass_reflex_alignment`, `find_reflex_port_tuning`, `prepare_reflex_leakage` and
`hypex_area_at` expose the corresponding recovered components. Hypex area
evaluation alone is not the complete optimum-design tool. Evidence:
[box design](design-tools/README.md), [TL sizing](tl-design/HANDOFF.md).

### Hypex design and approximation

```python
from hornresp import design_hypex_from_specifications, hypex_calculator_inputs, calculate_horn, calculate_sweep

design = design_hypex_from_specifications(40, 300, 100, 530, 6, 70)
inputs = hypex_calculator_inputs(design, inductance_mh=.5, distributed=True)
point = calculate_horn(100, **inputs)
sweep = calculate_sweep(**inputs)
```

Supply the retained Le and the shared chamber model. The binding uses the
design's prepared Hyp section, effective driver, front volume/area, sealed rear
volume/depth and original air settings. The finite-horn setup compares the
rounded wavefront criterion with one. For sampled reverse loading
(`0x10c0d20`), the Hyp mouth-state calculation still uses the analytic forward
matrix (`0x10b3460` → `0x10fb560`). Ang=0 selects the analytic infinite load
before the finite wavefront test. Its effective radiation factor is four.
[Hypex field and setup evidence](hypex-design/README.md)

With Driver accepts entered E–M parameters. Supply either an upper corner
in Hz or a T value in the original 0.5–0.8 range. The committed design retains
the entered driver fields and both stages of series/parallel configuration.
The calculator binding applies those stages once.

```python
from hornresp import design_hypex_with_driver, plot_hypex_approximation

design = design_hypex_with_driver(40, 530, 80, .0003, 20, 6, 2, parameter=.8)
inputs = hypex_calculator_inputs(design, inductance_mh=.5, distributed=True)
approx = design.approximate(("Con", "Exp", "Par"))
plot_hypex_approximation(approx, percent=True)
point = calculate_horn(100, **(inputs | {"segments": approx}))
sweep = calculate_sweep(**(inputs | {"segments": approx}))
print(design.upper_corner_hz, approx.volume_difference_percent)
```

The Approximator supports one to four sections, edited lengths and manual
or automatic interior junction areas. Use `edit_length`, `edit_area`,
`toggle_area_mode`, `cycle_flare` and `change_count` for successive edits.
Each returns a new approximation. Length or area edits can use text, slider
or drag mode. `plot_hypex_approximation` draws the last schematic produced
by the editor, including the case where a same-tick text edit changes a saved
field before a redraw. The result exposes the saved, formatted fields. Passing the result to the calculator uses
the saved sections. `approximate_hypex` also accepts entered source geometry.
[With Driver](hypex-design/HANDOFF.md) · [Approximator](hypex-approximator/README.md)

## Saved designs and room gain

```python
from hornresp import (
    DatDatabase, RoomGainProfile, prepare_record_calculator, record_exchange_from_dat,
    record_exchange_to_dat, save_record_exchange,
)

db = DatDatabase.load("Hornresp.dat").upgrade()
original = db.record(2)            # Physical record 1 is the library template.
design = record_exchange_from_dat(original)
save_record_exchange("design.txt", design)

sweep = prepare_record_calculator(design).sweep()
profile = RoomGainProfile.load("room.frd")
power = sweep.room_gain_chart(profile)
frd = sweep.export("spl", file_format="frd", room_gain=profile)
```

`power.valid` indicates which frequencies have measured coverage. SPL-only
exports omit uncovered rows. All Chart Data preserves the full grid and blanks
the uncovered SPL cells. Use `mode="profile"` to display the profile alone or
`mode="excluded"` for dry power. On the Loudspeaker Wizard, supply the profile
to `LoudspeakerWizardSession` and use F7 or `toggle_room_gain()`.

To persist a prepared Loudspeaker Wizard or Dual Offset TL edit on the same
design, use `edited = wizard.save().apply_to(design)`, then
`db.with_record(2, record_exchange_to_dat(edited, template=original)).save(path, backup=True)`.
Using the original DAT record retains physical state omitted by File → Export.
Use `load_record_exchange` to open a current or historic transfer file and
`upgrade_legacy_record` to apply a historic file to a labelled design.
Older layouts that omitted form settings can take an explicit design template.
The data format version written by Hornresp 60.60 is 55.30.
For a Multiple Entry design, pass the active records together using
`MultipleEntryWizard.from_records(nd, me1, me2)`. Omit the last argument
for two ways. The wizard reads the entry placement from the Nd record.

[Storage layouts and migrations](dat/HANDOFF.md) · [Transfer grammar](record-exchange/HANDOFF.md) ·
[Supported calculator bindings](dat/calculator.md) · [Room gain](room-gain/HANDOFF.md)

## Resize numeric parameters

`hornresp.resize_parameters(values, captions, factor=1.25)` returns the
formatted numeric control updates for Resize Current Design. Alternatively,
`new_area_cm2=...` derives the factor from old/new Sd; `new_resistance=...`
also scales the electrical quantities. Inputs use the original control indices
listed by `RESIZE_FIELDS`, with original captions selecting the geometry.
The returned mapping contains only fields the original success path writes;
native limit failures raise `ValueError`. Inputs are unchanged.

The lower-level `resize_parameters_numeric` retains unformatted candidates and
limit flags for inspection. See [Resize evidence and preparation](resize/README.md)
for the control boundary and field-28 preparation. Neither API opens the native
dialog or writes a DAT record. Qualification covers 9 tests / 2,211 original-x86
calls, including original field selection and actual VB/OLE formatting.

## Design Wizards, Wavefront and construction geometry

A Multiple Entry system couples its drivers through common horn pressures.
This example edits S2, plots ME1's individual contribution, and exports
the total SPL and phase for all driven entries.

```python
from hornresp import (DriverParameters, EntryDriver, MultipleEntryWizard,
                      NativeHornSegment, plot_curve)

line = (NativeHornSegment('Con', 60, 150, 16),
        NativeHornSegment('Exp', 150, 480, 30))
hf = EntryDriver(DriverParameters(80, 16, .00018, 6.2, 9, 1.6, .3))
mf = EntryDriver(DriverParameters(330, 75, .00027, 6, 16, 3, .8),
                 voltage=2.4, delay_cm=8)
wizard = MultipleEntryWizard(line, (hf, mf)).with_auto_junction(1)
point = wizard.calculate(500)
plot_curve(wizard.chart('power', entry=1))
frd = wizard.chart().export('frd')
```

The two- and three-way methods solve all active diaphragms simultaneously.
An individual power chart keeps the undriven diaphragms coupled to the horn.
For impedance or displacement select a driver index. The default export
contains 533 frequency rows. [Multiple Entry interfaces and evidence](multiple-entry/README.md)

For a single-driver design, pass the result of
`loudspeaker_wizard_calculator_inputs(editor, driver, committed=True)` as
keyword arguments to `calculate_horn` or `calculate_sweep`. For a Dual Offset
TL, construct `DualOffsetTLWizard` with three or four sections and use
`calculate_dual_offset_tl(100, editor, driver, wiring='series')`.
Supply single-driver parameters. The result gives both diaphragm excursions,
terminal impedance and front, individual rear and combined SPL.
`calculate_dual_offset_tl_chart` also returns phase and group delay.
The editor accepts necks, stuffing, forced and limited drive and the filter
overlay on eligible charts. Use `import_boxplan_wizard` for an F6 import,
and call `.save()` to obtain the record update. `WizardDriverControls` represents
the drive and motor controls. `WizardChamberControls` holds the passive-radiator
and leakage settings. For Multiple Entry, use
`plot_multiple_entry` with a `MultipleEntryMemory` session to inspect
baseline and captured responses, or `plot_multiple_entry_schematic` for the
geometry and driver placement.

The ordinary and Dual Offset editors expose four memories, Width, baseline
and the Combined 1 outlet traces through `LoudspeakerWizardSession`.
`session.chart('pressure', angle_degrees=60)` shows the angular open-baffle
response. `calculate_wizard_baffle_pressure(...).pattern()` returns the polar
data for the same two sources. The Pressure chart also supports F9 export.
[Wizard session and display examples](loudspeaker-wizard/session.md) ·
[Wizard geometry and Dual Offset response](loudspeaker-wizard/HANDOFF.md)

```python
from hornresp import (WavefrontSimulation, exact_le_cleach_profile, plot_wavefront,
                      wavefront_from_horn, wavefront_preset)

grid = wavefront_from_horn(line, resolution=81)
simulation = WavefrontSimulation(grid, frequency_hz=500)
frame = simulation.advance(4)
axes = plot_wavefront(simulation)
preset = wavefront_preset('Piston in Baffle', resolution=45)
table = exact_le_cleach_profile(50, 200, .5).export(delimiter='csv')
```

The standalone Wavefront plot provides playback, a preset picker, source
settings, wall editing and WFS load/save. All 13 supplied presets are
available. Current Record import supports the original axial projection for serial,
offset, tapped, compound and finite baffle designs, including Bes, Hyp
and each standalone special profile. The selected topology determines the
active aperture and diaphragm positions. [Wavefront workflow](wavefront/HANDOFF.md)

`design_throat_adaptor` uses millimetres and tangent angles in degrees.
`rectangular_port_tube` and `design_tube_length` use centimetres.
`schematic_profile` returns construction rows for plotting and TSV or CSV
export. The Exact Le Cléac’h table includes the terminal lip.
`driver_front_volume` accepts six millimetre dimensions. Add its
`volume_cm3` manually to a front chamber specified in cm³.
[Geometry tools](geometry-tools/HANDOFF.md) · [Driver Front Volume](driver-front-volume/HANDOFF.md)

## Derived charts, exact-frequency samples and file export

```python
from hornresp import (DriverParameters, NativeHornSegment, calculate_chart_sample,
                      calculate_power_sample, calculate_sweep, plot_derived_chart)

line = (NativeHornSegment('Con', 100, 500, 35),)
driver = DriverParameters(200, 65, .00023, 6.4, 15, 3, .9)
sweep = calculate_sweep(line, driver)
plot_derived_chart(sweep.loudness_chart('sone'))
efficiency = sweep.power_chart('efficiency')
throat_pressure = sweep.mechanical_chart('sound_pressure', location='throat')
sample = calculate_chart_sample(83.5, line, driver)
input_watts = sample.response.power_report.electrical_input_w
detail = calculate_power_sample(83.5, line, driver)
frd_bytes = sweep.export('spl', file_format='frd')
```

Loudness uses the power-response SPL and the native 435 chart bins. Phon
and sone charts mark values outside the supported contour levels. Driver
power shows watts per physical driver. Selected and combined acoustic watts,
aggregate electrical watts, terminal voltage and conversion efficiency are
available at each frequency. The Band Pass point report retains the original
driver-power convention. The Efficiency chart uses terminal watts and
excludes filter attenuation. A zero denominator produces a chart gap.
[Equations and original chart stores](derived-output/README.md)

For a single frequency, `calculate_chart_sample` solves at the entered
frequency and both group-delay offsets. `calculate_power_sample` reports the
enabled maximum-output constraint, thermal compression or single-section
second harmonic when the native selection allows it. Left-click and drag in
a derived chart to inspect sampled bins, and use the arrow keys to move the
cursor. Ctrl+C captures a comparison, Ctrl+R releases it and F4 toggles it.
[Power Sample input and selection](power-sample/HANDOFF.md)

Main chart exports include all 533 original export rows. Choose `all`,
`spl`, `ze`, `za` or `displacement`. Use `export_directivity_index` for a directivity curve. Each writer retains its original precision, headers,
column order, line endings and applicable TXT, CSV, FRD or ZMA formats.
The Loudspeaker Wizard's separate F9 writer is `export_loudspeaker_wizard_chart`.
[Export layouts and original writer fixtures](chart-export/HANDOFF.md)

## Current integration gate

The working checkout passed **582 tests** in 205.511 seconds. A separate
checkout rebuilt all **38 native fixture builders** and passed the same suite
in 229.361 seconds. Both runs had zero failures, errors or skips. All **26,604
original x86 call records** matched across 35 oracle hosts. The SHA-256 of the
serialized case list is
`ebbc0b253eebddfae53636dbcffae6395b9536eaf07a9c6453652de718e78cef`.

The receipt verifies **571 files** in each checkout, including the saved
native designs, migrations, profile tables and complete chart exports.
570 files were byte-identical between checkouts. The generated Resize
fixture source embeds its checkout path in two include directives.
With the default design, all 533 rows, all 16 fields and all formatting
in each original All Chart Data export match byte for byte with room gain
excluded and included.

[Integration receipt](../native-oracle/validation.json) · [Test report](../native-oracle/test-report.txt)

The combined gate checks the public calculators and renders the portable chart
controls with Matplotlib's Agg backend. It executes the shipped x86 kernels,
chart and record methods, field formatters, rasterizers and file writers with
prepared form, runtime and file interfaces. Its receipt records each packet
and its result or digest, together with the source and binary hashes.

## Previous integration gate — before room gain and design libraries

Commit `e779d6c` records the 507-test checkpoint. Its clean rebuild reproduced
all 26,579 original x86 calls and verified 480 files in each checkout.

## Previous integration gate — initial wizard, simulator and geometry tools

The full suite passed **412 tests** in 172.940 seconds, with zero failures,
errors or skips. The receipt records **25,834 original-x86 calls**.
All **389 artifact hashes** matched the final workspace. The receipt SHA256
starts with `e7bbf460c6ab` and the report with `5dc02e23159a`. Both are preserved at commit `cecad64`.

| New component | Tests | Native calls |
|---|---:|---:|
| Loudspeaker and Dual Offset TL | 12 | 78 |
| Multiple Entry Horn Wizard | 6 | 58 |
| Wavefront iteration, editing and presets | 8 | 34 |
| Construction geometry and profile tables | 9 | 51 |
| Driver Front Volume | 3 | 18 |

The 29 original preset rasters have full-output hashes in the combined
receipt. The Multiple Entry comparisons cover both acoustic solvers,
two-way source preparation, every automatic junction mask and the VB/OLE
export field formatter. The GUI tests exercise the portable Matplotlib
controls with the Agg backend.

## Previous integration gate — Hypex, angular and time-domain checkpoint

The full suite passed **374 tests** with zero failures, errors or skips,
including **71 calculator tests**. It recorded **25,595 original-x86 calls**.
All **332 artifact hashes** matched after execution. The run took 172.784 seconds.
The receipt SHA256 starts with `903a85ab9ef4` and the report with `2b3eea681892`.
The matching receipt and report are in commit `91ad5d1` under `analysis/native-oracle/`.

The Approximator contributed all 176 focused native requests and their matching
response packets to this combined run. Additional calculator tests exercise
its saved geometry, angular and Filter Wizard workflows and headless rendering.

## Previous integration gate — before the Hypex, angular and time-domain batch

On November 28, 2026, `python -B tools/validate_native.py` passed **304 tests**,
including **68 calculator tests**, and recorded **25,087 original-x86 calls**.
The run took 189.833 seconds with zero failures, errors or skips. All **280
artifact hashes** matched the working tree after execution. Receipt SHA256
starts with `7e75b37e1b21` and report SHA256 with `f75aceb120dd`.
[Archived receipt](../native-oracle/validation-checkpoint-7e75b37e1b21.json) · [Archived report](../native-oracle/test-report-checkpoint-f75aceb120dd.txt)

## Previous integration gate — 2026-11-13

`python tools/validate_native.py` passed **286 tests**, including all **59
calculator tests**, and recorded **24,949 original-x86 calls** with no failures,
errors or skips. All **270 artifact hashes** matched. The archived receipt is
`../native-oracle/validation-checkpoint-a902e66b634a.json` and the archived report is
`../native-oracle/test-report-checkpoint-344c190d4929.txt`. At that checkpoint,
Hypex From Specifications and the special-offset core had standalone fixtures.

## Previous integration gate — 2026-11-01

`python tools/validate_native.py` passed 221 tests, including all 45 calculator
tests, and recorded 20,749 original-x86 calls with zero failures/errors/skips.
All 136 receipt hashes match the completed numerical sources and fixtures.
The immutable-named receipt is
`../native-oracle/validation-checkpoint-c36e14186872.json`; its report is
`../native-oracle/test-report-checkpoint-c80f95c95e39.txt`. These are isolated
native and composed numerical checks, not Windows application/UI parity.
