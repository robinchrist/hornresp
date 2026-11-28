# Filter Wizard settings and calculator binding

Pass an `ActiveFilter` to `calculate_horn` or `calculate_sweep` as
`active_filter=settings`. Each evaluation uses its own frequency. The crossover
uses the original alignment, corner frequencies and per-side order or Q.
An omitted band or disabled filter passes the dry signal. Up to six bands
are applied in their stored order. The first slot can hold a Linkwitz circuit.
For a saved EQ type whose writer retains its coefficient arrays, supply the
saved numerator and denominator using `EqualizerBand.retained_coefficients`.

```python
from hornresp import (ActiveFilter, Crossover, EqualizerBand, DriverParameters,
                      RearChamber, design_closed_box_transform)

driver = DriverParameters(500, 80, .0003, 6, 15, 2, .5)
box = RearChamber(40, depth_cm=45)
linkwitz = design_closed_box_transform(driver, box, target_hz=20, target_q=.7)
settings = ActiveFilter(Crossover(1, lowpass_hz=300),
                        (linkwitz, EqualizerBand(-11, 120, .8, 3)))
gain_ratio, phase_radians = settings.response(100)
```

The native solver multiplies crossover and EQ gains and adds the phase angles.
The raw sum reaches the combined-radiation exact-cancellation branch, where
wrapping it early changes the reported phase. The active filter gate bypasses
the settings for thermal or forced motion. The maximum-output solver derives
current from its limiting constraint. A prepared complex
transfer and a loaded passive network remain separate caller options.
[Calculator and Filter Wizard impulse example](../calculator.md#angular-and-time-domain-workflows)

## Gain, phase and group delay

`calculate_filter_chart(active_filter=settings)` returns `gain`, `phase`
and `delay` curves in dB, degrees and milliseconds. Render any of them with
`plot_curve`. A passive ladder or Le Cléac’h network takes its electrical load
from a complex impedance, a frequency-to-impedance callable, or a calculated
`HornSweep`. For example, `calculate_filter_chart(passive_branches=ladder,
load=dry_sweep)` uses both stored subfrequency impedances as well as each
central value. The stand-alone gain chart references the network input voltage.
Filter Wizard impulse synthesis compares loaded and dry terminal
voltage. Both paths preserve the native phase conventions.
[Original chart and impulse rows](../time-domain/HANDOFF.md)

## Closed-box natural parameters

`closed_box_resonance` selects the first motional-impedance maximum on the
original chart grid. The Linkwitz setup rounds the associated frequency to
one decimal place and Qtc to two. The Qtc routine at `0xa0a140` computes
`sqrt(M K) / R`. With diaphragm area S, depth d, rear volume V, radius
r=sqrt(S/π), density ρ, sound speed c, and area ratio b=S d/V, the terms in SI are

    M = Mmd/S² + ρ/(π r) [d/(3 r) b² + 8/(3π) (2 − b)]
    K = ρ c²/V + 1/(Cms S²)
    R = (Rms + Bl²/Re)/S²

The original optional inductance correction scales Bl in R.
Supply the entered `chamber_depth_cm` when the solver uses a lumped load whose
stored depth is zero. `volume_in_cm3=True` reproduces the Qtc routine's
additional factor of 0.001 on the stored volume. The physical chamber used
to find the resonant frequency still takes litres. A selected C2 rescales
all capacitances together and all resistances inversely.

## Original x86 checks

Rebuild with `python analysis/recovery/filter-binding/build_native.py` and run
`python -m unittest discover -s tests -p test_filter_settings.py`. Operation 360
calls the original closed-box Q routine with prepared physical globals.
Operation 361 runs the original crossover initializer, EQ coefficient writer
and main-solver filter dispatch beginning at `0x10d8070`. A checked private-image
stop at `0x10d8496` captures gain and phase immediately before acoustic dispatch.
The test covers dry, crossover, EQ and combined settings, including original
forced and thermal bypass. Separate comparisons exercise each transfer against
native crossover, biquad and circuit helpers. The fixtures supply saved numeric
settings directly. Native Windows form event dispatch remains outside this gate.
